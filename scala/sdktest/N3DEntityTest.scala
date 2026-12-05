// Generated basic-flow test for the n3_d entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped N3DTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object N3DEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  def run(rep: SdkTestReport): Unit = {
    rep.scope("n3_d.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.n3D(null)
      rep.check("n3_d.instance", ent != null, "expected non-null n3_d entity")
    }

    rep.scope("n3_d.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/n3_d/N3DTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("n3_d01", "N3_D01")
      idmap.put("n3_d02", "N3_D02")
      idmap.put("n3_d03", "N3_D03")
      idmap.put("account01", "ACCOUNT01")
      idmap.put("account02", "ACCOUNT02")
      idmap.put("account03", "ACCOUNT03")
      val now = System.currentTimeMillis()
    }
  }
}
