/// Configuration constants shared between Dart and the native platforms.
class AppConfig {
  AppConfig._();

  /// Method channel name.
  static const String channel = 'screenshot_defender';

  /// Method name to block screenshots.
  static const String blockScreenshot = 'block_screenshot';

  /// Method name to unblock screenshots.
  static const String unBlockScreenshot = 'unblock_screenshot';
}