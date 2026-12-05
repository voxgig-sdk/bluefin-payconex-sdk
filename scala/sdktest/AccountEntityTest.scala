// Generated basic-flow test for the account entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped AccountTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object AccountEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  def run(rep: SdkTestReport): Unit = {
    rep.scope("account.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.account(null)
      rep.check("account.instance", ent != null, "expected non-null account entity")
    }

    rep.scope("account.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/account/AccountTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("account01", "ACCOUNT01")
      idmap.put("account02", "ACCOUNT02")
      idmap.put("account03", "ACCOUNT03")
      val now = System.currentTimeMillis()
    }
  }
}
