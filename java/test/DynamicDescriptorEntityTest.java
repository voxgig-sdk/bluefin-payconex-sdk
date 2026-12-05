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
public class DynamicDescriptorEntityTest {

  // main.kit.test.live.strict is true (the default is true): a live
  // request that fails, or a live test missing an input it needs,
  // fails the test.
  // An account with no record for a test to read skips it either way.
  static final boolean LIVE_STRICT = true;

  @Test
  public void instance() {
    BluefinPayconexSDK testsdk = BluefinPayconexSDK.testSDK();
    SdkEntity ent = testsdk.dynamicDescriptor(null);
    assertNotNull(ent, "expected non-null dynamic_descriptor entity");
  }

  @Test
  public void basic() {
    RunnerSupport.EntityTestSetup setup = dynamicDescriptorBasicSetup(null);
    // Per-op sdk-test-control.json skip — basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    String mode = setup.live ? "live" : "unit";
    for (String op : new String[] { "create", "list", "update", "load", "remove" }) {
      String reason = RunnerSupport.skipReason("entityOp", "dynamic_descriptor." + op, mode);
      Assumptions.assumeTrue(reason == null,
          reason == null || "".equals(reason)
              ? "skipped via sdk-test-control.json" : reason);
    }
    if (setup.live && "TRUE".equals(System.getenv("VOXGIG_GETONLY_GUARD"))) {
      System.out.println("LIVE STEP {\"id\":\"dynamic_descriptor.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/dynamic_descriptors\"}");
      System.out.println("LIVE STEP {\"id\":\"dynamic_descriptor.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}");
      System.out.println("LIVE STEP {\"id\":\"dynamic_descriptor.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}");
      System.out.println("LIVE STEP {\"id\":\"dynamic_descriptor.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}");
    if (setup.live && (setup.syntheticOnly || setup.idmap.get("account01") == null)) {
      setup.idmap.put("account01", 180000027666L);
    }
    BluefinPayconexSDK client = setup.client;
    if (setup.live) {
      Object liveId = setup.syntheticOnly ? null : setup.idmap.get("dynamic_descriptor01");
      if (liveId == null) {
        liveId = "ddesc_1669911404412ae74cd5eef8f463495d6b";
      }
      RunnerSupport.livePace();
      RunnerSupport.liveExisting(setup.data, LIVE_STRICT, "dynamic_descriptor",
          "id", liveId, () -> {
        Map<String, Object> match = new LinkedHashMap<>(); match.put("account_id", setup.idmap.get("account01"));
        return client.dynamicDescriptor(null).list(match, null);
      });
    }

    // Bootstrap entity data from existing test data (no create step in flow).
    List<List<Object>> dynamicDescriptorRef01DataRaw = Struct.items(Helpers.toMapAny(
        Struct.getpath(setup.data, "existing.dynamic_descriptor")));
    Map<String, Object> dynamicDescriptorRef01Data = dynamicDescriptorRef01DataRaw.isEmpty()
        ? null : Helpers.toMapAny(dynamicDescriptorRef01DataRaw.get(0).get(1));

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // LIST
    SdkEntity dynamicDescriptorRef01Ent = client.dynamicDescriptor(null);
    Map<String, Object> dynamicDescriptorRef01Match = new LinkedHashMap<>();
    dynamicDescriptorRef01Match.put("account_id", setup.idmap.get("account01"));

    Object dynamicDescriptorRef01ListResult = dynamicDescriptorRef01Ent.list(dynamicDescriptorRef01Match, null);
    assertTrue(dynamicDescriptorRef01ListResult instanceof List,
        "expected list result to be an array, got " + dynamicDescriptorRef01ListResult);

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // LOAD
    Map<String, Object> dynamicDescriptorRef01MatchDt0 = new LinkedHashMap<>();
    dynamicDescriptorRef01MatchDt0.put("id", dynamicDescriptorRef01Data.get("id"));
    dynamicDescriptorRef01MatchDt0.put("account_id", null != setup.idmap.get("account_id") ? setup.idmap.get("account_id") : setup.idmap.get("account01"));
    Object dynamicDescriptorRef01DataDt0Loaded = dynamicDescriptorRef01Ent.load(dynamicDescriptorRef01MatchDt0, null);
    Map<String, Object> dynamicDescriptorRef01DataDt0LoadResult = Helpers.toMapAny(dynamicDescriptorRef01DataDt0Loaded instanceof SdkEntity ? ((SdkEntity) dynamicDescriptorRef01DataDt0Loaded).data() : dynamicDescriptorRef01DataDt0Loaded);
    assertNotNull(dynamicDescriptorRef01DataDt0LoadResult, "expected load result to be a map");
    assertTrue(RunnerSupport.liveSameId(dynamicDescriptorRef01DataDt0LoadResult.get("id"), dynamicDescriptorRef01Data.get("id")), "expected load result id to match");

      return;
    }

    if (setup.live) {
      for (String liveKey : new String[] { "account01" }) {
        if (setup.syntheticOnly || setup.idmap.get(liveKey) == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID");
        }
      }
    }
    BluefinPayconexSDK client = setup.client;

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // CREATE
    SdkEntity dynamicDescriptorRef01Ent = client.dynamicDescriptor(null);
    Map<String, Object> dynamicDescriptorRef01Data = Helpers.toMapAny(Struct.getprop(
        Struct.getpath(setup.data, "new.dynamic_descriptor"), "dynamic_descriptor_ref01"));
    dynamicDescriptorRef01Data.put("account_id", setup.idmap.get("account01"));

    Object dynamicDescriptorRef01DataResult = dynamicDescriptorRef01Ent.create(dynamicDescriptorRef01Data, null);
    dynamicDescriptorRef01Data = Helpers.toMapAny(dynamicDescriptorRef01DataResult instanceof SdkEntity ? ((SdkEntity) dynamicDescriptorRef01DataResult).data() : dynamicDescriptorRef01DataResult);
    assertNotNull(dynamicDescriptorRef01Data, "expected create result to be a map");
    assertNotNull(dynamicDescriptorRef01Data.get("id"), "expected created entity to have an id");

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // LIST
    Map<String, Object> dynamicDescriptorRef01Match = new LinkedHashMap<>();
    dynamicDescriptorRef01Match.put("account_id", setup.idmap.get("account01"));

    Object dynamicDescriptorRef01ListResult = dynamicDescriptorRef01Ent.list(dynamicDescriptorRef01Match, null);
    assertTrue(dynamicDescriptorRef01ListResult instanceof List,
        "expected list result to be an array, got " + dynamicDescriptorRef01ListResult);
    List<Object> dynamicDescriptorRef01List = (List<Object>) dynamicDescriptorRef01ListResult;

    List<Object> foundItem = Struct.select(
        RunnerSupport.entityListToData(dynamicDescriptorRef01List),
        Struct.jm("id", dynamicDescriptorRef01Data.get("id")));
    assertFalse(Struct.isempty(foundItem), "expected to find created entity in list");

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // UPDATE
    Map<String, Object> dynamicDescriptorRef01DataUp0Up = new LinkedHashMap<>();
    dynamicDescriptorRef01DataUp0Up.put("id", dynamicDescriptorRef01Data.get("id"));
    dynamicDescriptorRef01DataUp0Up.put("account_id", setup.idmap.get("account_id"));

    String dynamicDescriptorRef01MarkdefUp0Name = "city";
    String dynamicDescriptorRef01MarkdefUp0Value = "Mark01-dynamic_descriptor_ref01_" + setup.now;
    dynamicDescriptorRef01DataUp0Up.put(dynamicDescriptorRef01MarkdefUp0Name, dynamicDescriptorRef01MarkdefUp0Value);

    Object dynamicDescriptorRef01ResdataUp0Result = dynamicDescriptorRef01Ent.update(dynamicDescriptorRef01DataUp0Up, null);
    Map<String, Object> dynamicDescriptorRef01ResdataUp0 = Helpers.toMapAny(dynamicDescriptorRef01ResdataUp0Result instanceof SdkEntity ? ((SdkEntity) dynamicDescriptorRef01ResdataUp0Result).data() : dynamicDescriptorRef01ResdataUp0Result);
    assertNotNull(dynamicDescriptorRef01ResdataUp0, "expected update result to be a map");
    assertTrue(RunnerSupport.liveSameId(dynamicDescriptorRef01ResdataUp0.get("id"), dynamicDescriptorRef01DataUp0Up.get("id")), "expected update result id to match");
    assertEquals(dynamicDescriptorRef01MarkdefUp0Value, dynamicDescriptorRef01ResdataUp0.get(dynamicDescriptorRef01MarkdefUp0Name),
        "expected " + dynamicDescriptorRef01MarkdefUp0Name + " to be updated");

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // LOAD
    Map<String, Object> dynamicDescriptorRef01MatchDt0 = new LinkedHashMap<>();
    dynamicDescriptorRef01MatchDt0.put("id", dynamicDescriptorRef01Data.get("id"));
    dynamicDescriptorRef01MatchDt0.put("account_id", null != setup.idmap.get("account_id") ? setup.idmap.get("account_id") : setup.idmap.get("account01"));
    Object dynamicDescriptorRef01DataDt0Loaded = dynamicDescriptorRef01Ent.load(dynamicDescriptorRef01MatchDt0, null);
    Map<String, Object> dynamicDescriptorRef01DataDt0LoadResult = Helpers.toMapAny(dynamicDescriptorRef01DataDt0Loaded instanceof SdkEntity ? ((SdkEntity) dynamicDescriptorRef01DataDt0Loaded).data() : dynamicDescriptorRef01DataDt0Loaded);
    assertNotNull(dynamicDescriptorRef01DataDt0LoadResult, "expected load result to be a map");
    assertTrue(RunnerSupport.liveSameId(dynamicDescriptorRef01DataDt0LoadResult.get("id"), dynamicDescriptorRef01Data.get("id")), "expected load result id to match");

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // REMOVE
    Map<String, Object> dynamicDescriptorRef01MatchRm0 = new LinkedHashMap<>();
    dynamicDescriptorRef01MatchRm0.put("id", dynamicDescriptorRef01Data.get("id"));
    dynamicDescriptorRef01MatchRm0.put("account_id", null != setup.idmap.get("account_id")
        ? setup.idmap.get("account_id") : setup.idmap.get("account01"));
    dynamicDescriptorRef01Ent.remove(dynamicDescriptorRef01MatchRm0, null);

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // LIST
    Map<String, Object> dynamicDescriptorRef01MatchRt0 = new LinkedHashMap<>();
    dynamicDescriptorRef01MatchRt0.put("account_id", setup.idmap.get("account01"));

    Object dynamicDescriptorRef01ListRt0Result = dynamicDescriptorRef01Ent.list(dynamicDescriptorRef01MatchRt0, null);
    assertTrue(dynamicDescriptorRef01ListRt0Result instanceof List,
        "expected list result to be an array, got " + dynamicDescriptorRef01ListRt0Result);
    List<Object> dynamicDescriptorRef01ListRt0 = (List<Object>) dynamicDescriptorRef01ListRt0Result;

    List<Object> notFoundItem = Struct.select(
        RunnerSupport.entityListToData(dynamicDescriptorRef01ListRt0),
        Struct.jm("id", dynamicDescriptorRef01Data.get("id")));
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
        client.dynamicDescriptor(null).list(Struct.jm("account_id", 1), null));
    assertEquals("validate_failed", err.code);
  }

  @Test
  public void createRoute() {
    BluefinPayconexSDK client = BluefinPayconexSDK.testSDK();
    SdkEntity onEntity = client.dynamicDescriptor(Struct.jm("account_id", "route101"));
    assertTrue(onEntity == onEntity.create(Struct.jm(), null));
    SdkEntity inData = client.dynamicDescriptor(null);
    assertTrue(inData == inData.create(Struct.jm("account_id", "route101"), null));
    SdkEntity byOption = BluefinPayconexSDK.testSDK(null, Struct.jm("params", Struct.jm("account_id", "route101"))).dynamicDescriptor(null);
    assertTrue(byOption == byOption.create(Struct.jm(), null));
  }

  @Test
  public void directRoute() {
    Map<String, Object> given = Struct.jm("account_id", "route101");
    Map<String, Object> fetchdef = BluefinPayconexSDK.testSDK(null, Struct.jm("params", given))
        .prepare(Struct.jm("path", "/api/v4/accounts/{accountId}/dynamic_descriptors", "method", "GET"));
    String url = String.valueOf(fetchdef.get("url"));
    for (Object val : given.values()) {
      assertTrue(url.contains(String.valueOf(val)), url);
    }
  }

  static RunnerSupport.EntityTestSetup dynamicDescriptorBasicSetup(Map<String, Object> extra) {
    RunnerSupport.loadEnvLocal();

    Map<String, Object> entityData;
    try {
      String entityDataSource = Files.readString(Path.of(
          "..", ".sdk", "test", "entity", "dynamic_descriptor", "DynamicDescriptorTestData.json"));
      entityData = Helpers.toMapAny(Json.parse(entityDataSource));
    }
    catch (Exception e) {
      throw new AssertionError("failed to read dynamic_descriptor test data: " + e.getMessage(), e);
    }

    Map<String, Object> options = new LinkedHashMap<>();
    options.put("entity", entityData.get("existing"));

    BluefinPayconexSDK client = BluefinPayconexSDK.testSDK(options, extra);

    // Generate idmap via transform, matching TS pattern.
    List<Object> idnames = new ArrayList<>();
    idnames.add("dynamic_descriptor01");
    idnames.add("dynamic_descriptor02");
    idnames.add("dynamic_descriptor03");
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
    String entidEnvRaw = RunnerSupport.getenv("BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID");
    boolean idmapOverridden = entidEnvRaw != null
        && entidEnvRaw.trim().startsWith("{");

    Map<String, Object> envm = new LinkedHashMap<>();
    envm.put("BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID", idmap);
    envm.put("BLUEFIN_PAYCONEX_TEST_LIVE", "FALSE");
    envm.put("BLUEFIN_PAYCONEX_TEST_EXPLAIN", "FALSE");
    envm.put("BLUEFIN_PAYCONEX_APIKEY", "");
    envm.put("BLUEFIN_PAYCONEX_SECRET", "");
    Map<String, Object> env = RunnerSupport.envOverride(envm);

    Map<String, Object> idmapResolved = Helpers.toMapAny(env.get("BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"));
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
