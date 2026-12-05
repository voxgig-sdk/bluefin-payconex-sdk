// n3_d entity test (generated from the API model).

import XCTest

@testable import BluefinPayconexSdk

final class N3DEntityTest: XCTestCase {
  func testInstance() {
    let sdk = BluefinPayconexSDK.testSDK(nil, nil)
    let ent = sdk.N3D()
    XCTAssertEqual(ent.getName(), "n3_d")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
