package voxgig.bluefinpayconexsdk.sdktest

import java.util.function.BiFunction
import java.util.function.Supplier

import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertNotNull
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Assumptions
import org.junit.jupiter.api.Test

import voxgig.bluefinpayconexsdk.core.Helpers
import voxgig.bluefinpayconexsdk.core.BluefinPayconexSDK
import voxgig.bluefinpayconexsdk.utility.Json
import voxgig.bluefinpayconexsdk.utility.struct.Struct

@Suppress("UNCHECKED_CAST", "UNUSED_VARIABLE")
class DynamicDescriptorDirectTest {

  // main.kit.test.live.strict is true (the default is true): a live
  // request that fails, or a live test missing an input it needs,
  // fails the test.
  // An account with no record for a test to read skips it either way.
  private val LIVE_STRICT = true

  private fun liveOk(result: Map<String, Any?>): Boolean {
    val status = Helpers.toInt(result["status"])
    return result["err"] == null && result["ok"] == true && status in 200..299
  }

  @Test
  fun directListDynamicDescriptor() {
    val mockres = mutableListOf<Any?>()
    mockres.add(jm("id", "direct01"))
    mockres.add(jm("id", "direct02"))
    val setup = directSetup(mockres)
    val mode = if (setup.live) "live" else "unit"
    val reason = RunnerSupport.skipReason("direct", "direct-list-dynamic_descriptor", mode)
    Assumptions.assumeTrue(
      reason == null,
      if (reason == null || "" == reason) "skipped via sdk-test-control.json" else reason,
    )
    if (setup.live && "TRUE" == System.getenv("VOXGIG_GETONLY_GUARD")
        && setup.idmap["account01"] == null) {
      println("LIVE STEP {\"id\":\"direct-list-dynamic_descriptor\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives\"}")
      Assumptions.assumeTrue(false, "Live coverage incomplete: direct-list-dynamic_descriptor excluded (GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives)")
    }
    if (setup.live) {
      for (liveKey in arrayOf<String>("account01")) {
        if (setup.idmap[liveKey] == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID")
        }
      }
    }
    if (setup.live) {
      RunnerSupport.livePace()
    }
    val client = setup.client

    val params = linkedMapOf<String, Any?>()
    val query = linkedMapOf<String, Any?>()
    if (setup.live) {
      params["account_id"] = setup.idmap["account01"]
    } else {
      params["account_id"] = "direct01"
    }

    val result = client.direct(jm(
        "path", "api/v4/accounts/{account_id}/dynamic_descriptors",
        "method", "GET",
        "params", params,
        "query", query))
    if (setup.live) {
      if (!liveOk(result)) {
        RunnerSupport.liveMiss(LIVE_STRICT, "Live list failed: " + RunnerSupport.liveDescribe(result))
      }
      if (RunnerSupport.liveList(result["data"]) == null) {
        RunnerSupport.liveMiss(LIVE_STRICT, "Live list returned no list: " + RunnerSupport.liveDescribe(result))
      }
    } else {
      assertEquals(true, result["ok"], "expected ok to be true")
      assertEquals(200, Helpers.toInt(result["status"]), "expected status 200")
    }

    if (!setup.live) {
      assertTrue(result["data"] is List<*>,
          "expected data to be an array, got " + result["data"])
      assertEquals(2, (result["data"] as List<Any?>).size, "expected 2 items")
      assertEquals(setup.body, result["text"], "expected text to be the body sent")

      assertEquals(1, setup.calls.size, "expected 1 call")
      val call = setup.calls[0]
      val initMap = Helpers.toMapAny(call["init"])
      if (initMap != null) {
        assertEquals("GET", initMap["method"], "expected method GET")
      }
      val url = if (call["url"] is String) call["url"] as String else ""
      assertTrue(url.contains("direct01"),
          "expected url to contain direct01, got " + url)
    }
  }

