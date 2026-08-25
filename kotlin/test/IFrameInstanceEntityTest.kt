package voxgig.bluefinpayconexsdk.sdktest

import java.nio.file.Files
import java.nio.file.Paths

import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertFalse
import org.junit.jupiter.api.Assertions.assertNotNull
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Assumptions
import org.junit.jupiter.api.Test

import voxgig.bluefinpayconexsdk.core.Helpers
import voxgig.bluefinpayconexsdk.core.SdkEntity
import voxgig.bluefinpayconexsdk.core.BluefinPayconexSDK
import voxgig.bluefinpayconexsdk.utility.Json
import voxgig.bluefinpayconexsdk.utility.struct.Struct

@Suppress("UNCHECKED_CAST", "UNUSED_VARIABLE", "UNUSED_VALUE")
class IFrameInstanceEntityTest {

  @Test
  fun instance() {
    val testsdk = BluefinPayconexSDK.testSDK()
    val ent = testsdk.iFrameInstance(null)
    assertNotNull(ent, "expected non-null i_frame_instance entity")
  }

  @Test
  fun basic() {
    val setup = iFrameInstanceBasicSetup(null)
    // Per-op sdk-test-control.json skip.
    val mode = if (setup.live) "live" else "unit"
    for (op in arrayOf<String>("load")) {
      val reason = RunnerSupport.skipReason("entityOp", "i_frame_instance.$op", mode)
      Assumptions.assumeTrue(
        reason == null,
        if (reason == null || "" == reason) "skipped via sdk-test-control.json" else reason,
      )
    }
    Assumptions.assumeFalse(
      setup.syntheticOnly,
      "live entity test uses synthetic IDs from fixture — set BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID JSON to run live",
    )
    val client = setup.client

    // Bootstrap entity data from existing test data (no create step in flow).
    val iFrameInstanceRef01DataRaw = Struct.items(Helpers.toMapAny(
        Struct.getpath(setup.data, "existing.i_frame_instance")))
    val iFrameInstanceRef01Data: MutableMap<String, Any?> = if (iFrameInstanceRef01DataRaw.isEmpty())
        linkedMapOf() else (Helpers.toMapAny(iFrameInstanceRef01DataRaw[0][1]) ?: linkedMapOf())

    // LOAD
    val iFrameInstanceRef01Ent = client.iFrameInstance(null)
    val iFrameInstanceRef01MatchDt0 = linkedMapOf<String, Any?>()
    iFrameInstanceRef01MatchDt0["id"] = iFrameInstanceRef01Data["id"]
    val iFrameInstanceRef01DataDt0Loaded = iFrameInstanceRef01Ent.load(iFrameInstanceRef01MatchDt0, null)
    val iFrameInstanceRef01DataDt0LoadResult = Helpers.toMapAny(if (iFrameInstanceRef01DataDt0Loaded is SdkEntity) iFrameInstanceRef01DataDt0Loaded.data() else iFrameInstanceRef01DataDt0Loaded) ?: linkedMapOf()
    assertNotNull(iFrameInstanceRef01DataDt0LoadResult, "expected load result to be a map")
    assertEquals(iFrameInstanceRef01Data["id"], iFrameInstanceRef01DataDt0LoadResult["id"],
        "expected load result id to match")

  }

  companion object {
    fun iFrameInstanceBasicSetup(extra: MutableMap<String, Any?>?): RunnerSupport.EntityTestSetup {
      RunnerSupport.loadEnvLocal()

      val entityData: MutableMap<String, Any?>
      try {
        val entityDataSource = Files.readString(Paths.get(
            "..", ".sdk", "test", "entity", "i_frame_instance", "IFrameInstanceTestData.json"))
        entityData = Helpers.toMapAny(Json.parse(entityDataSource)) ?: linkedMapOf()
      } catch (e: Exception) {
        throw AssertionError("failed to read i_frame_instance test data: " + e.message, e)
      }

      val options = linkedMapOf<String, Any?>()
      options["entity"] = entityData["existing"]

      var client = BluefinPayconexSDK.testSDK(options, extra)

      // Generate idmap via transform, matching TS pattern.
      val idnames = mutableListOf<Any?>()
      idnames.add("i_frame_instance01")
      idnames.add("i_frame_instance02")
      idnames.add("i_frame_instance03")
      idnames.add("account01")
      idnames.add("account02")
      idnames.add("account03")
      idnames.add("payment_iframe01")
      idnames.add("payment_iframe02")
      idnames.add("payment_iframe03")
      val idmap = Struct.transform(idnames, Json.parse(
          "{\"`\$PACK`\": [\"\", {" +
          "\"`\$KEY`\": \"`\$COPY`\"," +
          "\"`\$VAL`\": [\"`\$FORMAT`\", \"upper\", \"`\$COPY`\"]" +
          "}]}"))

      // Detect ENTID env override before envOverride consumes it.
      val entidEnvRaw = RunnerSupport.getenv("BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID")
      val idmapOverridden = entidEnvRaw != null && entidEnvRaw.trim().startsWith("{")

      val envm = linkedMapOf<String, Any?>()
      envm["BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID"] = idmap
      envm["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE"
      envm["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE"
      envm["BLUEFIN_PAYCONEX_APIKEY"] = "NONE"
      val env = RunnerSupport.envOverride(envm)

      var idmapResolved = Helpers.toMapAny(env["BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID"])
      if (idmapResolved == null) {
        idmapResolved = Helpers.toMapAny(idmap) ?: linkedMapOf()
      }

      val live = "TRUE" == env["BLUEFIN_PAYCONEX_TEST_LIVE"]
      if (live) {
        val liveOpts = linkedMapOf<String, Any?>()
        liveOpts["apikey"] = env["BLUEFIN_PAYCONEX_APIKEY"]
        val mergedOpts = Struct.merge(Struct.jt(liveOpts, extra))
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
