import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:managment/core/di/app_providers.dart';
import 'package:managment/core/di/app_session_store.dart';
import 'package:managment/core/widgets/app_status_views.dart';
import 'package:managment/data/repositories/order_repository.dart';
import 'package:managment/features/orders/view_models/order_draft_view_model.dart';
import 'package:managment/features/orders/view_models/order_kitchen_board_view_model.dart';
import 'package:managment/features/orders/view_models/orders_view_model.dart';
import 'package:managment/features/orders/views/order_create_articles_view.dart';
import 'package:managment/features/orders/views/order_detail_view.dart';
import 'package:managment/features/orders/widgets/order_item_info_sheet.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import 'floor_support.dart';
import 'setup_support.dart';

/// Board streams the test opens and breaks by hand.
class _FakeOrders extends Fake implements OrderRepository {
  final streams = <StreamController<OrderBoardEvent>>[];

  /// Answer to the plain request. Null is a dropped connection.
  OrderPage? page;

  @override
  Future<OrderPage> list(
    UuidValue buildingId, {
    OrderStatus? status,
    DateTime? createdFrom,
    DateTime? createdTo,
    UuidValue? cashRegisterSessionId,
    UuidValue? venueTableId,
    int? limit,
    int? offset,
  }) async => page ?? (throw Exception('offline'));

  int get listening => streams.where((s) => s.hasListener).length;

  @override
  Stream<OrderBoardEvent> watchBoard(
    UuidValue buildingId, {
    DateTime? createdFrom,
    DateTime? createdTo,
    UuidValue? cashRegisterSessionId,
  }) {
    final stream = StreamController<OrderBoardEvent>();
    streams.add(stream);
    return stream.stream;
  }
}

