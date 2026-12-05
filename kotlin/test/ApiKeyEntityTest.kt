package voxgig.bluefinpayconexsdk.sdktest

import java.nio.file.Files
import java.nio.file.Paths

import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertFalse
import org.junit.jupiter.api.Assertions.assertNotNull
import org.junit.jupiter.api.Assertions.assertThrows
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Assumptions
import org.junit.jupiter.api.Test

import voxgig.bluefinpayconexsdk.core.Config
import voxgig.bluefinpayconexsdk.core.Context
import voxgig.bluefinpayconexsdk.core.Helpers
import voxgig.bluefinpayconexsdk.core.SdkEntity
import voxgig.bluefinpayconexsdk.core.SdkError
import voxgig.bluefinpayconexsdk.core.BluefinPayconexSDK
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.Json
import voxgig.bluefinpayconexsdk.utility.struct.Struct

@Suppress("UNCHECKED_CAST", "UNUSED_VARIABLE", "UNUSED_VALUE")
class ApiKeyEntityTest {

  // main.kit.test.live.strict is true (the default is true): a live
  // request that fails, or a live test missing an input it needs,
  // fails the test.
  // An account with no record for a test to read skips it either way.
  private val LIVE_STRICT = true

  @Test
  fun instance() {
    val testsdk = BluefinPayconexSDK.testSDK()
    val ent = testsdk.apiKey(null)
    assertNotNull(ent, "expected non-null api_key entity")
  }

