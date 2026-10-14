// account_updater_schedule entity test (generated from the API model).

import XCTest

@testable import BluefinPayconexSdk

final class AccountUpdaterScheduleEntityTest: XCTestCase {
  func testInstance() {
    let sdk = BluefinPayconexSDK.testSDK(nil, nil)
    let ent = sdk.AccountUpdaterSchedule()
    XCTAssertEqual(ent.getName(), "account_updater_schedule")
  }

  // An invalid request fails with validate's own error, before it is sent.
  func testValidate() throws {
    try XCTSkipUnless(AccountUpdaterScheduleEntityTest.hasFeature("validate"), "feature not present in this SDK: validate")
    let client = BluefinPayconexSDK.testSDK(nil, vm(("feature", .map(vm(("validate", .map(vm(("active", .bool(true))))))))))
    var err: Error? = nil
    do { _ = try client.AccountUpdaterSchedule().create(vm(("account_id", .int(1)), ("periodId", .string("x")), ("tokens", .string("x"))), nil) } catch { err = error }
    XCTAssertEqual((err as? BluefinPayconexError)?.code, "validate_failed",
      "expected validate_failed, got \(String(describing: err))")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