  @Test
  fun directLoadDynamicDescriptor() {
    val setup = directSetup(jm("id", "direct01"))
    val mode = if (setup.live) "live" else "unit"
    val reason = RunnerSupport.skipReason("direct", "direct-load-dynamic_descriptor", mode)
    Assumptions.assumeTrue(
      reason == null,
      if (reason == null || "" == reason) "skipped via sdk-test-control.json" else reason,
    )
    if (setup.live) {
      RunnerSupport.livePace()
    }
    val client = setup.client

    val params = linkedMapOf<String, Any?>()
    val query = linkedMapOf<String, Any?>()
    if (setup.live) {
      params["account_id"] = 180000027666
      params["id"] = "ddesc_1669911404412ae74cd5eef8f463495d6b"
    } else {
      params["account_id"] = "direct01"
      params["id"] = "direct02"
    }

    val result = client.direct(jm(
        "path", "api/v4/accounts/{account_id}/dynamic_descriptors/{id}",
        "method", "GET",
        "params", params,
        "query", query))
    if (setup.live) {
      if (!liveOk(result)) {
        RunnerSupport.liveMiss(LIVE_STRICT, "Live load failed: " + RunnerSupport.liveDescribe(result))
      }
      if (result["data"] == null) {
        RunnerSupport.liveMiss(LIVE_STRICT, "Live load returned no data: " + RunnerSupport.liveDescribe(result))
      }
    } else {
      assertEquals(true, result["ok"], "expected ok to be true")
      assertEquals(200, Helpers.toInt(result["status"]), "expected status 200")
      assertNotNull(result["data"], "expected data to be non-null")
    }

    if (!setup.live) {
      val dataMap = Helpers.toMapAny(result["data"])
      if (dataMap != null) {
        assertEquals("direct01", dataMap["id"], "expected data.id to be direct01")
      }
      assertEquals(setup.body, result["text"], "expected text to be the body sent")

      assertEquals(1, setup.calls.size, "expected 1 call")
      val call = setup.calls[0]
      val initMap = Helpers.toMapAny(call["init"])
      if (initMap != null) {
        assertEquals("GET", initMap["method"], "expected method GET")
      }
      val url = if (call["url"] is String) call["url"] as String else ""
      assertTrue(url.contains("direct01"),
          "expected url to contain direct01, got " + url)
      assertTrue(url.contains("direct02"),
          "expected url to contain direct02, got " + url)
    }
  }

  companion object {
    fun jm(vararg kv: Any?): MutableMap<String, Any?> {
      val out = linkedMapOf<String, Any?>()
      var i = 0
      while (i < kv.size - 1) {
        out[kv[i].toString()] = kv[i + 1]
        i += 2
      }
      return out
    }

    class DirectSetup {
      lateinit var client: BluefinPayconexSDK
      var calls: MutableList<MutableMap<String, Any?>> = mutableListOf()
      var live: Boolean = false
      var idmap: MutableMap<String, Any?> = linkedMapOf()
      var body: String = ""
    }

    fun directSetup(mockres: Any?): DirectSetup {
      RunnerSupport.loadEnvLocal()

      val calls = mutableListOf<MutableMap<String, Any?>>()

      val envm = linkedMapOf<String, Any?>()
      envm["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"] = linkedMapOf<String, Any?>()
      envm["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE"
      envm["BLUEFIN_PAYCONEX_APIKEY"] = ""
      envm["BLUEFIN_PAYCONEX_SECRET"] = ""
      val env = RunnerSupport.envOverride(envm)

      val live = "TRUE" == env["BLUEFIN_PAYCONEX_TEST_LIVE"]

      val setup = DirectSetup()
      setup.calls = calls

      if (live) {
        // sdk-test-control.json's test.client.options seeds the live
        // client; the generated fields below overwrite anything they name.
        val mergedOpts = RunnerSupport.liveClientOptions()
        mergedOpts["apikey"] = env["BLUEFIN_PAYCONEX_APIKEY"]
        mergedOpts["secret"] = env["BLUEFIN_PAYCONEX_SECRET"]
        setup.client = BluefinPayconexSDK(mergedOpts)
        setup.live = true

        var idmap: MutableMap<String, Any?> = linkedMapOf()
        val entidRaw = env["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"]
        if (entidRaw is String && entidRaw.startsWith("{")) {
          val parsed = Helpers.toMapAny(Json.parseOrNull(entidRaw))
          if (parsed != null) {
            idmap = parsed
          }
        } else if (entidRaw is MutableMap<*, *>) {
          idmap = entidRaw as MutableMap<String, Any?>
        }
        // A path parameter's example stands in for an id *_ENTID does not give.
        idmap = LinkedHashMap(idmap)
        if (idmap["account01"] == null) idmap["account01"] = 180000027666
        if (idmap["dynamic_descriptor01"] == null) idmap["dynamic_descriptor01"] = "ddesc_1669911404412ae74cd5eef8f463495d6b"
        setup.idmap = idmap
        return setup
      }

      val mockdata: Any? = mockres ?: jm("id", "direct01")
      val body = Struct.jsonify(mockdata)
      val mockFetch = BiFunction<String, MutableMap<String, Any?>, MutableMap<String, Any?>> { url, init ->
        calls.add(jm("url", url, "init", init))
        jm(
            "status", 200,
            "statusText", "OK",
            "headers", linkedMapOf<String, Any?>(),
            "json", Supplier<Any?> { mockdata },
            "body", body)
      }

      setup.client = BluefinPayconexSDK(jm(
          "auth", null,
          "base", "http://localhost:8080",
          "system", jm("fetch", mockFetch)))
      setup.live = false
      setup.idmap = linkedMapOf()
      setup.body = body
      return setup
    }
  }
}
