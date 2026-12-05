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
class IframeEntityTest {

  // main.kit.test.live.strict is true (the default is true): a live
  // request that fails, or a live test missing an input it needs,
  // fails the test.
  // An account with no record for a test to read skips it either way.
  private val LIVE_STRICT = true

  @Test
  fun instance() {
    val testsdk = BluefinPayconexSDK.testSDK()
    val ent = testsdk.iframe(null)
    assertNotNull(ent, "expected non-null iframe entity")
  }

  @Test
  fun basic() {
    val setup = iframeBasicSetup(null)
    // Per-op sdk-test-control.json skip.
    val mode = if (setup.live) "live" else "unit"
    for (op in arrayOf<String>("create", "list")) {
      val reason = RunnerSupport.skipReason("entityOp", "iframe.$op", mode)
      Assumptions.assumeTrue(
        reason == null,
        if (reason == null || "" == reason) "skipped via sdk-test-control.json" else reason,
      )
    }
    if (setup.live && "TRUE" == System.getenv("VOXGIG_GETONLY_GUARD")) {
      println("LIVE STEP {\"id\":\"iframe.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe\"}")
      println("LIVE STEP {\"id\":\"iframe.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/payment-iframe/{iframeId}\"}")
      println("LIVE STEP {\"id\":\"iframe.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/payment-iframe/{iframeId}\"}")
      println("LIVE STEP {\"id\":\"iframe.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}")
    if (setup.live && (setup.syntheticOnly || setup.idmap?.get("account01") == null)) {
      setup.idmap?.put("account01", "120615523104")
    }
    val client = setup.client

    // Bootstrap entity data from existing test data (no create step in flow).
    val iframeRef01DataRaw = Struct.items(Helpers.toMapAny(
        Struct.getpath(setup.data, "existing.iframe")))
    val iframeRef01Data: MutableMap<String, Any?> = if (iframeRef01DataRaw.isEmpty())
        linkedMapOf() else (Helpers.toMapAny(iframeRef01DataRaw[0][1]) ?: linkedMapOf())

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // LIST
    val iframeRef01Ent = client.iframe(null)
    val iframeRef01Match = linkedMapOf<String, Any?>()
    iframeRef01Match["account_id"] = setup.idmap!!["account01"]

    val iframeRef01ListResult = iframeRef01Ent.list(iframeRef01Match, null)
    assertTrue(iframeRef01ListResult is List<*>,
        "expected list result to be an array, got " + iframeRef01ListResult)

      return
    }

    if (setup.live) {
      for (liveKey in arrayOf<String>("account01")) {
        if (setup.syntheticOnly || setup.idmap?.get(liveKey) == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID")
        }
      }
    }
    val client = setup.client

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // CREATE
    val iframeRef01Ent = client.iframe(null)
    var iframeRef01Data: MutableMap<String, Any?> = (Helpers.toMapAny(Struct.getprop(
        Struct.getpath(setup.data, "new.iframe"), "iframe_ref01")) ?: linkedMapOf())
    iframeRef01Data["account_id"] = setup.idmap!!["account01"]

    val iframeRef01DataResult = iframeRef01Ent.create(iframeRef01Data, null)
    iframeRef01Data = Helpers.toMapAny(if (iframeRef01DataResult is SdkEntity) iframeRef01DataResult.data() else iframeRef01DataResult) ?: linkedMapOf()
    assertNotNull(iframeRef01Data, "expected create result to be a map")
    assertNotNull(iframeRef01Data["id"], "expected created entity to have an id")

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // LIST
    val iframeRef01Match = linkedMapOf<String, Any?>()
    iframeRef01Match["account_id"] = setup.idmap!!["account01"]

    val iframeRef01ListResult = iframeRef01Ent.list(iframeRef01Match, null)
    assertTrue(iframeRef01ListResult is List<*>,
        "expected list result to be an array, got " + iframeRef01ListResult)
    val iframeRef01List = iframeRef01ListResult as List<Any?>

    val foundItem = Struct.select(
        RunnerSupport.entityListToData(iframeRef01List),
        Struct.jm("id", iframeRef01Data["id"]))
    assertFalse(Struct.isempty(foundItem), "expected to find created entity in list")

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
      client.iframe(null).list(linkedMapOf<String, Any?>("account_id" to 1), null)
    }
    assertEquals("validate_failed", err.code)
  }

  @Test
  fun createRoute() {
    val client = BluefinPayconexSDK.testSDK(null, null)
    val onEntity = client.iframe(linkedMapOf<String, Any?>("account_id" to "route101"))
    assertTrue(onEntity === onEntity.create(linkedMapOf<String, Any?>(), null))
    val inData = client.iframe(null)
    assertTrue(inData === inData.create(linkedMapOf<String, Any?>("account_id" to "route101"), null))
    val byOption = BluefinPayconexSDK.testSDK(null, linkedMapOf<String, Any?>("params" to linkedMapOf<String, Any?>("account_id" to "route101"))).iframe(null)
    assertTrue(byOption === byOption.create(linkedMapOf<String, Any?>(), null))
  }

  @Test
  fun directRoute() {
    val given = linkedMapOf<String, Any?>("account_id" to "route101")
    val fetchdef = BluefinPayconexSDK.testSDK(null, linkedMapOf<String, Any?>("params" to given))
      .prepare(linkedMapOf<String, Any?>("path" to "/api/v4/accounts/{accountId}/payment-iframe", "method" to "GET"))
    val url = fetchdef["url"].toString()
    for (v in given.values) {
      assertTrue(url.contains(v.toString()), url)
    }
  }

  companion object {
    fun iframeBasicSetup(extra: MutableMap<String, Any?>?): RunnerSupport.EntityTestSetup {
      RunnerSupport.loadEnvLocal()

      val entityData: MutableMap<String, Any?>
      try {
        val entityDataSource = Files.readString(Paths.get(
            "..", ".sdk", "test", "entity", "iframe", "IframeTestData.json"))
        entityData = Helpers.toMapAny(Json.parse(entityDataSource)) ?: linkedMapOf()
      } catch (e: Exception) {
        throw AssertionError("failed to read iframe test data: " + e.message, e)
      }

      val options = linkedMapOf<String, Any?>()
      options["entity"] = entityData["existing"]

      var client = BluefinPayconexSDK.testSDK(options, extra)

      // Generate idmap via transform, matching TS pattern.
      val idnames = mutableListOf<Any?>()
      idnames.add("iframe01")
      idnames.add("iframe02")
      idnames.add("iframe03")
      idnames.add("account01")
      idnames.add("account02")
      idnames.add("account03")
      val idmap = Struct.transform(idnames, Json.parse(
          "{\"`\$PACK`\": [\"\", {" +
          "\"`\$KEY`\": \"`\$COPY`\"," +
          "\"`\$VAL`\": [\"`\$FORMAT`\", \"upper\", \"`\$COPY`\"]" +
          "}]}"))

      // Whether *_ENTID supplied the idmap, read before envOverride consumes it.
      val entidEnvRaw = RunnerSupport.getenv("BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID")
      val idmapOverridden = entidEnvRaw != null && entidEnvRaw.trim().startsWith("{")

      val envm = linkedMapOf<String, Any?>()
      envm["BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID"] = idmap
      envm["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE"
      envm["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE"
      envm["BLUEFIN_PAYCONEX_APIKEY"] = ""
      envm["BLUEFIN_PAYCONEX_SECRET"] = ""
      val env = RunnerSupport.envOverride(envm)

      var idmapResolved = Helpers.toMapAny(env["BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID"])
      if (idmapResolved == null) {
        idmapResolved = Helpers.toMapAny(idmap) ?: linkedMapOf()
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
