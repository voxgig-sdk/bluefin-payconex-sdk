// Generated basic-flow test for the apple_pay_merchant_detail entity (model-driven,
// unit mode; mirrors the rust/go TestEntity generator).

#include "runner_support.hpp"

using namespace sdk;
using namespace sdk::rs;

struct ApplePayMerchantDetailSetup {
  std::shared_ptr<BluefinPayconexSDK> client;
  Value data;
  Value idmap;
  Value env;
  bool live = false;
  bool synthetic_only = false;
  long long now = 0;
};

static ApplePayMerchantDetailSetup apple_pay_merchant_detail_basic_setup(const Value& extra) {
  load_env_local();

  std::string entity_data_file = "../.sdk/test/entity/apple_pay_merchant_detail/ApplePayMerchantDetailTestData.json";
  Value entity_data = vs::parse_json(read_file(entity_data_file));

  Value options = vmap({{"entity", getp(entity_data, "existing")}});
  auto client = BluefinPayconexSDK::testSDK(options, extra);

  // idmap via transform (upper-cased id name synthetics), matching the donors.
  Value idmap = Struct::transform(
      vlist({Value("apple_pay_merchant_detail01"), Value("apple_pay_merchant_detail02"), Value("apple_pay_merchant_detail03"), Value("account01")}),
      vmap({{"`$PACK`", vlist({
        Value(""),
        vmap({
          {"`$KEY`", Value("`$COPY`")},
          {"`$VAL`", vlist({Value("`$FORMAT`"), Value("upper"), Value("`$COPY`")})}
        })
      })}}));
  if (!idmap.is_map()) idmap = vmap();

  Value env = env_override(vmap({
    {"BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID", idmap},
    {"BLUEFIN_PAYCONEX_TEST_LIVE", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value("FALSE")}
  }));

  Value idmap_resolved = Helpers::toMapAny(getp(env, "BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID"));
  if (!idmap_resolved.is_map()) idmap_resolved = idmap;

  bool live = getp(env, "BLUEFIN_PAYCONEX_TEST_LIVE") == Value("TRUE");

  ApplePayMerchantDetailSetup s;
  s.client = client;
  s.data = entity_data;
  s.idmap = idmap_resolved;
  s.env = env;
  s.live = live;
  s.synthetic_only = false;
  s.now = now_ms();
  return s;
}

static void apple_pay_merchant_detail_entity_instance() {
  auto testsdk = BluefinPayconexSDK::testSDK();
  auto ent = testsdk->apple_pay_merchant_detail();
  ASSERT_EQ(ent->getName(), std::string("apple_pay_merchant_detail"), "entity name");
}


static bool apple_pay_merchant_detail_has_feature(const std::string& name) {
  Value fm = Helpers::toMapAny(getp(sharedConfig(), "feature"));
  return fm.is_map() && !getp(fm, name).is_undef();
}

static void apple_pay_merchant_detail_entity_validate() {
  if (!apple_pay_merchant_detail_has_feature("validate")) {
    std::cerr << "skip: feature not present in this SDK: validate\n";
    return;
  }
  auto vsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"feature",
      vmap({{"validate", vmap({{"active", Value(true)}})}})}}));
  std::string code;
  try {
    vsdk->apple_pay_merchant_detail()->list(vmap({{"account_id", Value("x")}}), Value::undef());
  } catch (const SdkErrorPtr& err) {
    code = err->code;
  }
  ASSERT_EQ(code, std::string("validate_failed"), "an invalid request fails with validate_failed");
}

static void apple_pay_merchant_detail_entity_basic() {
  auto setup = apple_pay_merchant_detail_basic_setup(Value::undef());
  std::string mode = setup.live ? "live" : "unit";
  for (const std::string& op : std::vector<std::string>{"create", "list"}) {
    auto sk = is_control_skipped("entityOp", std::string("apple_pay_merchant_detail.") + op, mode);
    if (sk.first) { std::cerr << "skip: " << (sk.second.empty()? "sdk-test-control.json" : sk.second) << "\n"; return; }
  }
  auto client = setup.client;
  // CREATE
  auto apple_pay_merchant_detail_ref01_ent = client->apple_pay_merchant_detail();
  Value apple_pay_merchant_detail_ref01_data = Helpers::toMapAny(getp(Struct::getpath(setup.data, {"new", "apple_pay_merchant_detail"}), "apple_pay_merchant_detail_ref01"));
  if (!apple_pay_merchant_detail_ref01_data.is_map()) apple_pay_merchant_detail_ref01_data = vmap();
  setp(apple_pay_merchant_detail_ref01_data, "account_id", getp(setup.idmap, "account01"));
  {
    Value apple_pay_merchant_detail_ref01_data_result = apple_pay_merchant_detail_ref01_ent->create(Struct::clone(apple_pay_merchant_detail_ref01_data), Value::undef())->data();
    apple_pay_merchant_detail_ref01_data = Helpers::toMapAny(apple_pay_merchant_detail_ref01_data_result);
    if (!apple_pay_merchant_detail_ref01_data.is_map()) apple_pay_merchant_detail_ref01_data = vmap();
    ASSERT_TRUE(apple_pay_merchant_detail_ref01_data.is_map(), "expected create result to be a map");
  }

  // LIST
  Value apple_pay_merchant_detail_ref01_match = vmap();
  setp(apple_pay_merchant_detail_ref01_match, "account_id", getp(setup.idmap, "account01"));
  auto apple_pay_merchant_detail_ref01_list_ents = apple_pay_merchant_detail_ref01_ent->list(Struct::clone(apple_pay_merchant_detail_ref01_match), Value::undef());
  // list resolves to one ENTITY per record; the flow asserts on the records.
  Value apple_pay_merchant_detail_ref01_list = vlist();
  for (const auto& e : apple_pay_merchant_detail_ref01_list_ents) { apple_pay_merchant_detail_ref01_list.as_list()->push_back(e->data()); }
  ASSERT_TRUE(apple_pay_merchant_detail_ref01_list.is_list(), "expected list result to be an array");
  {
    std::vector<Value> found = Struct::select(entity_list_to_data(apple_pay_merchant_detail_ref01_list), vmap({{"id", getp(apple_pay_merchant_detail_ref01_data, "id")}}));
    ASSERT_TRUE(!found.empty(), "expected to find created entity in list");
  }

}

int main() {
  T_RUN(apple_pay_merchant_detail_entity_instance);
  T_RUN(apple_pay_merchant_detail_entity_validate);
  T_RUN(apple_pay_merchant_detail_entity_basic);
  return sdktest::summary("apple_pay_merchant_detail_entity_test");
}
