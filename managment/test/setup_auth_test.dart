import 'package:flutter_test/flutter_test.dart';
import 'package:managment/core/widgets/app_controls.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import 'setup_support.dart';

void main() {
  const wrong = 'Email or password is incorrect.';

  Object? refuse(Map<String, dynamic> _) => throw AccountException(
    message: '',
    code: AccountErrorCode.invalidCredentials,
  );

  Finder field(String label) => find.widgetWithText(AppTextField, label);

  testWidgets('an error stays on the page it belongs to', (tester) async {
    final app = TestApp(
      tester,
      FakeServer()..answers['ownerAuth/login'] = refuse,
    );
    await app.open();
    await tester.enterText(field('Email'), 'owner@example.com');
    await tester.enterText(field('Password'), 'password1');
    // The keyboard's done key submits.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await app.settle();
    expect(find.text(wrong), findsOneWidget);

    await app.go('/register');
    expect(find.text(wrong), findsNothing);
    await app.go('/sign-in');
    expect(find.text(wrong), findsNothing);
    await app.close();
  });

  testWidgets('a reset code can be sent again or to another email', (
    tester,
  ) async {
    final server = FakeServer()
      ..answers['ownerAuth/requestPasswordReset'] = ((_) =>
          PasswordResetRequestResult());
    final app = TestApp(tester, server);
    await app.open();
    await app.go('/forgot-password');
    await tester.enterText(field('Email'), 'typo@example.com');
    await app.tap(find.text('Send reset code'));
    await app.tap(find.text('Send a new code'));
    expect(server.count('ownerAuth/requestPasswordReset'), 2);

    await app.tap(find.text('Use another email'));
    expect(field('Reset code'), findsNothing);
    await tester.enterText(field('Email'), 'owner@example.com');
    expect(find.text('owner@example.com'), findsOneWidget);
    await app.close();
  });

  testWidgets('a wrong current password is reported on its field only', (
    tester,
  ) async {
    final app = TestApp(
      tester,
      FakeServer()
        ..answers['ownerAuth/me'] = ((_) => owner)
        ..answers['building/get'] = ((_) => venue(venueA))
        ..answers['ownerAuth/changePassword'] = refuse,
    );
    await app.open(session: owner);
    await app.go('/b/$venueA/profile');
    for (final label in [
      'Current password',
      'New password',
      'Confirm password',
    ]) {
      await tester.enterText(field(label), 'password1');
    }
    await app.tap(find.text('Update password'));
    expect(find.text('Current password is incorrect.'), findsOneWidget);
    expect(find.text(wrong), findsNothing);

    await app.go('/b/$venueA/configuration');
    await app.go('/b/$venueA/profile');
    expect(find.text('Current password is incorrect.'), findsNothing);
    await app.close();
  });
}
