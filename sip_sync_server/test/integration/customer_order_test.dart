import 'package:serverpod/serverpod.dart';
import 'package:sip_sync_server/src/generated/protocol.dart';
import 'package:sip_sync_server/src/packs/pack_catalog.dart';
import 'package:test/test.dart';

import 'strict_mode_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given a customer order', (sessionBuilder, endpoints) {
    test(
      'when the customer has a table then the order stores prices and that table',
      () async {
        final ownerSession = await _owner(
          sessionBuilder,
          endpoints,
          'order-a',
          '+21622112001',
        );
        final building = await endpoints.building.create(
          ownerSession,
          _building('Order House', '+21671112001'),
        );
        await PackCatalog.assignCode(
          sessionBuilder.build(),
          building.id,
          'floor',
        );
        final category = await endpoints.menuCategory.create(
          ownerSession,
          MenuCategoryCreate(buildingId: building.id, name: 'Plates'),
        );
        final article = await endpoints.menuArticle.create(
          ownerSession,
          MenuArticleCreate(
            buildingId: building.id,
            categoryId: category.id,
            name: 'Mint tea',
            price: 6.5,
          ),
        );
        final mint = await endpoints.ingredient.create(
          ownerSession,
          IngredientCreate(
            buildingId: building.id,
            name: 'Mint',
            unit: UnitsType.bunch,
            currentStock: 5,
            thresholdStock: 1,
          ),
        );
        await endpoints.articleComposition.create(
          ownerSession,
          ArticleCompositionCreate(
            articleId: article.id,
            ingredientId: mint.id,
            quantity: 1,
          ),
        );
        final tables = await endpoints.venueTable.create(
          ownerSession,
          VenueTableCreate(
            buildingId: building.id,
            count: 2,
            maxSeats: 2,
            isActive: true,
          ),
        );
        await endpoints.venueTable.update(
          ownerSession,
          VenueTableUpdate(id: tables.last.id, maxSeats: 2, isActive: false),
        );

        final customerSession = await _customer(
          sessionBuilder,
          endpoints,
          'order-a',
          '+21622112002',
        );
        final placed = await endpoints.customerOrder.place(
          customerSession,
          CustomerOrderPlace(
            buildingId: building.id,
            tableId: tables.first.id,
            items: [
              CustomerOrderItem(articleId: article.id),
              CustomerOrderItem(articleId: article.id),
            ],
          ),
        );
        expect(placed.ref, 1);
        expect(placed.tableNumber, 1);
        expect(placed.currencyCode, 'TND');
        expect(placed.status, OrderStatus.progress);
        expect(placed.lines, hasLength(2));
        expect(placed.lines.map((line) => line.name), ['Mint tea', 'Mint tea']);
        expect(placed.lines.map((line) => line.unitPrice), [6.5, 6.5]);
        expect(
          placed.lines.map((line) => line.status),
          [OrderItemStatus.progress, OrderItemStatus.progress],
        );
        expect(placed.lines[0].id, isNot(placed.lines[1].id));
        expect(placed.totalAmount, 13);

        final now = DateTime.now().toUtc();
        final history = (await endpoints.customerOrder.list(
          customerSession,
          now.subtract(const Duration(hours: 1)),
          now.add(const Duration(hours: 1)),
        )).items;
        expect(history, hasLength(1));
        expect(history.single.id, placed.id);
        expect(history.single.venueName, 'Order House');
        expect(history.single.tableNumber, 1);
        expect(history.single.itemCount, 2);
        expect(history.single.totalAmount, 13);
        expect(history.single.currencyCode, 'TND');

        final earlier = (await endpoints.customerOrder.list(
          customerSession,
          now.subtract(const Duration(days: 3)),
          now.subtract(const Duration(days: 2)),
        )).items;
        expect(earlier, isEmpty);
        await expectLater(
          endpoints.customerOrder.list(customerSession, now, now),
          throwsA(
            isA<OrderException>().having(
              (error) => error.code,
              'code',
              OrderErrorCode.invalidInput,
            ),
          ),
        );

        final loaded = await endpoints.customerOrder.get(
          customerSession,
          placed.id,
        );
        expect(loaded.id, placed.id);
        expect(loaded.totalAmount, 13);

        final open = await endpoints.customerOrder.current(customerSession);
        expect(open?.id, placed.id);
        expect(open?.status, OrderStatus.progress);

        final appended = await endpoints.customerOrder.append(
          customerSession,
          CustomerOrderAppend(
            orderId: placed.id,
            items: [CustomerOrderItem(articleId: article.id)],
          ),
        );
        expect(appended.lines, hasLength(3));
        expect(appended.totalAmount, 19.5);
        expect(appended.ref, placed.ref);

        final stock = (await endpoints.ingredient.list(
          ownerSession,
          building.id,
        )).items;
        expect(stock.single.currentStock, 2);

        await expectLater(
          endpoints.customerOrder.place(
            customerSession,
            CustomerOrderPlace(
              buildingId: building.id,
              tableId: tables.first.id,
              items: [
                CustomerOrderItem(articleId: article.id),
              ],
            ),
          ),
          throwsA(
            isA<OrderException>().having(
              (error) => error.code,
              'code',
              OrderErrorCode.tableOccupied,
            ),
          ),
        );

        await expectLater(
          endpoints.customerOrder.place(
            customerSession,
            CustomerOrderPlace(
              buildingId: building.id,
              tableId: tables.last.id,
              items: [
                CustomerOrderItem(articleId: article.id),
              ],
            ),
          ),
          throwsA(
            isA<OrderException>().having(
              (error) => error.code,
              'code',
              OrderErrorCode.notFound,
            ),
          ),
        );
      },
    );

    test(
      'when appending is off or the order is closed then it is refused',
      () async {
        final ownerSession = await _owner(
          sessionBuilder,
          endpoints,
          'order-append',
          '+21622112008',
        );
        final building = await endpoints.building.create(
          ownerSession,
          _building('Append House', '+21671112004'),
        );
        await PackCatalog.assignCode(
          sessionBuilder.build(),
          building.id,
          'floor',
        );
        final category = await endpoints.menuCategory.create(
          ownerSession,
          MenuCategoryCreate(buildingId: building.id, name: 'Tea'),
        );
        final article = await endpoints.menuArticle.create(
          ownerSession,
          MenuArticleCreate(
            buildingId: building.id,
            categoryId: category.id,
            name: 'Mint tea',
            price: 6.5,
          ),
        );
        final tables = await endpoints.venueTable.create(
          ownerSession,
          VenueTableCreate(
            buildingId: building.id,
            count: 1,
            maxSeats: 2,
            isActive: true,
          ),
        );
        final customerSession = await _customer(
          sessionBuilder,
          endpoints,
          'order-append',
          '+21622112009',
        );
        final placed = await endpoints.customerOrder.place(
          customerSession,
          CustomerOrderPlace(
            buildingId: building.id,
            tableId: tables.single.id,
            items: [CustomerOrderItem(articleId: article.id)],
          ),
        );
        await endpoints.order.cancel(
          ownerSession,
          placed.id,
          OrderCancellationReason.closingSoon,
        );
        final cancelled = await endpoints.customerOrder.get(
          customerSession,
          placed.id,
        );
        expect(
          cancelled.cancellationReason,
          OrderCancellationReason.closingSoon,
        );
        expect(
          cancelled.lines.single.cancellationReason,
          OrderCancellationReason.closingSoon,
        );
        expect(await endpoints.customerOrder.current(customerSession), isNull);
        await expectLater(
          endpoints.customerOrder.append(
            customerSession,
            CustomerOrderAppend(
              orderId: placed.id,
              items: [CustomerOrderItem(articleId: article.id)],
            ),
          ),
          throwsA(
            isA<OrderException>().having(
              (error) => error.code,
              'code',
              OrderErrorCode.invalidStatus,
            ),
          ),
        );

        final again = await endpoints.customerOrder.place(
          customerSession,
          CustomerOrderPlace(
            buildingId: building.id,
            tableId: tables.single.id,
            items: [CustomerOrderItem(articleId: article.id)],
          ),
        );
        await endpoints.building.update(
          ownerSession,
          BuildingUpdate(
            id: building.id,
            name: building.name,
            type: building.type,
            address: building.address,
            latitude: building.latitude,
            longitude: building.longitude,
            openingMinutes: building.openingMinutes,
            closingMinutes: building.closingMinutes,
            currencyCode: building.currencyCode,
            phoneNumber: building.phoneNumber,
            whatsapp: building.whatsapp,
            instagram: building.instagram,
            facebook: building.facebook,
            otherLinks: building.otherLinks,
            tableMultiOrder: building.tableMultiOrder,
            allowAppendingItemsToOrder: false,
            strictMode: building.strictMode,
            strictModeSteps: building.strictModeSteps,
          ),
        );
        await expectLater(
          endpoints.customerOrder.append(
            customerSession,
            CustomerOrderAppend(
              orderId: again.id,
              items: [CustomerOrderItem(articleId: article.id)],
            ),
          ),
          throwsA(
            isA<OrderException>().having(
              (error) => error.code,
              'code',
              OrderErrorCode.appendNotAllowed,
            ),
          ),
        );
      },
    );

    test('when stock is short then the order is not placed', () async {
      final ownerSession = await _owner(
        sessionBuilder,
        endpoints,
        'order-stock',
        '+21622112003',
      );
      final building = await endpoints.building.create(
        ownerSession,
        _building('Stock House', '+21671112002'),
      );
      await PackCatalog.assignCode(
        sessionBuilder.build(),
        building.id,
        'floor',
      );
      final category = await endpoints.menuCategory.create(
        ownerSession,
        MenuCategoryCreate(buildingId: building.id, name: 'Drinks'),
      );
      final article = await endpoints.menuArticle.create(
        ownerSession,
        MenuArticleCreate(
          buildingId: building.id,
          categoryId: category.id,
          name: 'Lemonade',
          price: 4,
        ),
      );
      final lemon = await endpoints.ingredient.create(
        ownerSession,
        IngredientCreate(
          buildingId: building.id,
          name: 'Lemon',
          unit: UnitsType.piece,
          currentStock: 1,
          thresholdStock: 0,
        ),
      );
      await endpoints.articleComposition.create(
        ownerSession,
        ArticleCompositionCreate(
          articleId: article.id,
          ingredientId: lemon.id,
          quantity: 1,
        ),
      );
      final tables = await endpoints.venueTable.create(
        ownerSession,
        VenueTableCreate(
          buildingId: building.id,
          count: 1,
          maxSeats: 2,
          isActive: true,
        ),
      );
      final customerSession = await _customer(
        sessionBuilder,
        endpoints,
        'order-stock',
        '+21622112004',
      );
      await expectLater(
        endpoints.customerOrder.place(
          customerSession,
          CustomerOrderPlace(
            buildingId: building.id,
            tableId: tables.single.id,
            items: [
              CustomerOrderItem(articleId: article.id),
              CustomerOrderItem(articleId: article.id),
            ],
          ),
        ),
        throwsA(
          isA<OrderException>().having(
            (error) => error.code,
            'code',
            OrderErrorCode.insufficientStock,
          ),
        ),
      );
      final stock = (await endpoints.ingredient.list(
        ownerSession,
        building.id,
      )).items;
      expect(stock.single.currentStock, 1);
    });

    test('when another customer asks then the order is hidden', () async {
      final ownerSession = await _owner(
        sessionBuilder,
        endpoints,
        'order-hide',
        '+21622112005',
      );
      final building = await endpoints.building.create(
        ownerSession,
        _building('Private House', '+21671112003'),
      );
      await PackCatalog.assignCode(
        sessionBuilder.build(),
        building.id,
        'floor',
      );
      final category = await endpoints.menuCategory.create(
        ownerSession,
        MenuCategoryCreate(buildingId: building.id, name: 'Bites'),
      );
      final article = await endpoints.menuArticle.create(
        ownerSession,
        MenuArticleCreate(
          buildingId: building.id,
          categoryId: category.id,
          name: 'Olive',
          price: 3,
        ),
      );
      final tables = await endpoints.venueTable.create(
        ownerSession,
        VenueTableCreate(
          buildingId: building.id,
          count: 1,
          maxSeats: 2,
          isActive: true,
        ),
      );
      final customerSession = await _customer(
        sessionBuilder,
        endpoints,
        'order-hide',
        '+21622112006',
      );
      final otherSession = await _customer(
        sessionBuilder,
        endpoints,
        'order-other',
        '+21622112007',
      );
      final placed = await endpoints.customerOrder.place(
        customerSession,
        CustomerOrderPlace(
          buildingId: building.id,
          tableId: tables.single.id,
          items: [
            CustomerOrderItem(articleId: article.id),
          ],
        ),
      );
      await expectLater(
        endpoints.customerOrder.get(otherSession, placed.id),
        throwsA(
          isA<OrderException>().having(
            (error) => error.code,
            'code',
            OrderErrorCode.notFound,
          ),
        ),
      );
      await expectLater(
        endpoints.customerOrder.list(
          ownerSession,
          DateTime.now().toUtc().subtract(const Duration(days: 1)),
          DateTime.now().toUtc().add(const Duration(days: 1)),
        ),
        throwsA(
          isA<AccountException>().having(
            (error) => error.code,
            'code',
            AccountErrorCode.notAuthorized,
          ),
        ),
      );
      await expectLater(
        endpoints.customerOrder.current(ownerSession),
        throwsA(
          isA<AccountException>().having(
            (error) => error.code,
            'code',
            AccountErrorCode.notAuthorized,
          ),
        ),
      );
      await expectLater(
        endpoints.customerOrder.append(
          otherSession,
          CustomerOrderAppend(
            orderId: placed.id,
            items: [CustomerOrderItem(articleId: article.id)],
          ),
        ),
        throwsA(
          isA<OrderException>().having(
            (error) => error.code,
            'code',
            OrderErrorCode.notFound,
          ),
        ),
      );
      await expectLater(
        endpoints.customerOrder.place(
          ownerSession,
          CustomerOrderPlace(
            buildingId: building.id,
            tableId: tables.single.id,
            items: [
              CustomerOrderItem(articleId: article.id),
            ],
          ),
        ),
        throwsA(
          isA<AccountException>().having(
            (error) => error.code,
            'code',
            AccountErrorCode.notAuthorized,
          ),
        ),
      );
    });

    test('venue switch turns off customer ordering', () async {
      final ownerSession = await _owner(
        sessionBuilder,
        endpoints,
        'order-off',
        '+21622112021',
      );
      final building = await endpoints.building.create(
        ownerSession,
        _building('Quiet House', '+21671112021'),
      );
      await PackCatalog.assignCode(
        sessionBuilder.build(),
        building.id,
        'floor',
      );
      final category = await endpoints.menuCategory.create(
        ownerSession,
        MenuCategoryCreate(buildingId: building.id, name: 'Plates'),
      );
      final article = await endpoints.menuArticle.create(
        ownerSession,
        MenuArticleCreate(
          buildingId: building.id,
          categoryId: category.id,
          name: 'Water',
          price: 2,
        ),
      );
      final tables = await endpoints.venueTable.create(
        ownerSession,
        VenueTableCreate(
          buildingId: building.id,
          count: 1,
          maxSeats: 2,
          isActive: true,
        ),
      );
      await endpoints.building.update(
        ownerSession,
        BuildingUpdate(
          id: building.id,
          name: building.name,
          type: building.type,
          address: building.address,
          latitude: building.latitude,
          longitude: building.longitude,
          openingMinutes: building.openingMinutes,
          closingMinutes: building.closingMinutes,
          currencyCode: building.currencyCode,
          phoneNumber: building.phoneNumber,
          otherLinks: building.otherLinks,
          tableMultiOrder: building.tableMultiOrder,
          allowAppendingItemsToOrder: building.allowAppendingItemsToOrder,
          strictMode: building.strictMode,
          strictModeSteps: building.strictModeSteps,
          customerOrderingEnabled: false,
        ),
      );
      final customerSession = await _customer(
        sessionBuilder,
        endpoints,
        'order-off',
        '+21622112022',
      );
      await expectLater(
        endpoints.customerOrder.place(
          customerSession,
          CustomerOrderPlace(
            buildingId: building.id,
            tableId: tables.single.id,
            items: [CustomerOrderItem(articleId: article.id)],
          ),
        ),
        throwsA(
          isA<OrderException>().having(
            (error) => error.code,
            'code',
            OrderErrorCode.customerOrderingDisabled,
          ),
        ),
      );
    });

    test(
      'status and cancellation are stored for the customer and can be marked read',
      () async {
        final ownerSession = await _owner(
          sessionBuilder,
          endpoints,
          'order-note',
          '+21622112031',
        );
        final building = await endpoints.building.create(
          ownerSession,
          _building('Notice House', '+21671112031'),
        );
        await PackCatalog.assignCode(
          sessionBuilder.build(),
          building.id,
          'floor',
        );
        await enableStrictMode(endpoints, ownerSession, building);
        final category = await endpoints.menuCategory.create(
          ownerSession,
          MenuCategoryCreate(buildingId: building.id, name: 'Tea'),
        );
        final article = await endpoints.menuArticle.create(
          ownerSession,
          MenuArticleCreate(
            buildingId: building.id,
            categoryId: category.id,
            name: 'Mint tea',
            price: 4,
          ),
        );
        final tables = await endpoints.venueTable.create(
          ownerSession,
          VenueTableCreate(
            buildingId: building.id,
            count: 1,
            maxSeats: 2,
            isActive: true,
          ),
        );
        final customerSession = await _customer(
          sessionBuilder,
          endpoints,
          'order-note',
          '+21622112032',
        );
        final otherSession = await _customer(
          sessionBuilder,
          endpoints,
          'order-note-other',
          '+21622112033',
        );
        final placed = await endpoints.customerOrder.place(
          customerSession,
          CustomerOrderPlace(
            buildingId: building.id,
            tableId: tables.single.id,
            items: [CustomerOrderItem(articleId: article.id)],
          ),
        );
        expect(await endpoints.notification.unreadCount(customerSession), 0);

        final updates = endpoints.notification.watch(customerSession);
        final pending = updates.first;
        await endpoints.order.updateItemStatus(
          ownerSession,
          OrderItemStatusUpdate(
            id: placed.lines.single.id,
            status: OrderItemStatus.picked,
          ),
        );
        final live = await pending.timeout(const Duration(seconds: 5));
        expect(live.kind, AppNotificationKind.orderItem);
        expect(live.itemStatus, OrderItemStatus.picked);
        expect(live.read, isFalse);
        expect(live.subjectId, placed.id);

        final page = await endpoints.notification.list(customerSession);
        expect(page.total, 1);
        expect(page.items.single.articleName, 'Mint tea');
        expect(await endpoints.notification.unreadCount(customerSession), 1);
        expect(
          (await endpoints.notification.list(
            customerSession,
            buildingId: building.id,
            unreadOnly: true,
          )).total,
          1,
        );
        expect(
          (await endpoints.notification.list(
            customerSession,
            buildingId: UuidValue.fromString(
              '01990000-0000-7000-8000-0000000000aa',
            ),
          )).total,
          0,
        );
        final monthStart = DateTime.utc(
          DateTime.now().toUtc().year,
          DateTime.now().toUtc().month,
        );
        expect(
          (await endpoints.notification.list(
            customerSession,
            createdFrom: monthStart,
            createdTo: DateTime.utc(monthStart.year, monthStart.month + 1),
          )).total,
          1,
        );
        await expectLater(
          endpoints.notification.list(
            customerSession,
            createdFrom: DateTime.utc(2026, 3, 1),
            createdTo: DateTime.utc(2026, 1, 1),
          ),
          throwsA(
            isA<NotificationException>().having(
              (error) => error.code,
              'code',
              NotificationErrorCode.invalidInput,
            ),
          ),
        );
        expect(
          (await endpoints.notification.list(otherSession)).items,
          isEmpty,
        );

        final read = await endpoints.notification.markRead(
          customerSession,
          page.items.single.id,
        );
        expect(read.read, isTrue);
        expect(await endpoints.notification.unreadCount(customerSession), 0);
        await expectLater(
          endpoints.notification.markRead(otherSession, page.items.single.id),
          throwsA(
            isA<NotificationException>().having(
              (error) => error.code,
              'code',
              NotificationErrorCode.notFound,
            ),
          ),
        );

        await endpoints.order.cancel(
          ownerSession,
          placed.id,
          OrderCancellationReason.closingSoon,
        );
        final afterCancel = await endpoints.notification.list(customerSession);
        final cancelled = afterCancel.items.firstWhere(
          (row) => row.kind == AppNotificationKind.order,
        );
        expect(cancelled.orderStatus, OrderStatus.cancelled);
        expect(
          cancelled.cancellationReason,
          OrderCancellationReason.closingSoon,
        );
        expect(await endpoints.notification.unreadCount(customerSession), 1);
        expect(
          await endpoints.notification.markAllRead(
            customerSession,
            buildingId: building.id,
          ),
          1,
        );
        expect(await endpoints.notification.unreadCount(customerSession), 0);
        expect(await endpoints.notification.markAllRead(otherSession), 0);
      },
    );
  });
}

