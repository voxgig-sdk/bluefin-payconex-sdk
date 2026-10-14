// Generated basic-flow test for the three_d_secure_auth entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped ThreeDSecureAuthTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object ThreeDSecureAuthEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  private def hasFeature(name: String): Boolean = {
    val fm = Helpers.toMapAny(Config.sharedConfig().get("feature"))
    fm != null && fm.get(name) != null
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("three_d_secure_auth.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.threeDSecureAuth(null)
      rep.check("three_d_secure_auth.instance", ent != null, "expected non-null three_d_secure_auth entity")
    }

    rep.scope("three_d_secure_auth.validate") {
      if (hasFeature("validate")) {
        val client = BluefinPayconexSDK.testSDK(null, om("feature" -> om("validate" -> om("active" -> B(true)))))
        val err = try {
          client.threeDSecureAuth(null).create(om("account_id" -> I(1), "resource_id" -> "x", "browser" -> "x", "card" -> "x", "purchase" -> "x", "shipping" -> "x"), null)
          null
        } catch { case e: SdkError => e }
        rep.check("three_d_secure_auth.validate", err != null && "validate_failed" == err.code,
          "expected validate_failed, got " + err)
      }
    }

    rep.scope("three_d_secure_auth.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/three_d_secure_auth/ThreeDSecureAuthTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("three_d_secure_auth01", "THREE_D_SECURE_AUTH01")
      idmap.put("three_d_secure_auth02", "THREE_D_SECURE_AUTH02")
      idmap.put("three_d_secure_auth03", "THREE_D_SECURE_AUTH03")
      idmap.put("account01", "ACCOUNT01")
      idmap.put("resource01", "RESOURCE01")
      val now = System.currentTimeMillis()

      // CREATE
      val threeDSecureAuthRef01Ent = client.threeDSecureAuth(null)
      var threeDSecureAuthRef01Data = Helpers.toMapAny(Struct.getprop(
          Struct.getpath(entityData, "new.three_d_secure_auth"), "three_d_secure_auth_ref01"))
      threeDSecureAuthRef01Data.put("account_id", idmap.get("account01"))
      threeDSecureAuthRef01Data.put("resource_id", idmap.get("resource01"))
      val threeDSecureAuthRef01DataResult = threeDSecureAuthRef01Ent.create(threeDSecureAuthRef01Data, null)
      threeDSecureAuthRef01Data = Helpers.toMapAny(threeDSecureAuthRef01DataResult match { case e: SdkEntity => e.data(); case o => o })
      rep.check("three_d_secure_auth.create.map", threeDSecureAuthRef01Data != null, "expected create result to be a map")
    }
  }
}
