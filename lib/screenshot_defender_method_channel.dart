import 'package:flutter/services.dart';
import 'package:screenshot_defender/appconfig.dart';

import 'screenshot_defender_platform_interface.dart';

/// An implementation of [ScreenshotDefenderPlatform] that uses method channels.
class MethodChannelScreenshotDefender extends ScreenshotDefenderPlatform {
  /// The method channel used to interact with the native platform.
  final methodChannel = MethodChannel(AppConfig.channel);

  @override
  Future<void> block() async {
    // Send method call to block screenshots.
    await methodChannel.invokeMethod<String>(AppConfig.blockScreenshot);
  }

  @override
  Future<void> unblock() async {
    // Send method call to unblock screenshots.
    await methodChannel.invokeMethod<String>(AppConfig.unBlockScreenshot);
  }
}
