package voxgig.bluefinpayconexsdk.sdktest;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.junit.jupiter.api.Assumptions;
import org.junit.jupiter.api.Test;

import voxgig.bluefinpayconexsdk.core.Config;
import voxgig.bluefinpayconexsdk.core.Context;
import voxgig.bluefinpayconexsdk.core.Helpers;
import voxgig.bluefinpayconexsdk.core.SdkEntity;
import voxgig.bluefinpayconexsdk.core.SdkError;
import voxgig.bluefinpayconexsdk.core.BluefinPayconexSDK;
import voxgig.bluefinpayconexsdk.feature.BaseFeature;
import voxgig.bluefinpayconexsdk.utility.Json;
import voxgig.bluefinpayconexsdk.utility.struct.Struct;

@SuppressWarnings({"unchecked", "unused"})
public class SubscriptionEntityTest {

  // main.kit.test.live.strict is true (the default is true): a live
  // request that fails, or a live test missing an input it needs,
  // fails the test.
  // An account with no record for a test to read skips it either way.
  static final boolean LIVE_STRICT = true;

  @Test
  public void instance() {
    BluefinPayconexSDK testsdk = BluefinPayconexSDK.testSDK();
    SdkEntity ent = testsdk.subscription(null);
    assertNotNull(ent, "expected non-null subscription entity");
  }

