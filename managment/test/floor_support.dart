import 'package:http/http.dart' as http;
import 'package:sip_sync_client/sip_sync_client.dart';

import 'setup_support.dart';

const tableId = '00000000-0000-7000-8000-000000000011';
const categoryId = '00000000-0000-7000-8000-000000000012';
const articleId = '00000000-0000-7000-8000-000000000013';
const orderId = '00000000-0000-7000-8000-000000000014';
const unknownId = '00000000-0000-7000-8000-0000000000ff';

final actor = OrderActorView(
  id: uuid(ownerId),
  type: ActorType.values.first,
  firstName: 'Ola',
  lastName: 'Owner',
);

/// A venue that answers every call the floor screens make.
FakeServer floorServer({BuildingView? building}) =>
    FakeServer()
      ..answers.addAll({
        'ownerAuth/me': (_) => owner,
        'building/get': (_) => building ?? venue(venueA),
        'notification/unreadCount': (_) => 0,
        'notification/list': (_) =>
            AppNotificationPage(items: [], total: 0, limit: 20, offset: 0),
        'ingredient/outOfStockCount': (_) => 0,
        'reservation/pendingCount': (_) => 0,
        'dashboard/summary': (_) => summary,
        'venueTable/list': (_) => [table()],
        'menuCategory/list': (_) => categories([category()]),
        'menuArticle/list': (_) => [article()],
        'order/list': (_) => orders([]),
      });

VenueTableView table({TableFloorStatus status = TableFloorStatus.available}) =>
    VenueTableView(
      id: uuid(tableId),
      buildingId: uuid(venueA),
      number: 7,
      maxSeats: 4,
      isActive: true,
      status: status,
    );

MenuCategoryView category() => MenuCategoryView(
  id: uuid(categoryId),
  buildingId: uuid(venueA),
  name: 'Coffee',
);

MenuCategoryPage categories(List<MenuCategoryView> items, {int? total}) =>
    MenuCategoryPage(
      items: items,
      total: total ?? items.length,
      limit: 20,
      offset: 0,
    );

MenuArticleView article() => MenuArticleView(
  id: uuid(articleId),
  buildingId: uuid(venueA),
  categoryId: uuid(categoryId),
  categoryName: 'Coffee',
  name: 'Espresso',
  price: 2.125,
  compositionLineCount: 0,
  outOfStockIngredientNames: const [],
);

OrderPage orders(List<OrderView> items, {int? total}) =>
    OrderPage(items: items, total: total ?? items.length, limit: 20, offset: 0);

OrderView order({String id = orderId, int ref = 31}) => OrderView(
  id: uuid(id),
  buildingId: uuid(venueA),
  venueTableId: uuid(tableId),
  tableNumber: 7,
  ref: ref,
  status: OrderStatus.progress,
  launchedBy: actor,
  createdAt: DateTime.now().toUtc(),
  updatedAt: DateTime.now().toUtc(),
  totalAmount: 2.125,
  items: [
    OrderItemView(
      id: uuid(id.replaceRange(0, 1, 'a')),
      orderId: uuid(id),
      articleId: uuid(articleId),
      articleName: 'Espresso',
      unitPrice: 2.125,
      status: OrderItemStatus.progress,
      createdAt: DateTime.now().toUtc(),
      updatedAt: DateTime.now().toUtc(),
    ),
  ],
);

CashRegisterSessionView shift(
  String id, {
  CashRegisterStatus status = CashRegisterStatus.closed,
}) => CashRegisterSessionView(
  id: uuid(id),
  buildingId: uuid(venueA),
  status: status,
  openedBy: actor,
  openedAt: DateTime.utc(2026, 5, 4, 8),
  orderCount: 3,
  paidTotal: 12,
);

/// Holds the answer to [call] until [ready], as a slow network does.
class SlowServer extends FakeServer {
  SlowServer(this.call, this.ready);

  final String call;
  final Future<void> ready;

  @override
  Future<http.Response> handle(http.Request request) async {
    final answer = super.handle(request);
    if (request.url.path.substring(1) == call) await ready;
    return answer;
  }
}
