// Generated basic-flow test for the three_d_secure_browser_authenticate entity (model-driven,
// unit mode; mirrors the rust/go TestEntity generator).

#include "runner_support.hpp"

using namespace sdk;
using namespace sdk::rs;

struct ThreeDSecureBrowserAuthenticateSetup {
  std::shared_ptr<BluefinPayconexSDK> client;
  Value data;
  Value idmap;
  Value env;
  bool live = false;
  bool synthetic_only = false;
  long long now = 0;
};

static ThreeDSecureBrowserAuthenticateSetup three_d_secure_browser_authenticate_basic_setup(const Value& extra) {
  load_env_local();

  std::string entity_data_file = "../.sdk/test/entity/three_d_secure_browser_authenticate/ThreeDSecureBrowserAuthenticateTestData.json";
  Value entity_data = vs::parse_json(read_file(entity_data_file));

  Value options = vmap({{"entity", getp(entity_data, "existing")}});
  auto client = BluefinPayconexSDK::testSDK(options, extra);

  // idmap via transform (upper-cased id name synthetics), matching the donors.
  Value idmap = Struct::transform(
      vlist({Value("three_d_secure_browser_authenticate01"), Value("three_d_secure_browser_authenticate02"), Value("three_d_secure_browser_authenticate03"), Value("account01"), Value("account02"), Value("account03"), Value("resource01")}),
      vmap({{"`$PACK`", vlist({
        Value(""),
        vmap({
          {"`$KEY`", Value("`$COPY`")},
          {"`$VAL`", vlist({Value("`$FORMAT`"), Value("upper"), Value("`$COPY`")})}
        })
      })}}));
  if (!idmap.is_map()) idmap = vmap();

  Value env = env_override(vmap({
    {"BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID", idmap},
    {"BLUEFIN_PAYCONEX_TEST_LIVE", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_APIKEY", Value("")},
    {"BLUEFIN_PAYCONEX_SECRET", Value("")}
  }));

  Value idmap_resolved = Helpers::toMapAny(getp(env, "BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID"));
  if (!idmap_resolved.is_map()) idmap_resolved = idmap;

  bool live = getp(env, "BLUEFIN_PAYCONEX_TEST_LIVE") == Value("TRUE");
  if (live) {
    // sdk-test-control.json's test.client.options seeds the live client; the
    // generated fields below overwrite anything they name.
    Value liveopts = live_client_options();
    map_put(liveopts, "apikey", getp(env, "BLUEFIN_PAYCONEX_APIKEY"));
    map_put(liveopts, "secret", getp(env, "BLUEFIN_PAYCONEX_SECRET"));
    client = std::make_shared<BluefinPayconexSDK>(
        Struct::merge(vlist({liveopts, extra.is_map() ? extra : vmap()})));
  }

  ThreeDSecureBrowserAuthenticateSetup s;
  s.client = client;
  s.data = entity_data;
  s.idmap = idmap_resolved;
  s.env = env;
  s.live = live;
  s.synthetic_only = false;
  s.now = now_ms();
  return s;
}

static void three_d_secure_browser_authenticate_entity_instance() {
  auto testsdk = BluefinPayconexSDK::testSDK();
  auto ent = testsdk->three_d_secure_browser_authenticate();
  ASSERT_EQ(ent->getName(), std::string("three_d_secure_browser_authenticate"), "entity name");
}


static bool three_d_secure_browser_authenticate_has_feature(const std::string& name) {
  Value fm = Helpers::toMapAny(getp(sharedConfig(), "feature"));
  return fm.is_map() && !getp(fm, name).is_undef();
}

static void three_d_secure_browser_authenticate_entity_validate() {
  if (!three_d_secure_browser_authenticate_has_feature("validate")) {
    std::cerr << "skip: feature not present in this SDK: validate\n";
    return;
  }
  auto vsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"feature",
      vmap({{"validate", vmap({{"active", Value(true)}})}})}}));
  std::string code;
  try {
    vsdk->three_d_secure_browser_authenticate()->create(vmap({{"account_id", Value(1)}, {"resource_id", Value("x")}}), Value::undef());
  } catch (const SdkErrorPtr& err) {
    code = err->code;
  }
  ASSERT_EQ(code, std::string("validate_failed"), "an invalid request fails with validate_failed");
}

