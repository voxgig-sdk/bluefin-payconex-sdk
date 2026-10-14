// Generated basic-flow test for the three_d_secure_browser_init entity (model-driven,
// unit mode; mirrors the rust/go TestEntity generator).

#include "runner_support.hpp"

using namespace sdk;
using namespace sdk::rs;

struct ThreeDSecureBrowserInitSetup {
  std::shared_ptr<BluefinPayconexSDK> client;
  Value data;
  Value idmap;
  Value env;
  bool live = false;
  bool synthetic_only = false;
  long long now = 0;
};

static ThreeDSecureBrowserInitSetup three_d_secure_browser_init_basic_setup(const Value& extra) {
  load_env_local();

  std::string entity_data_file = "../.sdk/test/entity/three_d_secure_browser_init/ThreeDSecureBrowserInitTestData.json";
  Value entity_data = vs::parse_json(read_file(entity_data_file));

  Value options = vmap({{"entity", getp(entity_data, "existing")}});
  auto client = BluefinPayconexSDK::testSDK(options, extra);

  // idmap via transform (upper-cased id name synthetics), matching the donors.
  Value idmap = Struct::transform(
      vlist({Value("three_d_secure_browser_init01"), Value("three_d_secure_browser_init02"), Value("three_d_secure_browser_init03"), Value("account01")}),
      vmap({{"`$PACK`", vlist({
        Value(""),
        vmap({
          {"`$KEY`", Value("`$COPY`")},
          {"`$VAL`", vlist({Value("`$FORMAT`"), Value("upper"), Value("`$COPY`")})}
        })
      })}}));
  if (!idmap.is_map()) idmap = vmap();

  Value env = env_override(vmap({
    {"BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID", idmap},
    {"BLUEFIN_PAYCONEX_TEST_LIVE", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value("FALSE")}
  }));

  Value idmap_resolved = Helpers::toMapAny(getp(env, "BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID"));
  if (!idmap_resolved.is_map()) idmap_resolved = idmap;

  bool live = getp(env, "BLUEFIN_PAYCONEX_TEST_LIVE") == Value("TRUE");

  ThreeDSecureBrowserInitSetup s;
  s.client = client;
  s.data = entity_data;
  s.idmap = idmap_resolved;
  s.env = env;
  s.live = live;
  s.synthetic_only = false;
  s.now = now_ms();
  return s;
}

static void three_d_secure_browser_init_entity_instance() {
  auto testsdk = BluefinPayconexSDK::testSDK();
  auto ent = testsdk->three_d_secure_browser_init();
  ASSERT_EQ(ent->getName(), std::string("three_d_secure_browser_init"), "entity name");
}


static bool three_d_secure_browser_init_has_feature(const std::string& name) {
  Value fm = Helpers::toMapAny(getp(sharedConfig(), "feature"));
  return fm.is_map() && !getp(fm, name).is_undef();
}

static void three_d_secure_browser_init_entity_validate() {
  if (!three_d_secure_browser_init_has_feature("validate")) {
    std::cerr << "skip: feature not present in this SDK: validate\n";
    return;
  }
  auto vsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"feature",
      vmap({{"validate", vmap({{"active", Value(true)}})}})}}));
  std::string code;
  try {
    vsdk->three_d_secure_browser_init()->create(vmap({{"account_id", Value(1)}, {"expiry", Value("x")}, {"pan", Value("x")}}), Value::undef());
  } catch (const SdkErrorPtr& err) {
    code = err->code;
  }
  ASSERT_EQ(code, std::string("validate_failed"), "an invalid request fails with validate_failed");
}

static void three_d_secure_browser_init_entity_basic() {
  auto setup = three_d_secure_browser_init_basic_setup(Value::undef());
  std::string mode = setup.live ? "live" : "unit";
  for (const std::string& op : std::vector<std::string>{"create"}) {
    auto sk = is_control_skipped("entityOp", std::string("three_d_secure_browser_init.") + op, mode);
    if (sk.first) { std::cerr << "skip: " << (sk.second.empty()? "sdk-test-control.json" : sk.second) << "\n"; return; }
  }
  auto client = setup.client;
  // CREATE
  auto three_d_secure_browser_init_ref01_ent = client->three_d_secure_browser_init();
  Value three_d_secure_browser_init_ref01_data = Helpers::toMapAny(getp(Struct::getpath(setup.data, {"new", "three_d_secure_browser_init"}), "three_d_secure_browser_init_ref01"));
  if (!three_d_secure_browser_init_ref01_data.is_map()) three_d_secure_browser_init_ref01_data = vmap();
  setp(three_d_secure_browser_init_ref01_data, "account_id", getp(setup.idmap, "account01"));
  {
    Value three_d_secure_browser_init_ref01_data_result = three_d_secure_browser_init_ref01_ent->create(Struct::clone(three_d_secure_browser_init_ref01_data), Value::undef())->data();
    three_d_secure_browser_init_ref01_data = Helpers::toMapAny(three_d_secure_browser_init_ref01_data_result);
    if (!three_d_secure_browser_init_ref01_data.is_map()) three_d_secure_browser_init_ref01_data = vmap();
    ASSERT_TRUE(three_d_secure_browser_init_ref01_data.is_map(), "expected create result to be a map");
  }

}

int main() {
  T_RUN(three_d_secure_browser_init_entity_instance);
  T_RUN(three_d_secure_browser_init_entity_validate);
  T_RUN(three_d_secure_browser_init_entity_basic);
  return sdktest::summary("three_d_secure_browser_init_entity_test");
}
