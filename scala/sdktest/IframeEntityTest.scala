// Generated basic-flow test for the iframe entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped IframeTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object IframeEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  private def hasFeature(name: String): Boolean = {
    val fm = Helpers.toMapAny(Config.sharedConfig().get("feature"))
    fm != null && fm.get(name) != null
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("iframe.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.iframe(null)
      rep.check("iframe.instance", ent != null, "expected non-null iframe entity")
    }

    rep.scope("iframe.validate") {
      if (hasFeature("validate")) {
        val client = BluefinPayconexSDK.testSDK(null, om("feature" -> om("validate" -> om("active" -> B(true)))))
        val err = try {
          client.iframe(null).list(om("account_id" -> I(1)), null)
          null
        } catch { case e: SdkError => e }
        rep.check("iframe.validate", err != null && "validate_failed" == err.code,
          "expected validate_failed, got " + err)
      }
    }

    rep.scope("iframe.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/iframe/IframeTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("iframe01", "IFRAME01")
      idmap.put("iframe02", "IFRAME02")
      idmap.put("iframe03", "IFRAME03")
      idmap.put("payment_iframe01", "PAYMENT_IFRAME01")
      idmap.put("payment_iframe02", "PAYMENT_IFRAME02")
      idmap.put("payment_iframe03", "PAYMENT_IFRAME03")
      idmap.put("account01", "ACCOUNT01")
      val now = System.currentTimeMillis()

      // CREATE
      val iframeRef01Ent = client.iframe(null)
      var iframeRef01Data = Helpers.toMapAny(Struct.getprop(
          Struct.getpath(entityData, "new.iframe"), "iframe_ref01"))
      iframeRef01Data.put("account_id", idmap.get("account01"))
      val iframeRef01DataResult = iframeRef01Ent.create(iframeRef01Data, null)
      iframeRef01Data = Helpers.toMapAny(iframeRef01DataResult match { case e: SdkEntity => e.data(); case o => o })
      rep.check("iframe.create.map", iframeRef01Data != null, "expected create result to be a map")
      rep.check("iframe.create.id", iframeRef01Data != null && iframeRef01Data.get("id") != null, "expected created entity to have an id")

      // LIST
      val iframeRef01Match = new LinkedHashMap[String, Object]()
      iframeRef01Match.put("account_id", idmap.get("account01"))
      val iframeRef01ListResult = iframeRef01Ent.list(iframeRef01Match, null)
      rep.check("iframe.list.islist", iframeRef01ListResult.isInstanceOf[JList[?]], "expected list result to be an array, got " + iframeRef01ListResult)
      val iframeRef01List = iframeRef01ListResult.asInstanceOf[JList[Object]]
      val iframeRef01ListFound = Struct.select(
          SdkTestSupport.entityListToData(iframeRef01List), SdkTestSupport.om("id" -> iframeRef01Data.get("id")))
      rep.check("iframe.list.exists", !Struct.isempty(iframeRef01ListFound), "expected to find created entity in list")
    }
  }
}