BuildingCreate _building(String name, String phone) {
  return BuildingCreate(
    name: name,
    type: 'cafe',
    address: '1 Rue de la Paix',
    latitude: 36.8,
    longitude: 10.18,
    openingMinutes: 480,
    closingMinutes: 1320,
    phoneNumber: phone,
    otherLinks: const [],
    currencyCode: 'TND',
    strictModeSteps: [],
  );
}

Future<TestSessionBuilder> _owner(
  TestSessionBuilder sessionBuilder,
  TestEndpoints endpoints,
  String tag,
  String phone,
) async {
  final auth = await endpoints.ownerAuth.register(
    sessionBuilder,
    EmailRegisterCreate(
      email: '$tag-owner@example.com',
      password: 'password1',
      phoneNumber: phone,
      firstName: 'Owner',
      lastName: tag,
    ),
  );
  return sessionBuilder.copyWith(
    authentication: AuthenticationOverride.authenticationInfo(
      auth.owner!.id.uuid,
      {Scope('sip.owner')},
      authId: 'test-session-$tag-owner',
    ),
  );
}

Future<TestSessionBuilder> _customer(
  TestSessionBuilder sessionBuilder,
  TestEndpoints endpoints,
  String tag,
  String phone,
) async {
  final auth = await endpoints.customerAuth.register(
    sessionBuilder,
    EmailRegisterCreate(
      email: '$tag-guest@example.com',
      password: 'password1',
      phoneNumber: phone,
      firstName: 'Guest',
      lastName: tag,
    ),
  );
  return sessionBuilder.copyWith(
    authentication: AuthenticationOverride.authenticationInfo(
      auth.customer!.id.uuid,
      {Scope('sip.customer')},
      authId: 'test-session-$tag-customer',
    ),
  );
}
