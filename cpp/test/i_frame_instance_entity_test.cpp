// Generated basic-flow test for the i_frame_instance entity (model-driven,
// unit mode; mirrors the rust/go TestEntity generator).

#include "runner_support.hpp"

using namespace sdk;
using namespace sdk::rs;

struct IFrameInstanceSetup {
  std::shared_ptr<BluefinPayconexSDK> client;
  Value data;
  Value idmap;
  Value env;
  bool live = false;
  bool synthetic_only = false;
  long long now = 0;
};

static IFrameInstanceSetup i_frame_instance_basic_setup(const Value& extra) {
  load_env_local();

  std::string entity_data_file = "../.sdk/test/entity/i_frame_instance/IFrameInstanceTestData.json";
  Value entity_data = vs::parse_json(read_file(entity_data_file));

  Value options = vmap({{"entity", getp(entity_data, "existing")}});
  auto client = BluefinPayconexSDK::testSDK(options, extra);

  // idmap via transform (upper-cased id name synthetics), matching the donors.
  Value idmap = Struct::transform(
      vlist({Value("i_frame_instance01"), Value("i_frame_instance02"), Value("i_frame_instance03"), Value("payment_iframe01"), Value("payment_iframe02"), Value("payment_iframe03"), Value("account01")}),
      vmap({{"`$PACK`", vlist({
        Value(""),
        vmap({
          {"`$KEY`", Value("`$COPY`")},
          {"`$VAL`", vlist({Value("`$FORMAT`"), Value("upper"), Value("`$COPY`")})}
        })
      })}}));
  if (!idmap.is_map()) idmap = vmap();

  Value env = env_override(vmap({
    {"BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID", idmap},
    {"BLUEFIN_PAYCONEX_TEST_LIVE", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value("FALSE")}
  }));

  Value idmap_resolved = Helpers::toMapAny(getp(env, "BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID"));
  if (!idmap_resolved.is_map()) idmap_resolved = idmap;

  bool live = getp(env, "BLUEFIN_PAYCONEX_TEST_LIVE") == Value("TRUE");

  IFrameInstanceSetup s;
  s.client = client;
  s.data = entity_data;
  s.idmap = idmap_resolved;
  s.env = env;
  s.live = live;
  s.synthetic_only = false;
  s.now = now_ms();
  return s;
}

static void i_frame_instance_entity_instance() {
  auto testsdk = BluefinPayconexSDK::testSDK();
  auto ent = testsdk->i_frame_instance();
  ASSERT_EQ(ent->getName(), std::string("i_frame_instance"), "entity name");
}


static bool i_frame_instance_has_feature(const std::string& name) {
  Value fm = Helpers::toMapAny(getp(sharedConfig(), "feature"));
  return fm.is_map() && !getp(fm, name).is_undef();
}

static void i_frame_instance_entity_validate() {
  if (!i_frame_instance_has_feature("validate")) {
    std::cerr << "skip: feature not present in this SDK: validate\n";
    return;
  }
  auto vsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"feature",
      vmap({{"validate", vmap({{"active", Value(true)}})}})}}));
  std::string code;
  try {
    vsdk->i_frame_instance()->load(vmap({{"account_id", Value(1)}, {"id", Value("x")}, {"payment_iframe_id", Value("x")}}), Value::undef());
  } catch (const SdkErrorPtr& err) {
    code = err->code;
  }
  ASSERT_EQ(code, std::string("validate_failed"), "an invalid request fails with validate_failed");
}

static void i_frame_instance_entity_basic() {
  auto setup = i_frame_instance_basic_setup(Value::undef());
  std::string mode = setup.live ? "live" : "unit";
  for (const std::string& op : std::vector<std::string>{"load"}) {
    auto sk = is_control_skipped("entityOp", std::string("i_frame_instance.") + op, mode);
    if (sk.first) { std::cerr << "skip: " << (sk.second.empty()? "sdk-test-control.json" : sk.second) << "\n"; return; }
  }
  auto client = setup.client;

  // Bootstrap entity data from existing test data (no create step in flow).
  // Declare _data at FUNCTION scope (later load/update steps reference it);
  // only _data_raw was declared, so the block-local assignment left _data
  // undeclared ("was not declared in this scope").
  Value i_frame_instance_ref01_data_raw = Helpers::toMapAny(Struct::getpath(setup.data, {"existing", "i_frame_instance"}));
  Value i_frame_instance_ref01_data = vmap();
  {
    std::vector<Value> its = Struct::items(i_frame_instance_ref01_data_raw);
    i_frame_instance_ref01_data = its.empty() ? vmap() : Helpers::toMapAny(pair_val(its[0]));
    if (!i_frame_instance_ref01_data.is_map()) i_frame_instance_ref01_data = vmap();
  }
  // LOAD
  auto i_frame_instance_ref01_ent = client->i_frame_instance();
  Value i_frame_instance_ref01_match_dt0 = vmap({{"id", getp(i_frame_instance_ref01_data, "id")}});
  {
    Value parent_id = getp(setup.idmap, "account_id");
    if (parent_id.is_undef() || parent_id.is_null()) parent_id = getp(setup.idmap, "account01");
    setp(i_frame_instance_ref01_match_dt0, "account_id", parent_id);
  }
  {
    Value parent_id = getp(setup.idmap, "payment_iframe_id");
    if (parent_id.is_undef() || parent_id.is_null()) parent_id = getp(setup.idmap, "payment_iframe01");
    setp(i_frame_instance_ref01_match_dt0, "payment_iframe_id", parent_id);
  }
  Value i_frame_instance_ref01_data_dt0_loaded = i_frame_instance_ref01_ent->load(Struct::clone(i_frame_instance_ref01_match_dt0), Value::undef())->data();
  Value i_frame_instance_ref01_data_dt0_load_result = Helpers::toMapAny(i_frame_instance_ref01_data_dt0_loaded);
  ASSERT_TRUE(i_frame_instance_ref01_data_dt0_load_result.is_map(), "expected load result to be a map");
  ASSERT_EQ_VAL(getp(i_frame_instance_ref01_data_dt0_load_result, "id"), getp(i_frame_instance_ref01_data, "id"), "expected load result id to match");

}

int main() {
  T_RUN(i_frame_instance_entity_instance);
  T_RUN(i_frame_instance_entity_validate);
  T_RUN(i_frame_instance_entity_basic);
  return sdktest::summary("i_frame_instance_entity_test");
}
