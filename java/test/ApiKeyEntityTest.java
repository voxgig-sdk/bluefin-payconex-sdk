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
public class ApiKeyEntityTest {

  // main.kit.test.live.strict is true (the default is true): a live
  // request that fails, or a live test missing an input it needs,
  // fails the test.
  // An account with no record for a test to read skips it either way.
  static final boolean LIVE_STRICT = true;

  @Test
  public void instance() {
    BluefinPayconexSDK testsdk = BluefinPayconexSDK.testSDK();
    SdkEntity ent = testsdk.apiKey(null);
    assertNotNull(ent, "expected non-null api_key entity");
  }

  @Test
  public void basic() {
    RunnerSupport.EntityTestSetup setup = apiKeyBasicSetup(null);
    // Per-op sdk-test-control.json skip — basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    String mode = setup.live ? "live" : "unit";
    for (String op : new String[] { "create", "list", "update", "load", "remove" }) {
      String reason = RunnerSupport.skipReason("entityOp", "api_key." + op, mode);
      Assumptions.assumeTrue(reason == null,
          reason == null || "".equals(reason)
              ? "skipped via sdk-test-control.json" : reason);
    }
    if (setup.live) {
      for (String liveKey : new String[] { "account01" }) {
        if (setup.syntheticOnly || setup.idmap.get(liveKey) == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID");
        }
      }
    }
    BluefinPayconexSDK client = setup.client;

    // CREATE
    SdkEntity apiKeyRef01Ent = client.apiKey(null);
    Map<String, Object> apiKeyRef01Data = Helpers.toMapAny(Struct.getprop(
        Struct.getpath(setup.data, "new.api_key"), "api_key_ref01"));
    apiKeyRef01Data.put("account_id", setup.idmap.get("account01"));

    Object apiKeyRef01DataResult = apiKeyRef01Ent.create(apiKeyRef01Data, null);
    apiKeyRef01Data = Helpers.toMapAny(apiKeyRef01DataResult instanceof SdkEntity ? ((SdkEntity) apiKeyRef01DataResult).data() : apiKeyRef01DataResult);
    assertNotNull(apiKeyRef01Data, "expected create result to be a map");
    assertNotNull(apiKeyRef01Data.get("id"), "expected created entity to have an id");

    // LIST
    Map<String, Object> apiKeyRef01Match = new LinkedHashMap<>();
    apiKeyRef01Match.put("account_id", setup.idmap.get("account01"));

    Object apiKeyRef01ListResult = apiKeyRef01Ent.list(apiKeyRef01Match, null);
    assertTrue(apiKeyRef01ListResult instanceof List,
        "expected list result to be an array, got " + apiKeyRef01ListResult);
    List<Object> apiKeyRef01List = (List<Object>) apiKeyRef01ListResult;

    List<Object> foundItem = Struct.select(
        RunnerSupport.entityListToData(apiKeyRef01List),
        Struct.jm("id", apiKeyRef01Data.get("id")));
    assertFalse(Struct.isempty(foundItem), "expected to find created entity in list");

    // UPDATE
    Map<String, Object> apiKeyRef01DataUp0Up = new LinkedHashMap<>();
    apiKeyRef01DataUp0Up.put("id", apiKeyRef01Data.get("id"));
    apiKeyRef01DataUp0Up.put("account_id", setup.idmap.get("account_id"));

    String apiKeyRef01MarkdefUp0Name = "expiresAt";
    String apiKeyRef01MarkdefUp0Value = "Mark01-api_key_ref01_" + setup.now;
    apiKeyRef01DataUp0Up.put(apiKeyRef01MarkdefUp0Name, apiKeyRef01MarkdefUp0Value);

    Object apiKeyRef01ResdataUp0Result = apiKeyRef01Ent.update(apiKeyRef01DataUp0Up, null);
    Map<String, Object> apiKeyRef01ResdataUp0 = Helpers.toMapAny(apiKeyRef01ResdataUp0Result instanceof SdkEntity ? ((SdkEntity) apiKeyRef01ResdataUp0Result).data() : apiKeyRef01ResdataUp0Result);
    assertNotNull(apiKeyRef01ResdataUp0, "expected update result to be a map");
    assertEquals(apiKeyRef01DataUp0Up.get("id"), apiKeyRef01ResdataUp0.get("id"),
        "expected update result id to match");
    assertEquals(apiKeyRef01MarkdefUp0Value, apiKeyRef01ResdataUp0.get(apiKeyRef01MarkdefUp0Name),
        "expected " + apiKeyRef01MarkdefUp0Name + " to be updated");

    // LOAD
    Map<String, Object> apiKeyRef01MatchDt0 = new LinkedHashMap<>();
    apiKeyRef01MatchDt0.put("id", apiKeyRef01Data.get("id"));
    apiKeyRef01MatchDt0.put("account_id", null != setup.idmap.get("account_id")
        ? setup.idmap.get("account_id") : setup.idmap.get("account01"));
    Object apiKeyRef01DataDt0Loaded = apiKeyRef01Ent.load(apiKeyRef01MatchDt0, null);
    Map<String, Object> apiKeyRef01DataDt0LoadResult = Helpers.toMapAny(apiKeyRef01DataDt0Loaded instanceof SdkEntity ? ((SdkEntity) apiKeyRef01DataDt0Loaded).data() : apiKeyRef01DataDt0Loaded);
    assertNotNull(apiKeyRef01DataDt0LoadResult, "expected load result to be a map");
    assertEquals(apiKeyRef01Data.get("id"), apiKeyRef01DataDt0LoadResult.get("id"),
        "expected load result id to match");

    // REMOVE
    Map<String, Object> apiKeyRef01MatchRm0 = new LinkedHashMap<>();
    apiKeyRef01MatchRm0.put("id", apiKeyRef01Data.get("id"));
    apiKeyRef01MatchRm0.put("account_id", null != setup.idmap.get("account_id")
        ? setup.idmap.get("account_id") : setup.idmap.get("account01"));
    apiKeyRef01Ent.remove(apiKeyRef01MatchRm0, null);

    // LIST
    Map<String, Object> apiKeyRef01MatchRt0 = new LinkedHashMap<>();
    apiKeyRef01MatchRt0.put("account_id", setup.idmap.get("account01"));

    Object apiKeyRef01ListRt0Result = apiKeyRef01Ent.list(apiKeyRef01MatchRt0, null);
    assertTrue(apiKeyRef01ListRt0Result instanceof List,
        "expected list result to be an array, got " + apiKeyRef01ListRt0Result);
    List<Object> apiKeyRef01ListRt0 = (List<Object>) apiKeyRef01ListRt0Result;

    List<Object> notFoundItem = Struct.select(
        RunnerSupport.entityListToData(apiKeyRef01ListRt0),
        Struct.jm("id", apiKeyRef01Data.get("id")));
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
        client.apiKey(null).list(Struct.jm("account_id", 1), null));
    assertEquals("validate_failed", err.code);
  }

  static RunnerSupport.EntityTestSetup apiKeyBasicSetup(Map<String, Object> extra) {
    RunnerSupport.loadEnvLocal();

    Map<String, Object> entityData;
    try {
      String entityDataSource = Files.readString(Path.of(
          "..", ".sdk", "test", "entity", "api_key", "ApiKeyTestData.json"));
      entityData = Helpers.toMapAny(Json.parse(entityDataSource));
    }
    catch (Exception e) {
      throw new AssertionError("failed to read api_key test data: " + e.getMessage(), e);
    }

    Map<String, Object> options = new LinkedHashMap<>();
    options.put("entity", entityData.get("existing"));

    BluefinPayconexSDK client = BluefinPayconexSDK.testSDK(options, extra);

    // Generate idmap via transform, matching TS pattern.
    List<Object> idnames = new ArrayList<>();
    idnames.add("api_key01");
    idnames.add("api_key02");
    idnames.add("api_key03");
    idnames.add("account01");
    Object idmap = Struct.transform(idnames, Json.parse(
        "{\"`$PACK`\": [\"\", {"
        + "\"`$KEY`\": \"`$COPY`\","
        + "\"`$VAL`\": [\"`$FORMAT`\", \"upper\", \"`$COPY`\"]"
        + "}]}"));

    // Whether *_ENTID supplied the idmap, read before envOverride consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    String entidEnvRaw = RunnerSupport.getenv("BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID");
    boolean idmapOverridden = entidEnvRaw != null
        && entidEnvRaw.trim().startsWith("{");

    Map<String, Object> envm = new LinkedHashMap<>();
    envm.put("BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID", idmap);
    envm.put("BLUEFIN_PAYCONEX_TEST_LIVE", "FALSE");
    envm.put("BLUEFIN_PAYCONEX_TEST_EXPLAIN", "FALSE");
    envm.put("BLUEFIN_PAYCONEX_APIKEY", "");
    Map<String, Object> env = RunnerSupport.envOverride(envm);

    Map<String, Object> idmapResolved = Helpers.toMapAny(env.get("BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID"));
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
