// three_d_secure_auth entity test (generated from the API model).

import XCTest

@testable import BluefinPayconexSdk

final class ThreeDSecureAuthEntityTest: XCTestCase {
  func testInstance() {
    let sdk = BluefinPayconexSDK.testSDK(nil, nil)
    let ent = sdk.ThreeDSecureAuth()
    XCTAssertEqual(ent.getName(), "three_d_secure_auth")
  }

  // An invalid request fails with validate's own error, before it is sent.
  func testValidate() throws {
    try XCTSkipUnless(ThreeDSecureAuthEntityTest.hasFeature("validate"), "feature not present in this SDK: validate")
    let client = BluefinPayconexSDK.testSDK(nil, vm(("feature", .map(vm(("validate", .map(vm(("active", .bool(true))))))))))
    var err: Error? = nil
    do { _ = try client.ThreeDSecureAuth().create(vm(("account_id", .int(1)), ("resource_id", .string("x")), ("browser", .string("x")), ("card", .string("x")), ("purchase", .string("x")), ("shipping", .string("x"))), nil) } catch { err = error }
    XCTAssertEqual((err as? BluefinPayconexError)?.code, "validate_failed",
      "expected validate_failed, got \(String(describing: err))")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
