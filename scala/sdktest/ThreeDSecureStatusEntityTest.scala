// Generated basic-flow test for the three_d_secure_status entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped ThreeDSecureStatusTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object ThreeDSecureStatusEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  private def hasFeature(name: String): Boolean = {
    val fm = Helpers.toMapAny(Config.sharedConfig().get("feature"))
    fm != null && fm.get(name) != null
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("three_d_secure_status.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.threeDSecureStatus(null)
      rep.check("three_d_secure_status.instance", ent != null, "expected non-null three_d_secure_status entity")
    }

    rep.scope("three_d_secure_status.validate") {
      if (hasFeature("validate")) {
        val client = BluefinPayconexSDK.testSDK(null, om("feature" -> om("validate" -> om("active" -> B(true)))))
        val err = try {
          client.threeDSecureStatus(null).load(om("account_id" -> I(1), "resource_id" -> "x"), null)
          null
        } catch { case e: SdkError => e }
        rep.check("three_d_secure_status.validate", err != null && "validate_failed" == err.code,
          "expected validate_failed, got " + err)
      }
    }

    rep.scope("three_d_secure_status.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/three_d_secure_status/ThreeDSecureStatusTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("three_d_secure_status01", "THREE_D_SECURE_STATUS01")
      idmap.put("three_d_secure_status02", "THREE_D_SECURE_STATUS02")
      idmap.put("three_d_secure_status03", "THREE_D_SECURE_STATUS03")
      val now = System.currentTimeMillis()
    }
  }
}
