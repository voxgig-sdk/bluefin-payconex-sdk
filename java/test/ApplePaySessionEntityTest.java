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
public class ApplePaySessionEntityTest {

  // main.kit.test.live.strict is true (the default is true): a live
  // request that fails, or a live test missing an input it needs,
  // fails the test.
  // An account with no record for a test to read skips it either way.
  static final boolean LIVE_STRICT = true;

  @Test
  public void instance() {
    BluefinPayconexSDK testsdk = BluefinPayconexSDK.testSDK();
    SdkEntity ent = testsdk.applePaySession(null);
    assertNotNull(ent, "expected non-null apple_pay_session entity");
  }

  @Test
  public void basic() {
    RunnerSupport.EntityTestSetup setup = applePaySessionBasicSetup(null);
    // Per-op sdk-test-control.json skip — basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    String mode = setup.live ? "live" : "unit";
    for (String op : new String[] { "create" }) {
      String reason = RunnerSupport.skipReason("entityOp", "apple_pay_session." + op, mode);
      Assumptions.assumeTrue(reason == null,
          reason == null || "".equals(reason)
              ? "skipped via sdk-test-control.json" : reason);
    }
    if (setup.live && "TRUE".equals(System.getenv("VOXGIG_GETONLY_GUARD"))) {
      System.out.println("LIVE STEP {\"id\":\"apple_pay_session.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/applePay/session\"}");
      Assumptions.abort("Live coverage incomplete: apple_pay_session.create.0 excluded (GET-only live run: needs POST /api/v4/accounts/{accountId}/applePay/session)");
      return;
    }

    if (setup.live) {
      for (String liveKey : new String[] { "account01" }) {
        if (setup.syntheticOnly || setup.idmap.get(liveKey) == null) {
          RunnerSupport.liveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_APPLE_PAY_SESSION_ENTID");
        }
      }
    }
    BluefinPayconexSDK client = setup.client;

    if (setup.live) {
      RunnerSupport.livePace();
    }
    // CREATE
    SdkEntity applePaySessionRef01Ent = client.applePaySession(null);
    Map<String, Object> applePaySessionRef01Data = Helpers.toMapAny(Struct.getprop(
        Struct.getpath(setup.data, "new.apple_pay_session"), "apple_pay_session_ref01"));
    applePaySessionRef01Data.put("account_id", setup.idmap.get("account01"));

    Object applePaySessionRef01DataResult = applePaySessionRef01Ent.create(applePaySessionRef01Data, null);
    applePaySessionRef01Data = Helpers.toMapAny(applePaySessionRef01DataResult instanceof SdkEntity ? ((SdkEntity) applePaySessionRef01DataResult).data() : applePaySessionRef01DataResult);
    assertNotNull(applePaySessionRef01Data, "expected create result to be a map");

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
        client.applePaySession(null).create(Struct.jm("account_id", "x", "referrer", "x"), null));
    assertEquals("validate_failed", err.code);
  }

  @Test
  public void createRoute() {
    BluefinPayconexSDK client = BluefinPayconexSDK.testSDK();
    SdkEntity onEntity = client.applePaySession(Struct.jm("account_id", 101));
    assertTrue(onEntity == onEntity.create(Struct.jm(), null));
    SdkEntity inData = client.applePaySession(null);
    assertTrue(inData == inData.create(Struct.jm("account_id", 101), null));
    SdkEntity byOption = BluefinPayconexSDK.testSDK(null, Struct.jm("params", Struct.jm("account_id", 101))).applePaySession(null);
    assertTrue(byOption == byOption.create(Struct.jm(), null));
  }

  @Test
  public void directRoute() {
    Map<String, Object> given = Struct.jm("account_id", 101);
    Map<String, Object> fetchdef = BluefinPayconexSDK.testSDK(null, Struct.jm("params", given))
        .prepare(Struct.jm("path", "/api/v4/accounts/{accountId}/applePay/session", "method", "GET"));
    String url = String.valueOf(fetchdef.get("url"));
    for (Object val : given.values()) {
      assertTrue(url.contains(String.valueOf(val)), url);
    }
  }

  static RunnerSupport.EntityTestSetup applePaySessionBasicSetup(Map<String, Object> extra) {
    RunnerSupport.loadEnvLocal();

    Map<String, Object> entityData;
    try {
      String entityDataSource = Files.readString(Path.of(
          "..", ".sdk", "test", "entity", "apple_pay_session", "ApplePaySessionTestData.json"));
      entityData = Helpers.toMapAny(Json.parse(entityDataSource));
    }
    catch (Exception e) {
      throw new AssertionError("failed to read apple_pay_session test data: " + e.getMessage(), e);
    }

    Map<String, Object> options = new LinkedHashMap<>();
    options.put("entity", entityData.get("existing"));

    BluefinPayconexSDK client = BluefinPayconexSDK.testSDK(options, extra);

    // Generate idmap via transform, matching TS pattern.
    List<Object> idnames = new ArrayList<>();
    idnames.add("apple_pay_session01");
    idnames.add("apple_pay_session02");
    idnames.add("apple_pay_session03");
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
    String entidEnvRaw = RunnerSupport.getenv("BLUEFIN_PAYCONEX_TEST_APPLE_PAY_SESSION_ENTID");
    boolean idmapOverridden = entidEnvRaw != null
        && entidEnvRaw.trim().startsWith("{");

    Map<String, Object> envm = new LinkedHashMap<>();
    envm.put("BLUEFIN_PAYCONEX_TEST_APPLE_PAY_SESSION_ENTID", idmap);
    envm.put("BLUEFIN_PAYCONEX_TEST_LIVE", "FALSE");
    envm.put("BLUEFIN_PAYCONEX_TEST_EXPLAIN", "FALSE");
    envm.put("BLUEFIN_PAYCONEX_APIKEY", "");
    envm.put("BLUEFIN_PAYCONEX_SECRET", "");
    Map<String, Object> env = RunnerSupport.envOverride(envm);

    Map<String, Object> idmapResolved = Helpers.toMapAny(env.get("BLUEFIN_PAYCONEX_TEST_APPLE_PAY_SESSION_ENTID"));
    if (idmapResolved == null) {
      idmapResolved = Helpers.toMapAny(idmap);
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