  @Test
  fun basic() {
    val setup = apiKeyBasicSetup(null)
    // Per-op sdk-test-control.json skip.
    val mode = if (setup.live) "live" else "unit"
    for (op in arrayOf<String>("create", "list", "update", "load", "remove")) {
      val reason = RunnerSupport.skipReason("entityOp", "api_key.$op", mode)
      Assumptions.assumeTrue(
        reason == null,
        if (reason == null || "" == reason) "skipped via sdk-test-control.json" else reason,
      )
    }
    if (setup.live && "TRUE" == System.getenv("VOXGIG_GETONLY_GUARD")) {
      println("LIVE STEP {\"id\":\"api_key.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/api-keys\"}")
      println("LIVE STEP {\"id\":\"api_key.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/api-keys/{resourceId}\"}")
      println("LIVE STEP {\"id\":\"api_key.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/api-keys/{resourceId}\"}")
      println("LIVE STEP {\"id\":\"api_key.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}")
    if (setup.live && (setup.syntheticOnly || setup.idmap?.get("account01") == null)) {
      setup.idmap?.put("account01", 180000027666L)
    }
    val client = setup.client
    if (setup.live) {
      val liveId: Any? = (if (setup.syntheticOnly) null else setup.idmap?.get("api_key01")) ?: "api_d193148ac2624de7b43a191682a8822f"
      RunnerSupport.livePace()
      RunnerSupport.liveExisting(setup.data!!, LIVE_STRICT, "api_key",
        "id", liveId) {
        client.apiKey(null).list(linkedMapOf<String, Any?>("account_id" to setup.idmap?.get("account01")), null)
      }
    }

    // Bootstrap entity data from existing test data (no create step in flow).
    val apiKeyRef01DataRaw = Struct.items(Helpers.toMapAny(
        Struct.getpath(setup.data, "existing.api_key")))
    val apiKeyRef01Data: MutableMap<String, Any?> = if (apiKeyRef01DataRaw.isEmpty())
        linkedMapOf() else (Helpers.toMapAny(apiKeyRef01DataRaw[0][1]) ?: linkedMapOf())

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // LIST
    val apiKeyRef01Ent = client.apiKey(null)
    val apiKeyRef01Match = linkedMapOf<String, Any?>()
    apiKeyRef01Match["account_id"] = setup.idmap!!["account01"]

    val apiKeyRef01ListResult = apiKeyRef01Ent.list(apiKeyRef01Match, null)
    assertTrue(apiKeyRef01ListResult is List<*>,
        "expected list result to be an array, got " + apiKeyRef01ListResult)

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // LOAD
    val apiKeyRef01MatchDt0 = linkedMapOf<String, Any?>()
    apiKeyRef01MatchDt0["id"] = apiKeyRef01Data["id"]
    apiKeyRef01MatchDt0["account_id"] = setup.idmap?.get("account_id") ?: setup.idmap?.get("account01")
    val apiKeyRef01DataDt0Loaded = apiKeyRef01Ent.load(apiKeyRef01MatchDt0, null)
    val apiKeyRef01DataDt0LoadResult = Helpers.toMapAny(if (apiKeyRef01DataDt0Loaded is SdkEntity) apiKeyRef01DataDt0Loaded.data() else apiKeyRef01DataDt0Loaded) ?: linkedMapOf()
    assertNotNull(apiKeyRef01DataDt0LoadResult, "expected load result to be a map")
    assertTrue(RunnerSupport.liveSameId(apiKeyRef01DataDt0LoadResult["id"], apiKeyRef01Data["id"]), "expected load result id to match")

      return
    }

    if (setup.live) {
      for (liveKey in arrayOf<String>("account01")) {
        if (setup.syntheticOnly || setup.idmap?.get(liveKey) == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID")
        }
      }
    }
    val client = setup.client

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // CREATE
    val apiKeyRef01Ent = client.apiKey(null)
    var apiKeyRef01Data: MutableMap<String, Any?> = (Helpers.toMapAny(Struct.getprop(
        Struct.getpath(setup.data, "new.api_key"), "api_key_ref01")) ?: linkedMapOf())
    apiKeyRef01Data["account_id"] = setup.idmap!!["account01"]

    val apiKeyRef01DataResult = apiKeyRef01Ent.create(apiKeyRef01Data, null)
    apiKeyRef01Data = Helpers.toMapAny(if (apiKeyRef01DataResult is SdkEntity) apiKeyRef01DataResult.data() else apiKeyRef01DataResult) ?: linkedMapOf()
    assertNotNull(apiKeyRef01Data, "expected create result to be a map")
    assertNotNull(apiKeyRef01Data["id"], "expected created entity to have an id")

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // LIST
    val apiKeyRef01Match = linkedMapOf<String, Any?>()
    apiKeyRef01Match["account_id"] = setup.idmap!!["account01"]

    val apiKeyRef01ListResult = apiKeyRef01Ent.list(apiKeyRef01Match, null)
    assertTrue(apiKeyRef01ListResult is List<*>,
        "expected list result to be an array, got " + apiKeyRef01ListResult)
    val apiKeyRef01List = apiKeyRef01ListResult as List<Any?>

    val foundItem = Struct.select(
        RunnerSupport.entityListToData(apiKeyRef01List),
        Struct.jm("id", apiKeyRef01Data["id"]))
    assertFalse(Struct.isempty(foundItem), "expected to find created entity in list")

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // UPDATE
    val apiKeyRef01DataUp0Up = linkedMapOf<String, Any?>()
    apiKeyRef01DataUp0Up["id"] = apiKeyRef01Data["id"]
    apiKeyRef01DataUp0Up["account_id"] = setup.idmap!!["account_id"]

    val apiKeyRef01MarkdefUp0Name = "expiresAt"
    val apiKeyRef01MarkdefUp0Value = "Mark01-api_key_ref01_" + setup.now
    apiKeyRef01DataUp0Up[apiKeyRef01MarkdefUp0Name] = apiKeyRef01MarkdefUp0Value

    val apiKeyRef01ResdataUp0Result = apiKeyRef01Ent.update(apiKeyRef01DataUp0Up, null)
    val apiKeyRef01ResdataUp0 = Helpers.toMapAny(if (apiKeyRef01ResdataUp0Result is SdkEntity) apiKeyRef01ResdataUp0Result.data() else apiKeyRef01ResdataUp0Result) ?: linkedMapOf()
    assertNotNull(apiKeyRef01ResdataUp0, "expected update result to be a map")
    assertTrue(RunnerSupport.liveSameId(apiKeyRef01ResdataUp0["id"], apiKeyRef01DataUp0Up["id"]), "expected update result id to match")
    assertEquals(apiKeyRef01MarkdefUp0Value, apiKeyRef01ResdataUp0[apiKeyRef01MarkdefUp0Name],
        "expected " + apiKeyRef01MarkdefUp0Name + " to be updated")

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // LOAD
    val apiKeyRef01MatchDt0 = linkedMapOf<String, Any?>()
    apiKeyRef01MatchDt0["id"] = apiKeyRef01Data["id"]
    apiKeyRef01MatchDt0["account_id"] = setup.idmap?.get("account_id") ?: setup.idmap?.get("account01")
    val apiKeyRef01DataDt0Loaded = apiKeyRef01Ent.load(apiKeyRef01MatchDt0, null)
    val apiKeyRef01DataDt0LoadResult = Helpers.toMapAny(if (apiKeyRef01DataDt0Loaded is SdkEntity) apiKeyRef01DataDt0Loaded.data() else apiKeyRef01DataDt0Loaded) ?: linkedMapOf()
    assertNotNull(apiKeyRef01DataDt0LoadResult, "expected load result to be a map")
    assertTrue(RunnerSupport.liveSameId(apiKeyRef01DataDt0LoadResult["id"], apiKeyRef01Data["id"]), "expected load result id to match")

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // REMOVE
    val apiKeyRef01MatchRm0 = linkedMapOf<String, Any?>()
    apiKeyRef01MatchRm0["id"] = apiKeyRef01Data["id"]
    apiKeyRef01MatchRm0["account_id"] = setup.idmap?.get("account_id") ?: setup.idmap?.get("account01")
    apiKeyRef01Ent.remove(apiKeyRef01MatchRm0, null)

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // LIST
    val apiKeyRef01MatchRt0 = linkedMapOf<String, Any?>()
    apiKeyRef01MatchRt0["account_id"] = setup.idmap!!["account01"]

    val apiKeyRef01ListRt0Result = apiKeyRef01Ent.list(apiKeyRef01MatchRt0, null)
    assertTrue(apiKeyRef01ListRt0Result is List<*>,
        "expected list result to be an array, got " + apiKeyRef01ListRt0Result)
    val apiKeyRef01ListRt0 = apiKeyRef01ListRt0Result as List<Any?>

    val notFoundItem = Struct.select(
        RunnerSupport.entityListToData(apiKeyRef01ListRt0),
        Struct.jm("id", apiKeyRef01Data["id"]))
    assertTrue(Struct.isempty(notFoundItem), "expected removed entity to not be in list")

  }

