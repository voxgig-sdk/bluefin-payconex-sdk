// Generated basic-flow test for the subscription entity (model-driven,
// unit mode; mirrors the rust/go TestEntity generator).

#include "runner_support.hpp"

using namespace sdk;
using namespace sdk::rs;

struct SubscriptionSetup {
  std::shared_ptr<BluefinPayconexSDK> client;
  Value data;
  Value idmap;
  Value env;
  bool live = false;
  bool synthetic_only = false;
  long long now = 0;
};

static SubscriptionSetup subscription_basic_setup(const Value& extra) {
  load_env_local();

  std::string entity_data_file = "../.sdk/test/entity/subscription/SubscriptionTestData.json";
  Value entity_data = vs::parse_json(read_file(entity_data_file));

  Value options = vmap({{"entity", getp(entity_data, "existing")}});
  auto client = BluefinPayconexSDK::testSDK(options, extra);

  // idmap via transform (upper-cased id name synthetics), matching the donors.
  Value idmap = Struct::transform(
      vlist({Value("subscription01"), Value("subscription02"), Value("subscription03"), Value("account01"), Value("account02"), Value("account03")}),
      vmap({{"`$PACK`", vlist({
        Value(""),
        vmap({
          {"`$KEY`", Value("`$COPY`")},
          {"`$VAL`", vlist({Value("`$FORMAT`"), Value("upper"), Value("`$COPY`")})}
        })
      })}}));
  if (!idmap.is_map()) idmap = vmap();

  Value env = env_override(vmap({
    {"BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID", idmap},
    {"BLUEFIN_PAYCONEX_TEST_LIVE", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_APIKEY", Value("")},
    {"BLUEFIN_PAYCONEX_SECRET", Value("")}
  }));

  Value idmap_resolved = Helpers::toMapAny(getp(env, "BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"));
  if (!idmap_resolved.is_map()) idmap_resolved = idmap;

  if (getp(idmap_resolved, "account_id").is_undef()) {
    setp(idmap_resolved, "account_id", getp(idmap_resolved, "account01"));
  }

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

  SubscriptionSetup s;
  s.client = client;
  s.data = entity_data;
  s.idmap = idmap_resolved;
  s.env = env;
  s.live = live;
  s.synthetic_only = false;
  s.now = now_ms();
  return s;
}

static void subscription_entity_instance() {
  auto testsdk = BluefinPayconexSDK::testSDK();
  auto ent = testsdk->subscription();
  ASSERT_EQ(ent->getName(), std::string("subscription"), "entity name");
}


static bool subscription_has_feature(const std::string& name) {
  Value fm = Helpers::toMapAny(getp(sharedConfig(), "feature"));
  return fm.is_map() && !getp(fm, name).is_undef();
}

static void subscription_entity_validate() {
  if (!subscription_has_feature("validate")) {
    std::cerr << "skip: feature not present in this SDK: validate\n";
    return;
  }
  auto vsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"feature",
      vmap({{"validate", vmap({{"active", Value(true)}})}})}}));
  std::string code;
  try {
    vsdk->subscription()->load(vmap({{"account_id", Value(1)}, {"id", Value("x")}}), Value::undef());
  } catch (const SdkErrorPtr& err) {
    code = err->code;
  }
  ASSERT_EQ(code, std::string("validate_failed"), "an invalid request fails with validate_failed");
}

static void subscription_entity_basic() {
  auto setup = subscription_basic_setup(Value::undef());
  std::string mode = setup.live ? "live" : "unit";
  for (const std::string& op : std::vector<std::string>{"update", "load"}) {
    auto sk = is_control_skipped("entityOp", std::string("subscription.") + op, mode);
    if (sk.first) { std::cerr << "skip: " << (sk.second.empty()? "sdk-test-control.json" : sk.second) << "\n"; return; }
  }
  auto client = setup.client;

  // Bootstrap entity data from existing test data (no create step in flow).
  // Declare _data at FUNCTION scope (later load/update steps reference it);
  // only _data_raw was declared, so the block-local assignment left _data
  // undeclared ("was not declared in this scope").
  Value subscription_ref01_data_raw = Helpers::toMapAny(Struct::getpath(setup.data, {"existing", "subscription"}));
  Value subscription_ref01_data = vmap();
  {
    std::vector<Value> its = Struct::items(subscription_ref01_data_raw);
    subscription_ref01_data = its.empty() ? vmap() : Helpers::toMapAny(pair_val(its[0]));
    if (!subscription_ref01_data.is_map()) subscription_ref01_data = vmap();
  }
  // UPDATE
  auto subscription_ref01_ent = client->subscription();
  Value subscription_ref01_data_up0_up = vmap();
  setp(subscription_ref01_data_up0_up, "id", getp(subscription_ref01_data, "id"));
  setp(subscription_ref01_data_up0_up, "account_id", getp(setup.idmap, "account_id"));
  std::string subscription_ref01_data_up0_markval = std::string("Mark01-subscription_ref01_") + std::to_string(setup.now);
  setp(subscription_ref01_data_up0_up, "createdAt", Value(subscription_ref01_data_up0_markval));
  Value subscription_ref01_resdata_up0_result = subscription_ref01_ent->update(Struct::clone(subscription_ref01_data_up0_up), Value::undef())->data();
  Value subscription_ref01_resdata_up0 = Helpers::toMapAny(subscription_ref01_resdata_up0_result);
  if (!subscription_ref01_resdata_up0.is_map()) subscription_ref01_resdata_up0 = vmap();
  ASSERT_TRUE(subscription_ref01_resdata_up0.is_map(), "expected update result to be a map");
  ASSERT_EQ_VAL(getp(subscription_ref01_resdata_up0, "id"), getp(subscription_ref01_data_up0_up, "id"), "expected update result id to match");
  ASSERT_EQ_VAL(getp(subscription_ref01_resdata_up0, "createdAt"), Value(subscription_ref01_data_up0_markval), "expected createdAt to be updated");

  // LOAD
  Value subscription_ref01_match_dt0 = vmap({{"id", getp(subscription_ref01_data, "id")}});
  {
    Value parent_id = getp(setup.idmap, "account_id");
    if (parent_id.is_undef() || parent_id.is_null()) parent_id = getp(setup.idmap, "account01");
    setp(subscription_ref01_match_dt0, "account_id", parent_id);
  }
  Value subscription_ref01_data_dt0_loaded = subscription_ref01_ent->load(Struct::clone(subscription_ref01_match_dt0), Value::undef())->data();
  Value subscription_ref01_data_dt0_load_result = Helpers::toMapAny(subscription_ref01_data_dt0_loaded);
  ASSERT_TRUE(subscription_ref01_data_dt0_load_result.is_map(), "expected load result to be a map");
  ASSERT_EQ_VAL(getp(subscription_ref01_data_dt0_load_result, "id"), getp(subscription_ref01_data, "id"), "expected load result id to match");

}

int main() {
  T_RUN(subscription_entity_instance);
  T_RUN(subscription_entity_validate);
  T_RUN(subscription_entity_basic);
  return sdktest::summary("subscription_entity_test");
}
