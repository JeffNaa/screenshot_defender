import Flutter
import UIKit

public class ScreenshotDefenderPlugin: NSObject, FlutterPlugin {
  private let blockScreenshotHelper = BlockScreenshotHelper()

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: AppConfig.channel, binaryMessenger: registrar.messenger())
    let instance = ScreenshotDefenderPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case AppConfig.blockScreenshot:
      blockScreenshotHelper.blockScreenshot()
      result(nil)
    case AppConfig.unBlockScreenshot:
      blockScreenshotHelper.unblockScreenshot()
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}