  private fun hasFeature(name: String): Boolean {
    val fm = Helpers.toMapAny(Config.sharedConfig()["feature"])
    return fm != null && fm[name] != null
  }

  @Test
  fun validate() {
    Assumptions.assumeTrue(hasFeature("validate"), "feature not present in this SDK: validate")
    val client = BluefinPayconexSDK.testSDK(null, linkedMapOf<String, Any?>(
      "feature" to linkedMapOf<String, Any?>(
        "validate" to linkedMapOf<String, Any?>("active" to true))))
    val err = assertThrows(SdkError::class.java) {
      client.apiKey(null).list(linkedMapOf<String, Any?>("account_id" to 1), null)
    }
    assertEquals("validate_failed", err.code)
  }

  @Test
  fun createRoute() {
    val client = BluefinPayconexSDK.testSDK(null, null)
    val onEntity = client.apiKey(linkedMapOf<String, Any?>("account_id" to "route101"))
    assertTrue(onEntity === onEntity.create(linkedMapOf<String, Any?>(), null))
    val inData = client.apiKey(null)
    assertTrue(inData === inData.create(linkedMapOf<String, Any?>("account_id" to "route101"), null))
    val byOption = BluefinPayconexSDK.testSDK(null, linkedMapOf<String, Any?>("params" to linkedMapOf<String, Any?>("account_id" to "route101"))).apiKey(null)
    assertTrue(byOption === byOption.create(linkedMapOf<String, Any?>(), null))
  }

