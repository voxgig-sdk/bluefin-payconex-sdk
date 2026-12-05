// Generated basic-flow test for the api_key_scope entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped ApiKeyScopeTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object ApiKeyScopeEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  private def hasFeature(name: String): Boolean = {
    val fm = Helpers.toMapAny(Config.sharedConfig().get("feature"))
    fm != null && fm.get(name) != null
  }

  final class FailHook extends BaseFeature("failhook", "0.0.1", true) {
    var unexpected = 0
    override def preSpec(ctx: Context): Unit = throw new RuntimeException("api_key_scope hook failed")
    override def preUnexpected(ctx: Context): Unit = unexpected += 1
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("api_key_scope.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.apiKeyScope(null)
      rep.check("api_key_scope.instance", ent != null, "expected non-null api_key_scope entity")
    }

    rep.scope("api_key_scope.stream.error") {
      val offline = om("net" -> om("offline" -> B(true)))
      val err = try {
        BluefinPayconexSDK.testSDK(offline, null).apiKeyScope(null).stream("list", null, null).toList
        null
      } catch { case e: RuntimeException => e }
      rep.check("api_key_scope.stream.error", err != null && String.valueOf(err.getMessage).contains("offline"),
        "expected the transport failure to raise from the stream, got " + err)

      BluefinPayconexSDK.testSDK(offline, null).apiKeyScope(null)
        .stream("list", null, om("ctrl" -> om("throw" -> B(false)))).toList

      if (hasFeature("rbac")) {
        val denied = BluefinPayconexSDK.testSDK(null,
          om("feature" -> om("rbac" -> om("active" -> B(true), "deny" -> B(true)))))
        val denyerr = try {
          denied.apiKeyScope(null).stream("list", null, null).toList
          null
        } catch { case e: SdkError => e }
        rep.check("api_key_scope.stream.denied", denyerr != null && "rbac_denied" == denyerr.code,
          "expected the rbac denial to raise from the stream, got " + denyerr)
      }
    }

    rep.scope("api_key_scope.stream.ctrl") {
      val explain = new LinkedHashMap[String, Object]()
      val ctrl = om("explain" -> explain)
      BluefinPayconexSDK.testSDK().apiKeyScope(null).stream("list", null, om("ctrl" -> ctrl)).toList
      rep.check("api_key_scope.stream.ctrl", 1 == ctrl.size() && (explain eq ctrl.get("explain")),
        "the stream changed the caller's ctrl")
      rep.check("api_key_scope.stream.explain", !explain.isEmpty(), "the caller's explain record was not filled")
    }

    rep.scope("api_key_scope.unexpected") {
      val hook = new FailHook()
      val client = new BluefinPayconexSDK(om("feature" -> om("test" -> om("active" -> B(true))), "extend" -> jl(hook)))
      val err = try {
        client.apiKeyScope(null).list(null, null)
        null
      } catch { case e: RuntimeException => e }
      rep.check("api_key_scope.unexpected.raise", err != null && String.valueOf(err.getMessage).contains("hook failed"),
        "expected the hook's failure, got " + err)
      rep.check("api_key_scope.unexpected.fired", hook.unexpected > 0, "PreUnexpected did not fire")

      val fired = hook.unexpected
      client.apiKeyScope(null).list(null, om("throw" -> B(false)))
      rep.check("api_key_scope.unexpected.nothrow", hook.unexpected > fired,
        "PreUnexpected did not fire under throw false")
    }

    rep.scope("api_key_scope.validate") {
      if (hasFeature("validate")) {
        val client = BluefinPayconexSDK.testSDK(null, om("feature" -> om("validate" -> om("active" -> B(true)))))
        val err = try {
          client.apiKeyScope(null).list(om("category" -> I(1)), null)
          null
        } catch { case e: SdkError => e }
        rep.check("api_key_scope.validate", err != null && "validate_failed" == err.code,
          "expected validate_failed, got " + err)
      }
    }

    rep.scope("api_key_scope.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/api_key_scope/ApiKeyScopeTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("api_key_scope01", "API_KEY_SCOPE01")
      idmap.put("api_key_scope02", "API_KEY_SCOPE02")
      idmap.put("api_key_scope03", "API_KEY_SCOPE03")
      val now = System.currentTimeMillis()

      // LIST
      val apiKeyScopeRef01Ent = client.apiKeyScope(null)
      val apiKeyScopeRef01Match = new LinkedHashMap[String, Object]()
      val apiKeyScopeRef01ListResult = apiKeyScopeRef01Ent.list(apiKeyScopeRef01Match, null)
      rep.check("api_key_scope.list.islist", apiKeyScopeRef01ListResult.isInstanceOf[JList[?]], "expected list result to be an array, got " + apiKeyScopeRef01ListResult)
    }
  }
}