  @Test
  public void basic() {
    RunnerSupport.EntityTestSetup setup = subscriptionBasicSetup(null);
    // Per-op sdk-test-control.json skip — basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    String mode = setup.live ? "live" : "unit";
    for (String op : new String[] { "update", "load" }) {
      String reason = RunnerSupport.skipReason("entityOp", "subscription." + op, mode);
      Assumptions.assumeTrue(reason == null,
          reason == null || "".equals(reason)
              ? "skipped via sdk-test-control.json" : reason);
    }
    if (setup.live && "TRUE".equals(System.getenv("VOXGIG_GETONLY_GUARD"))) {
      System.out.println("LIVE STEP {\"id\":\"subscription.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}\"}");
    if (setup.live && (setup.syntheticOnly || setup.idmap.get("account01") == null)) {
      setup.idmap.put("account01", 120615523104L);
    }
    if (setup.live && (setup.syntheticOnly || setup.idmap.get("subscription01") == null)) {
      setup.idmap.put("subscription01", "css_42ffe2fd59e74d719970f1c966430323");
    }
    BluefinPayconexSDK client = setup.client;
    if (setup.live) {
      RunnerSupport.liveExisting(setup.data, LIVE_STRICT, "subscription",
          "id", setup.idmap.get("subscription01"), () -> {
        Map<String, Object> record = new LinkedHashMap<>();
        record.put("id", setup.idmap.get("subscription01"));
        return List.of(record);
      });
    }

    // Bootstrap entity data from existing test data (no create step in flow).
    List<List<Object>> subscriptionRef01DataRaw = Struct.items(Helpers.toMapAny(
        Struct.getpath(setup.data, "existing.subscription")));
    Map<String, Object> subscriptionRef01Data = subscriptionRef01DataRaw.isEmpty()
        ? null : Helpers.toMapAny(subscriptionRef01DataRaw.get(0).get(1));

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // LOAD
    SdkEntity subscriptionRef01Ent = client.subscription(null);
    Map<String, Object> subscriptionRef01MatchDt0 = new LinkedHashMap<>();
    subscriptionRef01MatchDt0.put("id", subscriptionRef01Data.get("id"));
    subscriptionRef01MatchDt0.put("account_id", null != setup.idmap.get("account_id") ? setup.idmap.get("account_id") : setup.idmap.get("account01"));
    Object subscriptionRef01DataDt0Loaded = subscriptionRef01Ent.load(subscriptionRef01MatchDt0, null);
    Map<String, Object> subscriptionRef01DataDt0LoadResult = Helpers.toMapAny(subscriptionRef01DataDt0Loaded instanceof SdkEntity ? ((SdkEntity) subscriptionRef01DataDt0Loaded).data() : subscriptionRef01DataDt0Loaded);
    assertNotNull(subscriptionRef01DataDt0LoadResult, "expected load result to be a map");
    assertTrue(RunnerSupport.liveSameId(subscriptionRef01DataDt0LoadResult.get("id"), subscriptionRef01Data.get("id")), "expected load result id to match");

      return;
    }

    if (setup.live) {
      for (String liveKey : new String[] { "account01" }) {
        if (setup.syntheticOnly || setup.idmap.get(liveKey) == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID");
        }
      }
    }
    if (setup.live) {
      RunnerSupport.liveMiss(LIVE_STRICT, "Live entity test blocked: " + "the flow updates a subscription record it did not create");
    }
    BluefinPayconexSDK client = setup.client;

    // Bootstrap entity data from existing test data (no create step in flow).
    List<List<Object>> subscriptionRef01DataRaw = Struct.items(Helpers.toMapAny(
        Struct.getpath(setup.data, "existing.subscription")));
    Map<String, Object> subscriptionRef01Data = subscriptionRef01DataRaw.isEmpty()
        ? null : Helpers.toMapAny(subscriptionRef01DataRaw.get(0).get(1));

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // UPDATE
    SdkEntity subscriptionRef01Ent = client.subscription(null);
    Map<String, Object> subscriptionRef01DataUp0Up = new LinkedHashMap<>();
    subscriptionRef01DataUp0Up.put("id", subscriptionRef01Data.get("id"));
    subscriptionRef01DataUp0Up.put("account_id", setup.idmap.get("account_id"));

    String subscriptionRef01MarkdefUp0Name = "createdAt";
    String subscriptionRef01MarkdefUp0Value = "Mark01-subscription_ref01_" + setup.now;
    subscriptionRef01DataUp0Up.put(subscriptionRef01MarkdefUp0Name, subscriptionRef01MarkdefUp0Value);

    Object subscriptionRef01ResdataUp0Result = subscriptionRef01Ent.update(subscriptionRef01DataUp0Up, null);
    Map<String, Object> subscriptionRef01ResdataUp0 = Helpers.toMapAny(subscriptionRef01ResdataUp0Result instanceof SdkEntity ? ((SdkEntity) subscriptionRef01ResdataUp0Result).data() : subscriptionRef01ResdataUp0Result);
    assertNotNull(subscriptionRef01ResdataUp0, "expected update result to be a map");
    assertTrue(RunnerSupport.liveSameId(subscriptionRef01ResdataUp0.get("id"), subscriptionRef01DataUp0Up.get("id")), "expected update result id to match");
    assertEquals(subscriptionRef01MarkdefUp0Value, subscriptionRef01ResdataUp0.get(subscriptionRef01MarkdefUp0Name),
        "expected " + subscriptionRef01MarkdefUp0Name + " to be updated");

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // LOAD
    Map<String, Object> subscriptionRef01MatchDt0 = new LinkedHashMap<>();
    subscriptionRef01MatchDt0.put("id", subscriptionRef01Data.get("id"));
    subscriptionRef01MatchDt0.put("account_id", null != setup.idmap.get("account_id") ? setup.idmap.get("account_id") : setup.idmap.get("account01"));
    Object subscriptionRef01DataDt0Loaded = subscriptionRef01Ent.load(subscriptionRef01MatchDt0, null);
    Map<String, Object> subscriptionRef01DataDt0LoadResult = Helpers.toMapAny(subscriptionRef01DataDt0Loaded instanceof SdkEntity ? ((SdkEntity) subscriptionRef01DataDt0Loaded).data() : subscriptionRef01DataDt0Loaded);
    assertNotNull(subscriptionRef01DataDt0LoadResult, "expected load result to be a map");
    assertTrue(RunnerSupport.liveSameId(subscriptionRef01DataDt0LoadResult.get("id"), subscriptionRef01Data.get("id")), "expected load result id to match");

  }

  static boolean hasFeature(String name) {
    Map<String, Object> fm = Helpers.toMapAny(Config.makeConfig().get("feature"));
    return fm != null && fm.get(name) != null;
  }

  @Test
  public void validate() {
    Assumptions.assumeTrue(hasFeature("validate"), "feature not present in this SDK: validate");
    BluefinPayconexSDK client = BluefinPayconexSDK.testSDK(null,
        Struct.jm("feature", Struct.jm("validate", Struct.jm("active", true))));
    SdkError err = assertThrows(SdkError.class, () ->
        client.subscription(null).load(Struct.jm("account_id", 1, "id", "x"), null));
    assertEquals("validate_failed", err.code);
  }

