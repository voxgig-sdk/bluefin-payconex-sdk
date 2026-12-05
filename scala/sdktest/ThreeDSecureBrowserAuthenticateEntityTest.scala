// Generated basic-flow test for the three_d_secure_browser_authenticate entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped ThreeDSecureBrowserAuthenticateTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object ThreeDSecureBrowserAuthenticateEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  private def hasFeature(name: String): Boolean = {
    val fm = Helpers.toMapAny(Config.sharedConfig().get("feature"))
    fm != null && fm.get(name) != null
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("three_d_secure_browser_authenticate.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.threeDSecureBrowserAuthenticate(null)
      rep.check("three_d_secure_browser_authenticate.instance", ent != null, "expected non-null three_d_secure_browser_authenticate entity")
    }

    rep.scope("three_d_secure_browser_authenticate.validate") {
      if (hasFeature("validate")) {
        val client = BluefinPayconexSDK.testSDK(null, om("feature" -> om("validate" -> om("active" -> B(true)))))
        val err = try {
          client.threeDSecureBrowserAuthenticate(null).create(om("account_id" -> I(1), "resource_id" -> "x"), null)
          null
        } catch { case e: SdkError => e }
        rep.check("three_d_secure_browser_authenticate.validate", err != null && "validate_failed" == err.code,
          "expected validate_failed, got " + err)
      }
    }

    rep.scope("three_d_secure_browser_authenticate.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/three_d_secure_browser_authenticate/ThreeDSecureBrowserAuthenticateTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("three_d_secure_browser_authenticate01", "THREE_D_SECURE_BROWSER_AUTHENTICATE01")
      idmap.put("three_d_secure_browser_authenticate02", "THREE_D_SECURE_BROWSER_AUTHENTICATE02")
      idmap.put("three_d_secure_browser_authenticate03", "THREE_D_SECURE_BROWSER_AUTHENTICATE03")
      idmap.put("account01", "ACCOUNT01")
      idmap.put("account02", "ACCOUNT02")
      idmap.put("account03", "ACCOUNT03")
      idmap.put("resource01", "RESOURCE01")
      val now = System.currentTimeMillis()

      // CREATE
      val threeDSecureBrowserAuthenticateRef01Ent = client.threeDSecureBrowserAuthenticate(null)
      var threeDSecureBrowserAuthenticateRef01Data = Helpers.toMapAny(Struct.getprop(
          Struct.getpath(entityData, "new.three_d_secure_browser_authenticate"), "three_d_secure_browser_authenticate_ref01"))
      threeDSecureBrowserAuthenticateRef01Data.put("account_id", idmap.get("account01"))
      threeDSecureBrowserAuthenticateRef01Data.put("resource_id", idmap.get("resource01"))
      val threeDSecureBrowserAuthenticateRef01DataResult = threeDSecureBrowserAuthenticateRef01Ent.create(threeDSecureBrowserAuthenticateRef01Data, null)
      threeDSecureBrowserAuthenticateRef01Data = Helpers.toMapAny(threeDSecureBrowserAuthenticateRef01DataResult match { case e: SdkEntity => e.data(); case o => o })
      rep.check("three_d_secure_browser_authenticate.create.map", threeDSecureBrowserAuthenticateRef01Data != null, "expected create result to be a map")
    }
  }
}
