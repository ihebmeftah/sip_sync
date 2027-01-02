import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:managment/core/widgets/app_status_views.dart';
import 'package:managment/features/cash_register/view_models/cash_register_view_model.dart';
import 'package:managment/features/orders/views/order_create_articles_view.dart';
import 'package:managment/features/products/view_models/categories_view_model.dart';
import 'package:managment/features/products/widgets/form_support.dart';
import 'package:managment/l10n/generated/app_localizations_en.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import 'floor_support.dart';
import 'setup_support.dart';

/// Answers the scanner plugin with a camera in [state]: 1 allowed, 2 denied.
void mockCamera(WidgetTester tester, {required int state}) {
  const channel = MethodChannel(
    'dev.steenbakker.mobile_scanner/scanner/method',
  );
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
    call,
  ) async {
    return switch (call.method) {
      'state' => state,
      'request' => state == 1,
      'start' => {
        'textureId': 1,
        'size': {'width': 100.0, 'height': 100.0},
        'numberOfCameras': 1,
        'currentTorchState': -1,
        'cameraDirection': 1,
      },
      _ => null,
    };
  });
  const events = MethodChannel('dev.steenbakker.mobile_scanner/scanner/event');
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    events,
    (_) async => null,
  );
}

void main() {
  final l10n = AppLocalizationsEn();

  group('edit link with an id that does not exist', () {
    for (final (path, list) in [
      ('tables/$unknownId/edit', 'tables'),
      ('products/categories/$unknownId/edit', 'products/categories'),
      ('products/articles/$unknownId/edit', 'products/articles'),
      ('products/articles/$unknownId/composition', 'products/articles'),
    ]) {
      testWidgets(path.replaceAll(unknownId, 'id'), (tester) async {
        final app = TestApp(tester, floorServer());
        await app.open(session: owner);
        await app.go('/b/$venueA/$path');
        expect(find.byType(AppEmptyView), findsOneWidget);
        expect(find.byType(TextFormField), findsNothing);
        await app.tap(find.text('Back to the list'));
        expect(app.location, '/b/$venueA/$list');
        await app.close();
      });
    }
  });

  testWidgets('a form opened by link saves and lands on its list', (
    tester,
  ) async {
    final app = TestApp(
      tester,
      floorServer()..answers['menuCategory/update'] = (_) => category(),
    );
    await app.open(session: owner);
    await app.go('/b/$venueA/products/categories/$categoryId/edit');
    await app.tap(find.text('Save category'));
    expect(tester.takeException(), isNull);
    expect(app.location, '/b/$venueA/products/categories');
    expect(find.text(l10n.noticeSaved), findsOneWidget);
    await app.close();
  });

  testWidgets('a failed save keeps the typed text', (tester) async {
    final app = TestApp(tester, floorServer());
    await app.open(session: owner);
    await app.go('/b/$venueA/products/categories/$categoryId/edit');
    await tester.enterText(find.byType(TextFormField).first, 'Cold drinks');
    await app.tap(find.text('Save category'));
    expect(find.text('Cold drinks'), findsOneWidget);
    expect(app.location, endsWith('/edit'));
    await app.close();
  });

  testWidgets('editing an article keeps every decimal of its price', (
    tester,
  ) async {
    final app = TestApp(tester, floorServer());
    await app.open(session: owner);
    await app.go('/b/$venueA/products/articles/$articleId/edit');
    expect(find.text('2.125'), findsOneWidget);
    await app.close();
  });

  testWidgets('the article form can add the missing category', (tester) async {
    final app = TestApp(
      tester,
      floorServer()..answers['menuCategory/list'] = (_) => categories([]),
    );
    await app.open(session: owner);
    await app.go('/b/$venueA/products/articles/new');
    await app.tap(find.text('Add category').last);
    expect(find.text(l10n.categoryName), findsOneWidget);
    await app.close();
  });

  testWidgets('a wrong recipe quantity is explained, not dropped', (
    tester,
  ) async {
    final app = TestApp(
      tester,
      floorServer()
        ..answers['articleComposition/list'] = ((_) => [
          ArticleCompositionView(
            id: uuid(unknownId),
            articleId: uuid(articleId),
            ingredientId: uuid(tableId),
            ingredientName: 'Beans',
            unit: UnitsType.gram,
            quantity: 0.005,
          ),
        ])
        ..answers['ingredient/list'] = ((_) =>
            IngredientPage(items: [], total: 0, limit: 100, offset: 0)),
    );
    await app.open(session: owner);
    await app.go('/b/$venueA/products/articles/$articleId/composition');
    await app.tap(find.byTooltip(l10n.editCompositionQuantity));
    expect(find.text('0.005'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).last, '0');
    await app.tap(find.text(l10n.save));
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text(l10n.validationIngredientRestock), findsOneWidget);
    await app.tap(find.text(l10n.cancel));
    expect(tester.takeException(), isNull);
    await app.close();
  });

  test('amounts accept a comma and refuse what the server refuses', () {
    expect(parseAmount('2,5'), 2.5);
    expect(parseAmount('NaN'), isNull);
    expect(parseAmount('Infinity'), isNull);
    expect(ProductValidators.price(l10n, 'NaN'), isNotNull);
    expect(ProductValidators.price(l10n, '0'), isNotNull);
    expect(ProductValidators.stock(l10n, '0'), isNull);
    expect(ProductValidators.stock(l10n, '-1'), isNotNull);
    expect(
      ProductValidators.stock(l10n, '100000001'),
      l10n.validationNumberTooLarge,
    );
    expect(
      ProductValidators.recipeQuantity(l10n, '1000001'),
      l10n.validationNumberTooLarge,
    );
  });

  testWidgets('a page that fails to load keeps the one on screen', (
    tester,
  ) async {
    final app = TestApp(
      tester,
      floorServer()
        ..answers['menuCategory/list'] = (_) =>
            categories([category()], total: 60),
    );
    await app.open(session: owner);
    await app.go('/b/$venueA/products/categories');
    app.server.answers.remove('menuCategory/list');
    await app.tap(find.text(l10n.nextPage));
    expect(find.text('Coffee'), findsOneWidget);

    Map<String, dynamic>? asked;
    app.server.answers['menuCategory/list'] = (args) {
      if (args['limit'] == 20) asked = args;
      return categories([category()], total: 60);
    };
    await app.container
        .read(categoriesViewModelProvider(venueA).notifier)
        .nextPage();
    expect(asked?['offset'], 20);
    await app.close();
  });

  group('cash register', () {
    FakeServer server() => floorServer()
      ..answers['cashRegister/current'] = ((_) => null)
      ..answers['cashRegister/list'] = ((_) => CashRegisterPage(
        items: [shift(unknownId)],
        total: 40,
        limit: 20,
        offset: 0,
      ));

    testWidgets('older shifts that fail to load leave the page usable', (
      tester,
    ) async {
      final app = TestApp(tester, server());
      await app.open(session: owner);
      await app.go('/b/$venueA/cash-register');
      app.server.answers.remove('cashRegister/list');
      await app.tap(find.text(l10n.nextPage));
      expect(find.text(l10n.cashRegisterOpen), findsOneWidget);
      expect(find.text(l10n.retry), findsOneWidget);
      await app.close();
    });

    testWidgets('an opened shift shows even when the reload fails', (
      tester,
    ) async {
      final app = TestApp(
        tester,
        server()
          ..answers['cashRegister/open'] = (_) =>
              shift(orderId, status: CashRegisterStatus.progress),
      );
      await app.open(session: owner);
      await app.go('/b/$venueA/cash-register');
      app.server.answers
        ..remove('cashRegister/current')
        ..remove('cashRegister/list');
      await app.container
          .read(cashRegisterViewModelProvider(venueA).notifier)
          .open();
      await app.settle();
      expect(find.text(l10n.cashRegisterClose), findsOneWidget);
      await app.close();
    });

    testWidgets('a failed open offers the typed count again', (tester) async {
      final app = TestApp(tester, server());
      await app.open(session: owner);
      await app.go('/b/$venueA/cash-register');
      await app.tap(find.text(l10n.cashRegisterOpen));
      await tester.enterText(find.byType(TextFormField), '12,5');
      await app.tap(find.text(l10n.cashRegisterOpen).last);
      await app.tap(find.text(l10n.cashRegisterOpen));
      expect(find.text('12,5'), findsOneWidget);
      await app.close();
    });
  });

  group('table scan', () {
    testWidgets('a refused camera leaves the table list as a way on', (
      tester,
    ) async {
      mockCamera(tester, state: 2);
      final app = TestApp(tester, floorServer());
      await app.open(session: owner);
      await app.go('/b/$venueA/tables/scan');
      expect(find.text(l10n.tableQrCameraDenied), findsOneWidget);
      expect(find.text(l10n.tableQrScanHint), findsNothing);
      await app.tap(find.text(l10n.tableQrPickInstead));
      expect(app.location, '/b/$venueA/tables');
      await app.close();
    });

    Future<void> scan(WidgetTester tester, TestApp app, String code) async {
      tester.widget<MobileScanner>(find.byType(MobileScanner)).onDetect!(
        BarcodeCapture(barcodes: [Barcode(rawValue: code)]),
      );
      await app.settle();
    }

    testWidgets('a dropped connection can be retried without a new scan', (
      tester,
    ) async {
      mockCamera(tester, state: 1);
      final app = TestApp(tester, floorServer());
      await app.open(session: owner);
      await app.go('/b/$venueA/tables/scan');
      app.server.answers.remove('venueTable/list');
      await scan(tester, app, 'sipsync:table:v1:$venueA:$tableId:7');
      expect(find.text(l10n.tableQrUnknownTable), findsNothing);
      expect(app.location, '/b/$venueA/tables/scan');

      app.server.answers['venueTable/list'] = (_) => [table()];
      await app.tap(find.text(l10n.retry).last);
      expect(find.byType(OrderCreateArticlesView), findsOneWidget);
      await app.close();
    });

    testWidgets('a sticker of another venue says so', (tester) async {
      mockCamera(tester, state: 1);
      final app = TestApp(tester, floorServer());
      await app.open(session: owner);
      await app.go('/b/$venueA/tables/scan');
      await scan(tester, app, 'sipsync:table:v1:$venueB:$tableId:7');
      expect(find.text(l10n.tableQrWrongBuilding), findsOneWidget);
      expect(app.location, '/b/$venueA/tables');
      await app.close();
    });
  });
}
