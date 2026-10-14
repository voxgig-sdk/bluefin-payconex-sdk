// Generated basic-flow test for the list_api_key_scopes_entry entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped ListApiKeyScopesEntryTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object ListApiKeyScopesEntryEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  private def hasFeature(name: String): Boolean = {
    val fm = Helpers.toMapAny(Config.sharedConfig().get("feature"))
    fm != null && fm.get(name) != null
  }

  final class FailHook extends BaseFeature("failhook", "0.0.1", true) {
    var unexpected = 0
    override def preSpec(ctx: Context): Unit = throw new RuntimeException("list_api_key_scopes_entry hook failed")
    override def preUnexpected(ctx: Context): Unit = unexpected += 1
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("list_api_key_scopes_entry.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.listApiKeyScopesEntry(null)
      rep.check("list_api_key_scopes_entry.instance", ent != null, "expected non-null list_api_key_scopes_entry entity")
    }

    rep.scope("list_api_key_scopes_entry.stream.error") {
      val offline = om("net" -> om("offline" -> B(true)))
      val err = try {
        BluefinPayconexSDK.testSDK(offline, null).listApiKeyScopesEntry(null).stream("list", null, null).toList
        null
      } catch { case e: RuntimeException => e }
      rep.check("list_api_key_scopes_entry.stream.error", err != null && String.valueOf(err.getMessage).contains("offline"),
        "expected the transport failure to raise from the stream, got " + err)

      BluefinPayconexSDK.testSDK(offline, null).listApiKeyScopesEntry(null)
        .stream("list", null, om("ctrl" -> om("throw" -> B(false)))).toList

      if (hasFeature("rbac")) {
        val denied = BluefinPayconexSDK.testSDK(null,
          om("feature" -> om("rbac" -> om("active" -> B(true), "deny" -> B(true)))))
        val denyerr = try {
          denied.listApiKeyScopesEntry(null).stream("list", null, null).toList
          null
        } catch { case e: SdkError => e }
        rep.check("list_api_key_scopes_entry.stream.denied", denyerr != null && "rbac_denied" == denyerr.code,
          "expected the rbac denial to raise from the stream, got " + denyerr)
      }
    }

    rep.scope("list_api_key_scopes_entry.stream.ctrl") {
      val explain = new LinkedHashMap[String, Object]()
      val ctrl = om("explain" -> explain)
      BluefinPayconexSDK.testSDK().listApiKeyScopesEntry(null).stream("list", null, om("ctrl" -> ctrl)).toList
      rep.check("list_api_key_scopes_entry.stream.ctrl", 1 == ctrl.size() && (explain eq ctrl.get("explain")),
        "the stream changed the caller's ctrl")
      rep.check("list_api_key_scopes_entry.stream.explain", !explain.isEmpty(), "the caller's explain record was not filled")
    }

    rep.scope("list_api_key_scopes_entry.unexpected") {
      val hook = new FailHook()
      val client = new BluefinPayconexSDK(om("feature" -> om("test" -> om("active" -> B(true))), "extend" -> jl(hook)))
      val err = try {
        client.listApiKeyScopesEntry(null).list(null, null)
        null
      } catch { case e: RuntimeException => e }
      rep.check("list_api_key_scopes_entry.unexpected.raise", err != null && String.valueOf(err.getMessage).contains("hook failed"),
        "expected the hook's failure, got " + err)
      rep.check("list_api_key_scopes_entry.unexpected.fired", hook.unexpected > 0, "PreUnexpected did not fire")

      val fired = hook.unexpected
      client.listApiKeyScopesEntry(null).list(null, om("throw" -> B(false)))
      rep.check("list_api_key_scopes_entry.unexpected.nothrow", hook.unexpected > fired,
        "PreUnexpected did not fire under throw false")
    }

    rep.scope("list_api_key_scopes_entry.validate") {
      if (hasFeature("validate")) {
        val client = BluefinPayconexSDK.testSDK(null, om("feature" -> om("validate" -> om("active" -> B(true)))))
        val err = try {
          client.listApiKeyScopesEntry(null).list(om("category" -> I(1)), null)
          null
        } catch { case e: SdkError => e }
        rep.check("list_api_key_scopes_entry.validate", err != null && "validate_failed" == err.code,
          "expected validate_failed, got " + err)
      }
    }

    rep.scope("list_api_key_scopes_entry.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/list_api_key_scopes_entry/ListApiKeyScopesEntryTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("list_api_key_scopes_entry01", "LIST_API_KEY_SCOPES_ENTRY01")
      idmap.put("list_api_key_scopes_entry02", "LIST_API_KEY_SCOPES_ENTRY02")
      idmap.put("list_api_key_scopes_entry03", "LIST_API_KEY_SCOPES_ENTRY03")
      val now = System.currentTimeMillis()

      // LIST
      val listApiKeyScopesEntryRef01Ent = client.listApiKeyScopesEntry(null)
      val listApiKeyScopesEntryRef01Match = new LinkedHashMap[String, Object]()
      val listApiKeyScopesEntryRef01ListResult = listApiKeyScopesEntryRef01Ent.list(listApiKeyScopesEntryRef01Match, null)
      rep.check("list_api_key_scopes_entry.list.islist", listApiKeyScopesEntryRef01ListResult.isInstanceOf[JList[?]], "expected list result to be an array, got " + listApiKeyScopesEntryRef01ListResult)
    }
  }
}
