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
class AccountUpdaterSubscriptionWithResultEntityTest {

  // main.kit.test.live.strict is true (the default is true): a live
  // request that fails, or a live test missing an input it needs,
  // fails the test.
  // An account with no record for a test to read skips it either way.
  private val LIVE_STRICT = true

  @Test
  fun instance() {
    val testsdk = BluefinPayconexSDK.testSDK()
    val ent = testsdk.accountUpdaterSubscriptionWithResult(null)
    assertNotNull(ent, "expected non-null account_updater_subscription_with_result entity")
  }

  @Test
  fun basic() {
    val setup = accountUpdaterSubscriptionWithResultBasicSetup(null)
    // Per-op sdk-test-control.json skip.
    val mode = if (setup.live) "live" else "unit"
    for (op in arrayOf<String>("create")) {
      val reason = RunnerSupport.skipReason("entityOp", "account_updater_subscription_with_result.$op", mode)
      Assumptions.assumeTrue(
        reason == null,
        if (reason == null || "" == reason) "skipped via sdk-test-control.json" else reason,
      )
    }
    if (setup.live && "TRUE" == System.getenv("VOXGIG_GETONLY_GUARD")) {
      println("LIVE STEP {\"id\":\"account_updater_subscription_with_result.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan\"}")
      Assumptions.assumeTrue(false, "Live coverage incomplete: account_updater_subscription_with_result.create.0 excluded (GET-only live run: needs POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan)")
      return
    }

    if (setup.live) {
      for (liveKey in arrayOf<String>("account01", "subscription01")) {
        if (setup.syntheticOnly || setup.idmap?.get(liveKey) == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID")
        }
      }
    }
    val client = setup.client

    if (setup.live) {
      RunnerSupport.livePace()
    }
    // CREATE
    val accountUpdaterSubscriptionWithResultRef01Ent = client.accountUpdaterSubscriptionWithResult(null)
    var accountUpdaterSubscriptionWithResultRef01Data: MutableMap<String, Any?> = (Helpers.toMapAny(Struct.getprop(
        Struct.getpath(setup.data, "new.account_updater_subscription_with_result"), "account_updater_subscription_with_result_ref01")) ?: linkedMapOf())
    accountUpdaterSubscriptionWithResultRef01Data["account_id"] = setup.idmap!!["account01"]
    accountUpdaterSubscriptionWithResultRef01Data["subscription_id"] = setup.idmap!!["subscription01"]

    val accountUpdaterSubscriptionWithResultRef01DataResult = accountUpdaterSubscriptionWithResultRef01Ent.create(accountUpdaterSubscriptionWithResultRef01Data, null)
    accountUpdaterSubscriptionWithResultRef01Data = Helpers.toMapAny(if (accountUpdaterSubscriptionWithResultRef01DataResult is SdkEntity) accountUpdaterSubscriptionWithResultRef01DataResult.data() else accountUpdaterSubscriptionWithResultRef01DataResult) ?: linkedMapOf()
    assertNotNull(accountUpdaterSubscriptionWithResultRef01Data, "expected create result to be a map")
    assertNotNull(accountUpdaterSubscriptionWithResultRef01Data["id"], "expected created entity to have an id")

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
      client.accountUpdaterSubscriptionWithResult(null).create(linkedMapOf<String, Any?>("account_id" to 1, "subscription_id" to "x"), null)
    }
    assertEquals("validate_failed", err.code)
  }

  @Test
  fun createRoute() {
    val client = BluefinPayconexSDK.testSDK(null, null)
    val onEntity = client.accountUpdaterSubscriptionWithResult(linkedMapOf<String, Any?>("account_id" to "route101", "subscription_id" to "route102"))
    assertTrue(onEntity === onEntity.create(linkedMapOf<String, Any?>(), null))
    val inData = client.accountUpdaterSubscriptionWithResult(null)
    assertTrue(inData === inData.create(linkedMapOf<String, Any?>("account_id" to "route101", "subscription_id" to "route102"), null))
    val byOption = BluefinPayconexSDK.testSDK(null, linkedMapOf<String, Any?>("params" to linkedMapOf<String, Any?>("account_id" to "route101", "subscription_id" to "route102"))).accountUpdaterSubscriptionWithResult(null)
    assertTrue(byOption === byOption.create(linkedMapOf<String, Any?>(), null))
  }

  @Test
  fun directRoute() {
    val given = linkedMapOf<String, Any?>("account_id" to "route101", "subscription_id" to "route102")
    val fetchdef = BluefinPayconexSDK.testSDK(null, linkedMapOf<String, Any?>("params" to given))
      .prepare(linkedMapOf<String, Any?>("path" to "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan", "method" to "GET"))
    val url = fetchdef["url"].toString()
    for (v in given.values) {
      assertTrue(url.contains(v.toString()), url)
    }
  }

  companion object {
    fun accountUpdaterSubscriptionWithResultBasicSetup(extra: MutableMap<String, Any?>?): RunnerSupport.EntityTestSetup {
      RunnerSupport.loadEnvLocal()

      val entityData: MutableMap<String, Any?>
      try {
        val entityDataSource = Files.readString(Paths.get(
            "..", ".sdk", "test", "entity", "account_updater_subscription_with_result", "AccountUpdaterSubscriptionWithResultTestData.json"))
        entityData = Helpers.toMapAny(Json.parse(entityDataSource)) ?: linkedMapOf()
      } catch (e: Exception) {
        throw AssertionError("failed to read account_updater_subscription_with_result test data: " + e.message, e)
      }

      val options = linkedMapOf<String, Any?>()
      options["entity"] = entityData["existing"]

      var client = BluefinPayconexSDK.testSDK(options, extra)

      // Generate idmap via transform, matching TS pattern.
      val idnames = mutableListOf<Any?>()
      idnames.add("account_updater_subscription_with_result01")
      idnames.add("account_updater_subscription_with_result02")
      idnames.add("account_updater_subscription_with_result03")
      idnames.add("account01")
      idnames.add("account02")
      idnames.add("account03")
      idnames.add("subscription01")
      idnames.add("subscription02")
      idnames.add("subscription03")
      val idmap = Struct.transform(idnames, Json.parse(
          "{\"`\$PACK`\": [\"\", {" +
          "\"`\$KEY`\": \"`\$COPY`\"," +
          "\"`\$VAL`\": [\"`\$FORMAT`\", \"upper\", \"`\$COPY`\"]" +
          "}]}"))

      // Whether *_ENTID supplied the idmap, read before envOverride consumes it.
      val entidEnvRaw = RunnerSupport.getenv("BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID")
      val idmapOverridden = entidEnvRaw != null && entidEnvRaw.trim().startsWith("{")

      val envm = linkedMapOf<String, Any?>()
      envm["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID"] = idmap
      envm["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE"
      envm["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE"
      envm["BLUEFIN_PAYCONEX_APIKEY"] = ""
      envm["BLUEFIN_PAYCONEX_SECRET"] = ""
      val env = RunnerSupport.envOverride(envm)

      var idmapResolved = Helpers.toMapAny(env["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID"])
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
