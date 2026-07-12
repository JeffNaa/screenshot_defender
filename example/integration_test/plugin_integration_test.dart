// This is a basic Flutter integration test.
//
// Since integration tests run in a full Flutter application, they can interact
// with the host side of a plugin implementation, unlike Dart unit tests.
//
// For more information about Flutter integration tests, please see
// https://docs.flutter.dev/cookbook/testing/integration/introduction

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:screenshot_defender/screenshot_defender.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('block and unblock complete without error', (WidgetTester tester) async {
    final ScreenshotDefender plugin = ScreenshotDefender();

    // These calls communicate with the platform; they should complete
    // without throwing.
    await expectLater(plugin.block(), completes);
    await expectLater(plugin.unblock(), completes);
  });
}
