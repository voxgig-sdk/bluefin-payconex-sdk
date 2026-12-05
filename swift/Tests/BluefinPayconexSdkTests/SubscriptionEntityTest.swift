// subscription entity test (generated from the API model).

import XCTest

@testable import BluefinPayconexSdk

final class SubscriptionEntityTest: XCTestCase {
  func testInstance() {
    let sdk = BluefinPayconexSDK.testSDK(nil, nil)
    let ent = sdk.Subscription()
    XCTAssertEqual(ent.getName(), "subscription")
  }

  // An invalid request fails with validate's own error, before it is sent.
  func testValidate() throws {
    try XCTSkipUnless(SubscriptionEntityTest.hasFeature("validate"), "feature not present in this SDK: validate")
    let client = BluefinPayconexSDK.testSDK(nil, vm(("feature", .map(vm(("validate", .map(vm(("active", .bool(true))))))))))
    var err: Error? = nil
    do { _ = try client.Subscription().load(vm(("account_id", .int(1)), ("id", .string("x"))), nil) } catch { err = error }
    XCTAssertEqual((err as? BluefinPayconexError)?.code, "validate_failed",
      "expected validate_failed, got \(String(describing: err))")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
