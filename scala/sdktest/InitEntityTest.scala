// Generated basic-flow test for the init entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped InitTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object InitEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  private def hasFeature(name: String): Boolean = {
    val fm = Helpers.toMapAny(Config.sharedConfig().get("feature"))
    fm != null && fm.get(name) != null
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("init.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.init(null)
      rep.check("init.instance", ent != null, "expected non-null init entity")
    }

    rep.scope("init.validate") {
      if (hasFeature("validate")) {
        val client = BluefinPayconexSDK.testSDK(null, om("feature" -> om("validate" -> om("active" -> B(true)))))
        val err = try {
          client.init(null).create(om("account_id" -> I(1), "shippingAddress" -> "x"), null)
          null
        } catch { case e: SdkError => e }
        rep.check("init.validate", err != null && "validate_failed" == err.code,
          "expected validate_failed, got " + err)
      }
    }

    rep.scope("init.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/init/InitTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("init01", "INIT01")
      idmap.put("init02", "INIT02")
      idmap.put("init03", "INIT03")
      idmap.put("account01", "ACCOUNT01")
      val now = System.currentTimeMillis()

      // CREATE
      val initRef01Ent = client.init(null)
      var initRef01Data = Helpers.toMapAny(Struct.getprop(
          Struct.getpath(entityData, "new.init"), "init_ref01"))
      initRef01Data.put("account_id", idmap.get("account01"))
      val initRef01DataResult = initRef01Ent.create(initRef01Data, null)
      initRef01Data = Helpers.toMapAny(initRef01DataResult match { case e: SdkEntity => e.data(); case o => o })
      rep.check("init.create.map", initRef01Data != null, "expected create result to be a map")
    }
  }
}
