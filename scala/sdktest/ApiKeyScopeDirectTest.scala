// Generated direct-call tests for the api_key_scope entity (mirrors the java
// TestDirect generator). A dependency-free scala-cli test object driven by
// SdkEntityTestMain: an offline mock transport records each call and the
// asserts confirm path-param substitution and the response shape.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}
import java.util.function.{BiFunction, Supplier}

import voxgig.bluefinpayconexsdk.core.{Helpers, SdkEntity, BluefinPayconexSDK}

object ApiKeyScopeDirectTest {

  private class DirectSetup(val client: BluefinPayconexSDK, val calls: JList[JMap[String, Object]], val body: String)

  private def directSetup(mockres: Object): DirectSetup = {
    val calls = new ArrayList[JMap[String, Object]]()
    val mockdata: Object = if (mockres != null) mockres else SdkTestSupport.om("id" -> "direct01")
    val body = voxgig.bluefinpayconexsdk.utility.struct.Struct.jsonify(mockdata)
    val mockFetch: BiFunction[String, JMap[String, Object], Object] =
      (url, init) => {
        calls.add(SdkTestSupport.om("url" -> url, "init" -> init))
        val js: Supplier[Object] = () => mockdata
        SdkTestSupport.om(
          "status" -> SdkTestSupport.I(200),
          "statusText" -> "OK",
          "headers" -> new LinkedHashMap[String, Object](),
          "json" -> js,
          "body" -> body)
      }
    val client = new BluefinPayconexSDK(SdkTestSupport.om(
      "auth" -> null,
      "base" -> "http://localhost:8080",
      "system" -> SdkTestSupport.om("fetch" -> mockFetch)))
    new DirectSetup(client, calls, body)
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("direct-list-api_key_scope") {
      val setup = directSetup(SdkTestSupport.jl(
          SdkTestSupport.om("id" -> "direct01"),
          SdkTestSupport.om("id" -> "direct02")))
      val client = setup.client

      val params = new LinkedHashMap[String, Object]()
      val result = client.direct(SdkTestSupport.om(
          "path" -> "api/v4/api-key-scopes",
          "method" -> "GET",
          "params" -> params))

      rep.eq("direct-list-api_key_scope.ok", java.lang.Boolean.TRUE, result.get("ok"))
      rep.eqI("direct-list-api_key_scope.status", 200, Helpers.toInt(result.get("status")))
      rep.check("direct-list-api_key_scope.islist", result.get("data").isInstanceOf[JList[?]], "expected data to be an array, got " + result.get("data"))
      val listData = result.get("data").asInstanceOf[JList[Object]]
      rep.eqI("direct-list-api_key_scope.size", 2, listData.size())
      rep.eq("direct-list-api_key_scope.text", setup.body, result.get("text"))
      rep.eqI("direct-list-api_key_scope.calls", 1, setup.calls.size())
    }

  }
}