  static RunnerSupport.EntityTestSetup subscriptionBasicSetup(Map<String, Object> extra) {
    RunnerSupport.loadEnvLocal();

    Map<String, Object> entityData;
    try {
      String entityDataSource = Files.readString(Path.of(
          "..", ".sdk", "test", "entity", "subscription", "SubscriptionTestData.json"));
      entityData = Helpers.toMapAny(Json.parse(entityDataSource));
    }
    catch (Exception e) {
      throw new AssertionError("failed to read subscription test data: " + e.getMessage(), e);
    }

    Map<String, Object> options = new LinkedHashMap<>();
    options.put("entity", entityData.get("existing"));

    BluefinPayconexSDK client = BluefinPayconexSDK.testSDK(options, extra);

    // Generate idmap via transform, matching TS pattern.
    List<Object> idnames = new ArrayList<>();
    idnames.add("subscription01");
    idnames.add("subscription02");
    idnames.add("subscription03");
    idnames.add("account01");
    idnames.add("account02");
    idnames.add("account03");
    Object idmap = Struct.transform(idnames, Json.parse(
        "{\"`$PACK`\": [\"\", {"
        + "\"`$KEY`\": \"`$COPY`\","
        + "\"`$VAL`\": [\"`$FORMAT`\", \"upper\", \"`$COPY`\"]"
        + "}]}"));

    // Whether *_ENTID supplied the idmap, read before envOverride consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    String entidEnvRaw = RunnerSupport.getenv("BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID");
    boolean idmapOverridden = entidEnvRaw != null
        && entidEnvRaw.trim().startsWith("{");

    Map<String, Object> envm = new LinkedHashMap<>();
    envm.put("BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID", idmap);
    envm.put("BLUEFIN_PAYCONEX_TEST_LIVE", "FALSE");
    envm.put("BLUEFIN_PAYCONEX_TEST_EXPLAIN", "FALSE");
    envm.put("BLUEFIN_PAYCONEX_APIKEY", "");
    envm.put("BLUEFIN_PAYCONEX_SECRET", "");
    Map<String, Object> env = RunnerSupport.envOverride(envm);

    Map<String, Object> idmapResolved = Helpers.toMapAny(env.get("BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"));
    if (idmapResolved == null) {
      idmapResolved = Helpers.toMapAny(idmap);
    }
    // Add account_id alias for update test.
    if (idmapResolved.get("account_id") == null) {
      idmapResolved.put("account_id", idmapResolved.get("account01"));
    }

    boolean live = "TRUE".equals(env.get("BLUEFIN_PAYCONEX_TEST_LIVE"));
    if (live) {
      // sdk-test-control.json's test.client.options seeds the live
      // client; the generated fields below overwrite anything they name.
      Map<String, Object> liveOpts =
          new LinkedHashMap<>(RunnerSupport.liveClientOptions());
      liveOpts.put("apikey", env.get("BLUEFIN_PAYCONEX_APIKEY"));
      liveOpts.put("secret", env.get("BLUEFIN_PAYCONEX_SECRET"));
      // An empty map, not a null one: merge answers null when its last
      // entry is null, and basicSetup is normally called with no extras -
      // so a bare null silently discarded the apikey and server values
      // above.
      Map<String, Object> extraOpts =
          extra == null ? new LinkedHashMap<>() : extra;
      Object mergedOpts = Struct.merge(Struct.jt(liveOpts, extraOpts));
      client = new BluefinPayconexSDK(Helpers.toMapAny(mergedOpts));
    }

    RunnerSupport.EntityTestSetup setup = new RunnerSupport.EntityTestSetup();
    setup.client = client;
    setup.data = entityData;
    setup.idmap = idmapResolved;
    setup.env = env;
    setup.explain = "TRUE".equals(env.get("BLUEFIN_PAYCONEX_TEST_EXPLAIN"));
    setup.live = live;
    setup.syntheticOnly = live && !idmapOverridden;
    setup.now = System.currentTimeMillis();
    return setup;
  }
}
