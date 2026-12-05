// account entity test (generated from the API model).

import XCTest

@testable import BluefinPayconexSdk

final class AccountEntityTest: XCTestCase {
  func testInstance() {
    let sdk = BluefinPayconexSDK.testSDK(nil, nil)
    let ent = sdk.Account()
    XCTAssertEqual(ent.getName(), "account")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
