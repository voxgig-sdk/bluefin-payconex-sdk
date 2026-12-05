// three_d_secure_browser_authenticate entity test (generated from the API model).

import XCTest

@testable import BluefinPayconexSdk

final class ThreeDSecureBrowserAuthenticateEntityTest: XCTestCase {
  func testInstance() {
    let sdk = BluefinPayconexSDK.testSDK(nil, nil)
    let ent = sdk.ThreeDSecureBrowserAuthenticate()
    XCTAssertEqual(ent.getName(), "three_d_secure_browser_authenticate")
  }

  // An invalid request fails with validate's own error, before it is sent.
  func testValidate() throws {
    try XCTSkipUnless(ThreeDSecureBrowserAuthenticateEntityTest.hasFeature("validate"), "feature not present in this SDK: validate")
    let client = BluefinPayconexSDK.testSDK(nil, vm(("feature", .map(vm(("validate", .map(vm(("active", .bool(true))))))))))
    var err: Error? = nil
    do { _ = try client.ThreeDSecureBrowserAuthenticate().create(vm(("account_id", .int(1)), ("resource_id", .string("x"))), nil) } catch { err = error }
    XCTAssertEqual((err as? BluefinPayconexError)?.code, "validate_failed",
      "expected validate_failed, got \(String(describing: err))")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