void main() {
  group('kitchen board', () {
    late _FakeOrders repo;
    late ProviderContainer container;
    final board = orderKitchenBoardProvider(venueA);

    Future<void> open(WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final store = AppSessionStore();
      await store.load();
      repo = _FakeOrders();
      container = ProviderContainer(
        overrides: [
          sessionStoreProvider.overrideWithValue(store),
          clientProvider.overrideWithValue(Client('http://localhost:1/')),
          orderRepositoryProvider.overrideWithValue(repo),
        ],
      );
      container.listen(board, (_, _) {});
      await tester.pump();
    }

    Future<void> start(WidgetTester tester) async {
      await open(tester);
      repo.streams.single
        ..add(
          OrderBoardEvent(
            itemIds: const [],
            kind: OrderBoardEventKind.snapshot,
            order: order(),
          ),
        )
        ..add(
          OrderBoardEvent(itemIds: const [], kind: OrderBoardEventKind.synced),
        );
      await tester.pump();
      expect(container.read(board).value?.live, isTrue);
    }

    for (final (name, drop) in [
      (
        'an error',
        (StreamController<OrderBoardEvent> s) => s.addError(Exception('x')),
      ),
      (
        'a silent close',
        (StreamController<OrderBoardEvent> s) => unawaited(s.close()),
      ),
    ]) {
      testWidgets('keeps its tickets and reconnects after $name', (
        tester,
      ) async {
        await start(tester);
        drop(repo.streams.single);
        await tester.pump();

        expect(container.read(board).value?.orders, hasLength(1));
        expect(container.read(board).value?.live, isFalse);

        await tester.pump(const Duration(seconds: 2));
        expect(repo.streams, hasLength(2));
        repo.streams.last.add(
          OrderBoardEvent(itemIds: const [], kind: OrderBoardEventKind.synced),
        );
        await tester.pump();
        expect(container.read(board).value?.live, isTrue);
        container.dispose();
        await tester.pump(const Duration(minutes: 1));
      });
    }

    testWidgets('shows the tickets while the stream is still connecting', (
      tester,
    ) async {
      await open(tester);
      repo.page = orders([order()]);
      await tester.pump(const Duration(seconds: 2));
      expect(container.read(board).value?.orders, hasLength(1));
      expect(container.read(board).value?.live, isFalse);

      repo.streams.single.add(
        OrderBoardEvent(itemIds: const [], kind: OrderBoardEventKind.synced),
      );
      await tester.pump();
      expect(container.read(board).value?.live, isTrue);
      expect(repo.streams, hasLength(1));
      container.dispose();
      await tester.pump(const Duration(minutes: 1));
    });

    testWidgets('never listens twice', (tester) async {
      await start(tester);
      unawaited(repo.streams.single.close());
      await tester.pump();
      final notifier = container.read(board.notifier);
      notifier
        ..reconnect()
        ..reconnect()
        ..resume();
      await tester.pump(const Duration(minutes: 1));
      expect(repo.listening, 1);
      container.dispose();
      await tester.pump(const Duration(minutes: 1));
      expect(repo.listening, 0);
    });
  });

  test('prices line up on two decimals and never lose the third', () {
    expect(formatOrderMoney(7, 'TND'), '7.00 TND');
    expect(formatOrderMoney(4.5, 'TND'), '4.50 TND');
    expect(formatOrderMoney(2.125, 'TND'), '2.125 TND');
    expect(formatOrderMoney(0.1 + 0.2, ''), '0.30');
  });

  testWidgets('a filter that fails to load goes back to the old one', (
    tester,
  ) async {
    final app = TestApp(
      tester,
      floorServer()..answers['order/list'] = (_) => orders([order()]),
    );
    await app.open(session: owner);
    final provider = ordersViewModelProvider(venueA);
    app.container.listen(provider, (_, _) {});
    await app.settle();
    app.server.answers.remove('order/list');

    final notifier = app.container.read(provider.notifier);
    unawaited(notifier.setStatusFilter(OrderStatus.payed));
    unawaited(notifier.setStatusFilter(OrderStatus.cancelled));
    await app.settle();

    expect(app.container.read(provider).hasError, isTrue);
    expect(app.container.read(provider).value?.orders, hasLength(1));
    expect(notifier.statusFilter, isNull);
    await app.close();
  });

  group('taking an order', () {
    Future<TestApp> openMenu(WidgetTester tester, FakeServer server) async {
      final app = TestApp(tester, server);
      await app.open(session: owner);
      await app.go('/b/$venueA/tables');
      app.container.read(orderDraftViewModelProvider(venueA).notifier)
        ..startOnTable(id: uuid(tableId), number: 7)
        ..increment(uuid(articleId));
      await app.go('/b/$venueA/orders/new/articles');
      expect(find.byType(OrderCreateArticlesView), findsOneWidget);
      return app;
    }

    testWidgets('keeps the cart when the send fails', (tester) async {
      final app = await openMenu(tester, floorServer());
      await app.tap(find.textContaining('Confirm order'));

      expect(find.byType(OrderCreateArticlesView), findsOneWidget);
      expect(
        app.container
            .read(orderDraftViewModelProvider(venueA))
            .totalArticleCount,
        1,
      );
      await app.close();
    });

    testWidgets('a double tap sends one order', (tester) async {
      final sent = Completer<void>();
      final app = await openMenu(
        tester,
        SlowServer('order/create', sent.future)
          ..answers.addAll(floorServer().answers)
          ..answers['order/create'] = (_) => order(),
      );
      final confirm = find.textContaining('Confirm order');
      await tester.ensureVisible(confirm);
      final at = tester.getCenter(confirm);
      await tester.tapAt(at);
      await tester.tapAt(at);
      await app.settle();
      expect(app.server.count('order/create'), 1);
      sent.complete();
      await app.settle();

      expect(app.server.count('order/create'), 1);
      expect(find.byType(OrderCreateArticlesView), findsNothing);
      expect(
        app.container
            .read(orderDraftViewModelProvider(venueA))
            .totalArticleCount,
        0,
      );
      await app.close();
    });
  });

  group('order detail', () {
    testWidgets('opens a ticket that is not in today\'s list', (tester) async {
      final app = TestApp(
        tester,
        floorServer()..answers['order/get'] = (_) => order(ref: 88),
      );
      await app.open(session: owner);
      await app.go('/b/$venueA/orders/$orderId');
      expect(find.byType(OrderDetailView), findsOneWidget);
      expect(find.text('Espresso'), findsWidgets);
      await app.close();
    });

    testWidgets('offers a retry that works when offline', (tester) async {
      final app = TestApp(tester, floorServer());
      await app.open(session: owner);
      await app.go('/b/$venueA/orders/$orderId');
      expect(find.byType(AppLoadErrorView), findsOneWidget);

      app.server.answers['order/get'] = (_) => order();
      await app.tap(find.text('Retry').first);
      expect(find.text('Espresso'), findsWidgets);
      await app.close();
    });
  });

  for (final locale in ['en', 'fr', 'ar']) {
    testWidgets('floor screens fit a narrow phone in $locale', (tester) async {
      final app = TestApp(
        tester,
        floorServer()
          ..answers['order/list'] = ((_) => orders([order()]))
          ..answers['order/get'] = ((_) => order())
          ..answers['cashRegister/current'] = ((_) => null)
          ..answers['cashRegister/list'] = ((_) => CashRegisterPage(
            items: [shift(unknownId)],
            total: 1,
            limit: 20,
            offset: 0,
          ))
          ..answers['ingredient/list'] = ((_) =>
              IngredientPage(items: [], total: 0, limit: 20, offset: 0))
          ..answers['articleComposition/list'] = ((_) =>
              <ArticleCompositionView>[])
          ..answers['reservation/listForDay'] = ((_) => <ReservationView>[]),
      );
      await app.open(
        size: const Size(360, 700),
        session: owner,
        locale: Locale(locale),
      );
      for (final page in [
        'orders',
        'orders/$orderId',
        'tables',
        'tables/new',
        'tables/$tableId/edit',
        'reservations',
        'reservations/new',
        'cash-register',
        'products/articles',
        'products/articles/new',
        'products/articles/$articleId/edit',
        'products/articles/$articleId/composition',
        'products/categories',
        'products/categories/$categoryId/edit',
        'products/ingredients',
        'products/ingredients/new',
      ]) {
        await app.go('/b/$venueA/$page');
        final error = tester.takeException();
        expect(error, isNull, reason: '$page: $error');
      }
      await app.close();
    });
  }
}
