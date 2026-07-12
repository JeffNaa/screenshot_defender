
import 'screenshot_defender_platform_interface.dart';

class ScreenshotDefender {
  /// Blocks screenshots and screen recordings on the platform.
  Future<void> block() {
    return ScreenshotDefenderPlatform.instance.block();
  }

  /// Allows screenshots and screen recordings on the platform.
  Future<void> unblock() {
    return ScreenshotDefenderPlatform.instance.unblock();
  }
}
