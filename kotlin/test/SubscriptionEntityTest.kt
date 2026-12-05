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
class SubscriptionEntityTest {

  // main.kit.test.live.strict is true (the default is true): a live
  // request that fails, or a live test missing an input it needs,
  // fails the test.
  // An account with no record for a test to read skips it either way.
  private val LIVE_STRICT = true

  @Test
  fun instance() {
    val testsdk = BluefinPayconexSDK.testSDK()
    val ent = testsdk.subscription(null)
    assertNotNull(ent, "expected non-null subscription entity")
  }

  @Test
  fun basic() {
    val setup = subscriptionBasicSetup(null)
    // Per-op sdk-test-control.json skip.
    val mode = if (setup.live) "live" else "unit"
    for (op in arrayOf<String>("update", "load")) {
      val reason = RunnerSupport.skipReason("entityOp", "subscription.$op", mode)
      Assumptions.assumeTrue(
        reason == null,
        if (reason == null || "" == reason) "skipped via sdk-test-control.json" else reason,
      )
    }
    if (setup.live && "TRUE" == System.getenv("VOXGIG_GETONLY_GUARD")) {
      println("LIVE STEP {\"id\":\"subscription.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}\"}")
    if (setup.live && (setup.syntheticOnly || setup.idmap?.get("account01") == null)) {
      setup.idmap?.put("account01", 120615523104L)
    }
    if (setup.live && (setup.syntheticOnly || setup.idmap?.get("subscription01") == null)) {
      setup.idmap?.put("subscription01", "css_42ffe2fd59e74d719970f1c966430323")
    }
    val client = setup.client
    if (setup.live) {
      RunnerSupport.liveExisting(setup.data!!, LIVE_STRICT, "subscription",
        "id", setup.idmap?.get("subscription01")) {
        listOf(linkedMapOf<String, Any?>("id" to setup.idmap?.get("subscription01")))
      }
    }

    // Bootstrap entity data from existing test data (no create step in flow).
    val subscriptionRef01DataRaw = Struct.items(Helpers.toMapAny(
        Struct.getpath(setup.data, "existing.subscription")))
    val subscriptionRef01Data: MutableMap<String, Any?> = if (subscriptionRef01DataRaw.isEmpty())
        linkedMapOf() else (Helpers.toMapAny(subscriptionRef01DataRaw[0][1]) ?: linkedMapOf())

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // LOAD
    val subscriptionRef01Ent = client.subscription(null)
    val subscriptionRef01MatchDt0 = linkedMapOf<String, Any?>()
    subscriptionRef01MatchDt0["id"] = subscriptionRef01Data["id"]
    subscriptionRef01MatchDt0["account_id"] = setup.idmap?.get("account_id") ?: setup.idmap?.get("account01")
    val subscriptionRef01DataDt0Loaded = subscriptionRef01Ent.load(subscriptionRef01MatchDt0, null)
    val subscriptionRef01DataDt0LoadResult = Helpers.toMapAny(if (subscriptionRef01DataDt0Loaded is SdkEntity) subscriptionRef01DataDt0Loaded.data() else subscriptionRef01DataDt0Loaded) ?: linkedMapOf()
    assertNotNull(subscriptionRef01DataDt0LoadResult, "expected load result to be a map")
    assertTrue(RunnerSupport.liveSameId(subscriptionRef01DataDt0LoadResult["id"], subscriptionRef01Data["id"]), "expected load result id to match")

      return
    }

    if (setup.live) {
      for (liveKey in arrayOf<String>("account01")) {
        if (setup.syntheticOnly || setup.idmap?.get(liveKey) == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID")
        }
      }
    }
    if (setup.live) {
      RunnerSupport.liveMiss(LIVE_STRICT, "Live entity test blocked: " + "the flow updates a subscription record it did not create")
    }
    val client = setup.client

    // Bootstrap entity data from existing test data (no create step in flow).
    val subscriptionRef01DataRaw = Struct.items(Helpers.toMapAny(
        Struct.getpath(setup.data, "existing.subscription")))
    val subscriptionRef01Data: MutableMap<String, Any?> = if (subscriptionRef01DataRaw.isEmpty())
        linkedMapOf() else (Helpers.toMapAny(subscriptionRef01DataRaw[0][1]) ?: linkedMapOf())

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // UPDATE
    val subscriptionRef01Ent = client.subscription(null)
    val subscriptionRef01DataUp0Up = linkedMapOf<String, Any?>()
    subscriptionRef01DataUp0Up["id"] = subscriptionRef01Data["id"]
    subscriptionRef01DataUp0Up["account_id"] = setup.idmap!!["account_id"]

    val subscriptionRef01MarkdefUp0Name = "createdAt"
    val subscriptionRef01MarkdefUp0Value = "Mark01-subscription_ref01_" + setup.now
    subscriptionRef01DataUp0Up[subscriptionRef01MarkdefUp0Name] = subscriptionRef01MarkdefUp0Value

    val subscriptionRef01ResdataUp0Result = subscriptionRef01Ent.update(subscriptionRef01DataUp0Up, null)
    val subscriptionRef01ResdataUp0 = Helpers.toMapAny(if (subscriptionRef01ResdataUp0Result is SdkEntity) subscriptionRef01ResdataUp0Result.data() else subscriptionRef01ResdataUp0Result) ?: linkedMapOf()
    assertNotNull(subscriptionRef01ResdataUp0, "expected update result to be a map")
    assertTrue(RunnerSupport.liveSameId(subscriptionRef01ResdataUp0["id"], subscriptionRef01DataUp0Up["id"]), "expected update result id to match")
    assertEquals(subscriptionRef01MarkdefUp0Value, subscriptionRef01ResdataUp0[subscriptionRef01MarkdefUp0Name],
        "expected " + subscriptionRef01MarkdefUp0Name + " to be updated")

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // LOAD
    val subscriptionRef01MatchDt0 = linkedMapOf<String, Any?>()
    subscriptionRef01MatchDt0["id"] = subscriptionRef01Data["id"]
    subscriptionRef01MatchDt0["account_id"] = setup.idmap?.get("account_id") ?: setup.idmap?.get("account01")
    val subscriptionRef01DataDt0Loaded = subscriptionRef01Ent.load(subscriptionRef01MatchDt0, null)
    val subscriptionRef01DataDt0LoadResult = Helpers.toMapAny(if (subscriptionRef01DataDt0Loaded is SdkEntity) subscriptionRef01DataDt0Loaded.data() else subscriptionRef01DataDt0Loaded) ?: linkedMapOf()
    assertNotNull(subscriptionRef01DataDt0LoadResult, "expected load result to be a map")
    assertTrue(RunnerSupport.liveSameId(subscriptionRef01DataDt0LoadResult["id"], subscriptionRef01Data["id"]), "expected load result id to match")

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
      client.subscription(null).load(linkedMapOf<String, Any?>("account_id" to 1, "id" to "x"), null)
    }
    assertEquals("validate_failed", err.code)
  }

  companion object {
    fun subscriptionBasicSetup(extra: MutableMap<String, Any?>?): RunnerSupport.EntityTestSetup {
      RunnerSupport.loadEnvLocal()

      val entityData: MutableMap<String, Any?>
      try {
        val entityDataSource = Files.readString(Paths.get(
            "..", ".sdk", "test", "entity", "subscription", "SubscriptionTestData.json"))
        entityData = Helpers.toMapAny(Json.parse(entityDataSource)) ?: linkedMapOf()
      } catch (e: Exception) {
        throw AssertionError("failed to read subscription test data: " + e.message, e)
      }

      val options = linkedMapOf<String, Any?>()
      options["entity"] = entityData["existing"]

      var client = BluefinPayconexSDK.testSDK(options, extra)

      // Generate idmap via transform, matching TS pattern.
      val idnames = mutableListOf<Any?>()
      idnames.add("subscription01")
      idnames.add("subscription02")
      idnames.add("subscription03")
      idnames.add("account01")
      idnames.add("account02")
      idnames.add("account03")
      val idmap = Struct.transform(idnames, Json.parse(
          "{\"`\$PACK`\": [\"\", {" +
          "\"`\$KEY`\": \"`\$COPY`\"," +
          "\"`\$VAL`\": [\"`\$FORMAT`\", \"upper\", \"`\$COPY`\"]" +
          "}]}"))

      // Whether *_ENTID supplied the idmap, read before envOverride consumes it.
      val entidEnvRaw = RunnerSupport.getenv("BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID")
      val idmapOverridden = entidEnvRaw != null && entidEnvRaw.trim().startsWith("{")

      val envm = linkedMapOf<String, Any?>()
      envm["BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"] = idmap
      envm["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE"
      envm["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE"
      envm["BLUEFIN_PAYCONEX_APIKEY"] = ""
      envm["BLUEFIN_PAYCONEX_SECRET"] = ""
      val env = RunnerSupport.envOverride(envm)

      var idmapResolved = Helpers.toMapAny(env["BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"])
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
