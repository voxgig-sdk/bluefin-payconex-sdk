// Generated basic-flow test for the iframe_instance entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped IframeInstanceTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object IframeInstanceEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  private def hasFeature(name: String): Boolean = {
    val fm = Helpers.toMapAny(Config.sharedConfig().get("feature"))
    fm != null && fm.get(name) != null
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("iframe_instance.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.iframeInstance(null)
      rep.check("iframe_instance.instance", ent != null, "expected non-null iframe_instance entity")
    }

    rep.scope("iframe_instance.validate") {
      if (hasFeature("validate")) {
        val client = BluefinPayconexSDK.testSDK(null, om("feature" -> om("validate" -> om("active" -> B(true)))))
        val err = try {
          client.iframeInstance(null).load(om("account_id" -> I(1), "id" -> "x", "payment_iframe_id" -> "x"), null)
          null
        } catch { case e: SdkError => e }
        rep.check("iframe_instance.validate", err != null && "validate_failed" == err.code,
          "expected validate_failed, got " + err)
      }
    }

    rep.scope("iframe_instance.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/iframe_instance/IframeInstanceTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("iframe_instance01", "IFRAME_INSTANCE01")
      idmap.put("iframe_instance02", "IFRAME_INSTANCE02")
      idmap.put("iframe_instance03", "IFRAME_INSTANCE03")
      idmap.put("account01", "ACCOUNT01")
      idmap.put("account02", "ACCOUNT02")
      idmap.put("account03", "ACCOUNT03")
      idmap.put("payment_iframe01", "PAYMENT_IFRAME01")
      val now = System.currentTimeMillis()

      // CREATE
      val iframeInstanceRef01Ent = client.iframeInstance(null)
      var iframeInstanceRef01Data = Helpers.toMapAny(Struct.getprop(
          Struct.getpath(entityData, "new.iframe_instance"), "iframe_instance_ref01"))
      iframeInstanceRef01Data.put("account_id", idmap.get("account01"))
      iframeInstanceRef01Data.put("payment_iframe_id", idmap.get("payment_iframe01"))
      val iframeInstanceRef01DataResult = iframeInstanceRef01Ent.create(iframeInstanceRef01Data, null)
      iframeInstanceRef01Data = Helpers.toMapAny(iframeInstanceRef01DataResult match { case e: SdkEntity => e.data(); case o => o })
      rep.check("iframe_instance.create.map", iframeInstanceRef01Data != null, "expected create result to be a map")
      rep.check("iframe_instance.create.id", iframeInstanceRef01Data != null && iframeInstanceRef01Data.get("id") != null, "expected created entity to have an id")

      // LOAD
      val iframeInstanceRef01MatchDt0 = new LinkedHashMap[String, Object]()
      iframeInstanceRef01MatchDt0.put("id", iframeInstanceRef01Data.get("id"))
      iframeInstanceRef01MatchDt0.put("account_id", Option(idmap.get("account_id")).getOrElse(idmap.get("account01")))
      iframeInstanceRef01MatchDt0.put("payment_iframe_id", Option(idmap.get("payment_iframe_id")).getOrElse(idmap.get("payment_iframe01")))
      val iframeInstanceRef01DataDt0Loaded = iframeInstanceRef01Ent.load(iframeInstanceRef01MatchDt0, null)
      val iframeInstanceRef01DataDt0LoadResult = Helpers.toMapAny(iframeInstanceRef01DataDt0Loaded match { case e: SdkEntity => e.data(); case o => o })
      rep.check("iframe_instance.load.map", iframeInstanceRef01DataDt0LoadResult != null, "expected load result to be a map")
      rep.eq("iframe_instance.load.id", iframeInstanceRef01Data.get("id"), iframeInstanceRef01DataDt0LoadResult.get("id"))
    }
  }
}