static void three_d_secure_browser_authenticate_entity_create_route() {
  auto rsdk = BluefinPayconexSDK::testSDK(Value::undef(), Value::undef());
  auto onent = rsdk->three_d_secure_browser_authenticate(vmap({{"account_id", Value("route101")}, {"resource_id", Value("route102")}}));
  ASSERT_TRUE(onent.get() == onent->create(vmap(), Value::undef()).get(),
      "create takes its route parameters from the entity");
  auto indata = rsdk->three_d_secure_browser_authenticate();
  ASSERT_TRUE(indata.get() == indata->create(vmap({{"account_id", Value("route101")}, {"resource_id", Value("route102")}}), Value::undef()).get(),
      "create takes its route parameters from the data");
  auto dsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"params", vmap({{"account_id", Value("route101")}, {"resource_id", Value("route102")}})}}));
  auto byopt = dsdk->three_d_secure_browser_authenticate();
  ASSERT_TRUE(byopt.get() == byopt->create(vmap(), Value::undef()).get(),
      "create takes its route parameters from the params option");
}

static void three_d_secure_browser_authenticate_entity_direct_route() {
  auto xsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"params", vmap({{"account_id", Value("route101")}, {"resource_id", Value("route102")}})}}));
  std::string url;
  try {
    url = getp(xsdk->prepare(vmap({{"path", Value("/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate")}, {"method", Value("GET")}})), "url")
      .as_string();
  } catch (const std::exception& err) {
    url = err.what();
  }
  ASSERT_TRUE(std::string::npos != url.find("route101") && std::string::npos != url.find("route102"), "direct takes its route parameters from the params option");
}

static void three_d_secure_browser_authenticate_entity_basic() {
  auto setup = three_d_secure_browser_authenticate_basic_setup(Value::undef());
  std::string mode = setup.live ? "live" : "unit";
  for (const std::string& op : std::vector<std::string>{"create"}) {
    auto sk = is_control_skipped("entityOp", std::string("three_d_secure_browser_authenticate.") + op, mode);
    if (sk.first) { std::cerr << "skip: " << (sk.second.empty()? "sdk-test-control.json" : sk.second) << "\n"; return; }
  }
  auto client = setup.client;
  // CREATE
  auto three_d_secure_browser_authenticate_ref01_ent = client->three_d_secure_browser_authenticate();
  Value three_d_secure_browser_authenticate_ref01_data = Helpers::toMapAny(getp(Struct::getpath(setup.data, {"new", "three_d_secure_browser_authenticate"}), "three_d_secure_browser_authenticate_ref01"));
  if (!three_d_secure_browser_authenticate_ref01_data.is_map()) three_d_secure_browser_authenticate_ref01_data = vmap();
  setp(three_d_secure_browser_authenticate_ref01_data, "account_id", getp(setup.idmap, "account01"));
  setp(three_d_secure_browser_authenticate_ref01_data, "resource_id", getp(setup.idmap, "resource01"));
  {
    Value three_d_secure_browser_authenticate_ref01_data_result = three_d_secure_browser_authenticate_ref01_ent->create(Struct::clone(three_d_secure_browser_authenticate_ref01_data), Value::undef())->data();
    three_d_secure_browser_authenticate_ref01_data = Helpers::toMapAny(three_d_secure_browser_authenticate_ref01_data_result);
    if (!three_d_secure_browser_authenticate_ref01_data.is_map()) three_d_secure_browser_authenticate_ref01_data = vmap();
    ASSERT_TRUE(three_d_secure_browser_authenticate_ref01_data.is_map(), "expected create result to be a map");
  }

}

int main() {
  T_RUN(three_d_secure_browser_authenticate_entity_instance);
  T_RUN(three_d_secure_browser_authenticate_entity_validate);
  T_RUN(three_d_secure_browser_authenticate_entity_create_route);
  T_RUN(three_d_secure_browser_authenticate_entity_direct_route);
  T_RUN(three_d_secure_browser_authenticate_entity_basic);
  return sdktest::summary("three_d_secure_browser_authenticate_entity_test");
}
