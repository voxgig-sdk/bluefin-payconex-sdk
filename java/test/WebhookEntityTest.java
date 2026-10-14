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
public class WebhookEntityTest {

  // main.kit.test.live.strict is true (the default is true): a live
  // request that fails, or a live test missing an input it needs,
  // fails the test.
  // An account with no record for a test to read skips it either way.
  static final boolean LIVE_STRICT = true;

  @Test
  public void instance() {
    BluefinPayconexSDK testsdk = BluefinPayconexSDK.testSDK();
    SdkEntity ent = testsdk.webhook(null);
    assertNotNull(ent, "expected non-null webhook entity");
  }

  @Test
  public void basic() {
    RunnerSupport.EntityTestSetup setup = webhookBasicSetup(null);
    // Per-op sdk-test-control.json skip — basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    String mode = setup.live ? "live" : "unit";
    for (String op : new String[] { "create", "list", "update", "load", "remove" }) {
      String reason = RunnerSupport.skipReason("entityOp", "webhook." + op, mode);
      Assumptions.assumeTrue(reason == null,
          reason == null || "".equals(reason)
              ? "skipped via sdk-test-control.json" : reason);
    }
    if (setup.live) {
      for (String liveKey : new String[] { "account01" }) {
        if (setup.syntheticOnly || setup.idmap.get(liveKey) == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID");
        }
      }
    }
    BluefinPayconexSDK client = setup.client;

    // CREATE
    SdkEntity webhookRef01Ent = client.webhook(null);
    Map<String, Object> webhookRef01Data = Helpers.toMapAny(Struct.getprop(
        Struct.getpath(setup.data, "new.webhook"), "webhook_ref01"));
    webhookRef01Data.put("account_id", setup.idmap.get("account01"));

    Object webhookRef01DataResult = webhookRef01Ent.create(webhookRef01Data, null);
    webhookRef01Data = Helpers.toMapAny(webhookRef01DataResult instanceof SdkEntity ? ((SdkEntity) webhookRef01DataResult).data() : webhookRef01DataResult);
    assertNotNull(webhookRef01Data, "expected create result to be a map");
    assertNotNull(webhookRef01Data.get("id"), "expected created entity to have an id");

    // LIST
    Map<String, Object> webhookRef01Match = new LinkedHashMap<>();
    webhookRef01Match.put("account_id", setup.idmap.get("account01"));

    Object webhookRef01ListResult = webhookRef01Ent.list(webhookRef01Match, null);
    assertTrue(webhookRef01ListResult instanceof List,
        "expected list result to be an array, got " + webhookRef01ListResult);
    List<Object> webhookRef01List = (List<Object>) webhookRef01ListResult;

    List<Object> foundItem = Struct.select(
        RunnerSupport.entityListToData(webhookRef01List),
        Struct.jm("id", webhookRef01Data.get("id")));
    assertFalse(Struct.isempty(foundItem), "expected to find created entity in list");

    // UPDATE
    Map<String, Object> webhookRef01DataUp0Up = new LinkedHashMap<>();
    webhookRef01DataUp0Up.put("id", webhookRef01Data.get("id"));
    webhookRef01DataUp0Up.put("account_id", setup.idmap.get("account_id"));

    String webhookRef01MarkdefUp0Name = "event";
    String webhookRef01MarkdefUp0Value = "Mark01-webhook_ref01_" + setup.now;
    webhookRef01DataUp0Up.put(webhookRef01MarkdefUp0Name, webhookRef01MarkdefUp0Value);

    Object webhookRef01ResdataUp0Result = webhookRef01Ent.update(webhookRef01DataUp0Up, null);
    Map<String, Object> webhookRef01ResdataUp0 = Helpers.toMapAny(webhookRef01ResdataUp0Result instanceof SdkEntity ? ((SdkEntity) webhookRef01ResdataUp0Result).data() : webhookRef01ResdataUp0Result);
    assertNotNull(webhookRef01ResdataUp0, "expected update result to be a map");
    assertEquals(webhookRef01DataUp0Up.get("id"), webhookRef01ResdataUp0.get("id"),
        "expected update result id to match");
    assertEquals(webhookRef01MarkdefUp0Value, webhookRef01ResdataUp0.get(webhookRef01MarkdefUp0Name),
        "expected " + webhookRef01MarkdefUp0Name + " to be updated");

    // LOAD
    Map<String, Object> webhookRef01MatchDt0 = new LinkedHashMap<>();
    webhookRef01MatchDt0.put("id", webhookRef01Data.get("id"));
    webhookRef01MatchDt0.put("account_id", null != setup.idmap.get("account_id")
        ? setup.idmap.get("account_id") : setup.idmap.get("account01"));
    Object webhookRef01DataDt0Loaded = webhookRef01Ent.load(webhookRef01MatchDt0, null);
    Map<String, Object> webhookRef01DataDt0LoadResult = Helpers.toMapAny(webhookRef01DataDt0Loaded instanceof SdkEntity ? ((SdkEntity) webhookRef01DataDt0Loaded).data() : webhookRef01DataDt0Loaded);
    assertNotNull(webhookRef01DataDt0LoadResult, "expected load result to be a map");
    assertEquals(webhookRef01Data.get("id"), webhookRef01DataDt0LoadResult.get("id"),
        "expected load result id to match");

    // REMOVE
    Map<String, Object> webhookRef01MatchRm0 = new LinkedHashMap<>();
    webhookRef01MatchRm0.put("id", webhookRef01Data.get("id"));
    webhookRef01MatchRm0.put("account_id", null != setup.idmap.get("account_id")
        ? setup.idmap.get("account_id") : setup.idmap.get("account01"));
    webhookRef01Ent.remove(webhookRef01MatchRm0, null);

    // LIST
    Map<String, Object> webhookRef01MatchRt0 = new LinkedHashMap<>();
    webhookRef01MatchRt0.put("account_id", setup.idmap.get("account01"));

    Object webhookRef01ListRt0Result = webhookRef01Ent.list(webhookRef01MatchRt0, null);
    assertTrue(webhookRef01ListRt0Result instanceof List,
        "expected list result to be an array, got " + webhookRef01ListRt0Result);
    List<Object> webhookRef01ListRt0 = (List<Object>) webhookRef01ListRt0Result;

    List<Object> notFoundItem = Struct.select(
        RunnerSupport.entityListToData(webhookRef01ListRt0),
        Struct.jm("id", webhookRef01Data.get("id")));
    assertTrue(Struct.isempty(notFoundItem), "expected removed entity to not be in list");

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
        client.webhook(null).list(Struct.jm("account_id", 1), null));
    assertEquals("validate_failed", err.code);
  }

  static RunnerSupport.EntityTestSetup webhookBasicSetup(Map<String, Object> extra) {
    RunnerSupport.loadEnvLocal();

    Map<String, Object> entityData;
    try {
      String entityDataSource = Files.readString(Path.of(
          "..", ".sdk", "test", "entity", "webhook", "WebhookTestData.json"));
      entityData = Helpers.toMapAny(Json.parse(entityDataSource));
    }
    catch (Exception e) {
      throw new AssertionError("failed to read webhook test data: " + e.getMessage(), e);
    }

    Map<String, Object> options = new LinkedHashMap<>();
    options.put("entity", entityData.get("existing"));

    BluefinPayconexSDK client = BluefinPayconexSDK.testSDK(options, extra);

    // Generate idmap via transform, matching TS pattern.
    List<Object> idnames = new ArrayList<>();
    idnames.add("webhook01");
    idnames.add("webhook02");
    idnames.add("webhook03");
    idnames.add("account01");
    Object idmap = Struct.transform(idnames, Json.parse(
        "{\"`$PACK`\": [\"\", {"
        + "\"`$KEY`\": \"`$COPY`\","
        + "\"`$VAL`\": [\"`$FORMAT`\", \"upper\", \"`$COPY`\"]"
        + "}]}"));

    // Whether *_ENTID supplied the idmap, read before envOverride consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    String entidEnvRaw = RunnerSupport.getenv("BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID");
    boolean idmapOverridden = entidEnvRaw != null
        && entidEnvRaw.trim().startsWith("{");

    Map<String, Object> envm = new LinkedHashMap<>();
    envm.put("BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID", idmap);
    envm.put("BLUEFIN_PAYCONEX_TEST_LIVE", "FALSE");
    envm.put("BLUEFIN_PAYCONEX_TEST_EXPLAIN", "FALSE");
    envm.put("BLUEFIN_PAYCONEX_APIKEY", "");
    Map<String, Object> env = RunnerSupport.envOverride(envm);

    Map<String, Object> idmapResolved = Helpers.toMapAny(env.get("BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID"));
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
