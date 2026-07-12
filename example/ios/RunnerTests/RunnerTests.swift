import Flutter
import UIKit
import XCTest

@testable import screenshot_defender

// Unit tests for the Swift portion of this plugin's implementation.
//
// See https://developer.apple.com/documentation/xctest for more information about using XCTest.

class RunnerTests: XCTestCase {

  func testBlockScreenshotReturnsNil() {
    let plugin = ScreenshotDefenderPlugin()

    let call = FlutterMethodCall(methodName: AppConfig.blockScreenshot, arguments: [])

    let resultExpectation = expectation(description: "result block must be called.")
    plugin.handle(call) { result in
      XCTAssertNil(result)
      resultExpectation.fulfill()
    }
    waitForExpectations(timeout: 1)
  }

  func testUnblockScreenshotReturnsNil() {
    let plugin = ScreenshotDefenderPlugin()

    let call = FlutterMethodCall(methodName: AppConfig.unBlockScreenshot, arguments: [])

    let resultExpectation = expectation(description: "result block must be called.")
    plugin.handle(call) { result in
      XCTAssertNil(result)
      resultExpectation.fulfill()
    }
    waitForExpectations(timeout: 1)
  }

  func testUnknownMethodReturnsNotImplemented() {
    let plugin = ScreenshotDefenderPlugin()

    let call = FlutterMethodCall(methodName: "unknownMethod", arguments: [])

    let resultExpectation = expectation(description: "result block must be called.")
    plugin.handle(call) { result in
      XCTAssert(result is FlutterError)
      resultExpectation.fulfill()
    }
    waitForExpectations(timeout: 1)
  }

}