  @Test
  fun directRoute() {
    val given = linkedMapOf<String, Any?>("account_id" to "route101")
    val fetchdef = BluefinPayconexSDK.testSDK(null, linkedMapOf<String, Any?>("params" to given))
      .prepare(linkedMapOf<String, Any?>("path" to "/api/v4/accounts/{accountId}/api-keys", "method" to "GET"))
    val url = fetchdef["url"].toString()
    for (v in given.values) {
      assertTrue(url.contains(v.toString()), url)
    }
  }

  companion object {
    fun apiKeyBasicSetup(extra: MutableMap<String, Any?>?): RunnerSupport.EntityTestSetup {
      RunnerSupport.loadEnvLocal()

      val entityData: MutableMap<String, Any?>
      try {
        val entityDataSource = Files.readString(Paths.get(
            "..", ".sdk", "test", "entity", "api_key", "ApiKeyTestData.json"))
        entityData = Helpers.toMapAny(Json.parse(entityDataSource)) ?: linkedMapOf()
      } catch (e: Exception) {
        throw AssertionError("failed to read api_key test data: " + e.message, e)
      }

      val options = linkedMapOf<String, Any?>()
      options["entity"] = entityData["existing"]

      var client = BluefinPayconexSDK.testSDK(options, extra)

      // Generate idmap via transform, matching TS pattern.
      val idnames = mutableListOf<Any?>()
      idnames.add("api_key01")
      idnames.add("api_key02")
      idnames.add("api_key03")
      idnames.add("account01")
      idnames.add("account02")
      idnames.add("account03")
      val idmap = Struct.transform(idnames, Json.parse(
          "{\"`\$PACK`\": [\"\", {" +
          "\"`\$KEY`\": \"`\$COPY`\"," +
          "\"`\$VAL`\": [\"`\$FORMAT`\", \"upper\", \"`\$COPY`\"]" +
          "}]}"))

      // Whether *_ENTID supplied the idmap, read before envOverride consumes it.
      val entidEnvRaw = RunnerSupport.getenv("BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID")
      val idmapOverridden = entidEnvRaw != null && entidEnvRaw.trim().startsWith("{")

      val envm = linkedMapOf<String, Any?>()
      envm["BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID"] = idmap
      envm["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE"
      envm["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE"
      envm["BLUEFIN_PAYCONEX_APIKEY"] = ""
      envm["BLUEFIN_PAYCONEX_SECRET"] = ""
      val env = RunnerSupport.envOverride(envm)

      var idmapResolved = Helpers.toMapAny(env["BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID"])
      if (idmapResolved == null) {
        idmapResolved = Helpers.toMapAny(idmap) ?: linkedMapOf()
      }
      // Add account_id alias for update test.
      if (idmapResolved["account_id"] == null) {
        idmapResolved["account_id"] = idmapResolved["account01"]
      }

      val live = "TRUE" == env["BLUEFIN_PAYCONEX_TEST_LIVE"]
      if (live) {
        // sdk-test-control.json's test.client.options seeds the live
        // client; the generated fields below overwrite anything they name.
        val liveOpts = RunnerSupport.liveClientOptions()
        liveOpts["apikey"] = env["BLUEFIN_PAYCONEX_APIKEY"]
        liveOpts["secret"] = env["BLUEFIN_PAYCONEX_SECRET"]
        // An empty map, not null: merge answers null when its last entry is null.
        val mergedOpts = Struct.merge(Struct.jt(liveOpts, extra ?: linkedMapOf<String, Any?>()))
        client = BluefinPayconexSDK(Helpers.toMapAny(mergedOpts))
      }

      val setup = RunnerSupport.EntityTestSetup()
      setup.client = client
      setup.data = entityData
      setup.idmap = idmapResolved
      setup.env = env
      setup.explain = "TRUE" == env["BLUEFIN_PAYCONEX_TEST_EXPLAIN"]
      setup.live = live
      setup.syntheticOnly = live && !idmapOverridden
      setup.now = System.currentTimeMillis()
      return setup
    }
  }
}
