import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'screenshot_defender_method_channel.dart';

/// The interface that implementations of screenshot_defender must implement.
///
/// Platform implementations should extend this class rather than implement it
/// as [ScreenshotDefenderPlatform] does not consider newly added methods to be
/// breaking changes. Extending this class (using [extends]) ensures that the
/// subclass will get the default implementation, while platform implementations
/// that [implements] this interface will be broken by newly added
/// [ScreenshotDefenderPlatform] methods.
abstract class ScreenshotDefenderPlatform extends PlatformInterface {
  /// Constructs a ScreenshotDefenderPlatform.
  ScreenshotDefenderPlatform() : super(token: _token);

  static final Object _token = Object();

  static ScreenshotDefenderPlatform _instance = MethodChannelScreenshotDefender();

  /// The default instance of [ScreenshotDefenderPlatform] to use.
  ///
  /// Defaults to [MethodChannelScreenshotDefender].
  static ScreenshotDefenderPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [ScreenshotDefenderPlatform] when
  /// they register themselves.
  static set instance(ScreenshotDefenderPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Blocks screenshots and screen recordings.
  Future<void> block() {
    throw UnimplementedError('block() has not been implemented.');
  }

  /// Allows screenshots and screen recordings.
  Future<void> unblock() {
    throw UnimplementedError('unblock() has not been implemented.');
  }
}
