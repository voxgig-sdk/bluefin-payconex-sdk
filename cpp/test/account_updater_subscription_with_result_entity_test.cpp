// Generated basic-flow test for the account_updater_subscription_with_result entity (model-driven,
// unit mode; mirrors the rust/go TestEntity generator).

#include "runner_support.hpp"

using namespace sdk;
using namespace sdk::rs;

struct AccountUpdaterSubscriptionWithResultSetup {
  std::shared_ptr<BluefinPayconexSDK> client;
  Value data;
  Value idmap;
  Value env;
  bool live = false;
  bool synthetic_only = false;
  long long now = 0;
};

static AccountUpdaterSubscriptionWithResultSetup account_updater_subscription_with_result_basic_setup(const Value& extra) {
  load_env_local();

  std::string entity_data_file = "../.sdk/test/entity/account_updater_subscription_with_result/AccountUpdaterSubscriptionWithResultTestData.json";
  Value entity_data = vs::parse_json(read_file(entity_data_file));

  Value options = vmap({{"entity", getp(entity_data, "existing")}});
  auto client = BluefinPayconexSDK::testSDK(options, extra);

  // idmap via transform (upper-cased id name synthetics), matching the donors.
  Value idmap = Struct::transform(
      vlist({Value("account_updater_subscription_with_result01"), Value("account_updater_subscription_with_result02"), Value("account_updater_subscription_with_result03"), Value("account01"), Value("account02"), Value("account03"), Value("subscription01"), Value("subscription02"), Value("subscription03")}),
      vmap({{"`$PACK`", vlist({
        Value(""),
        vmap({
          {"`$KEY`", Value("`$COPY`")},
          {"`$VAL`", vlist({Value("`$FORMAT`"), Value("upper"), Value("`$COPY`")})}
        })
      })}}));
  if (!idmap.is_map()) idmap = vmap();

  Value env = env_override(vmap({
    {"BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID", idmap},
    {"BLUEFIN_PAYCONEX_TEST_LIVE", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_APIKEY", Value("")},
    {"BLUEFIN_PAYCONEX_SECRET", Value("")}
  }));

  Value idmap_resolved = Helpers::toMapAny(getp(env, "BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID"));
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

  AccountUpdaterSubscriptionWithResultSetup s;
  s.client = client;
  s.data = entity_data;
  s.idmap = idmap_resolved;
  s.env = env;
  s.live = live;
  s.synthetic_only = false;
  s.now = now_ms();
  return s;
}

static void account_updater_subscription_with_result_entity_instance() {
  auto testsdk = BluefinPayconexSDK::testSDK();
  auto ent = testsdk->account_updater_subscription_with_result();
  ASSERT_EQ(ent->getName(), std::string("account_updater_subscription_with_result"), "entity name");
}


static bool account_updater_subscription_with_result_has_feature(const std::string& name) {
  Value fm = Helpers::toMapAny(getp(sharedConfig(), "feature"));
  return fm.is_map() && !getp(fm, name).is_undef();
}

static void account_updater_subscription_with_result_entity_validate() {
  if (!account_updater_subscription_with_result_has_feature("validate")) {
    std::cerr << "skip: feature not present in this SDK: validate\n";
    return;
  }
  auto vsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"feature",
      vmap({{"validate", vmap({{"active", Value(true)}})}})}}));
  std::string code;
  try {
    vsdk->account_updater_subscription_with_result()->create(vmap({{"account_id", Value(1)}, {"subscription_id", Value("x")}}), Value::undef());
  } catch (const SdkErrorPtr& err) {
    code = err->code;
  }
  ASSERT_EQ(code, std::string("validate_failed"), "an invalid request fails with validate_failed");
}

static void account_updater_subscription_with_result_entity_create_route() {
  auto rsdk = BluefinPayconexSDK::testSDK(Value::undef(), Value::undef());
  auto onent = rsdk->account_updater_subscription_with_result(vmap({{"account_id", Value("route101")}, {"subscription_id", Value("route102")}}));
  ASSERT_TRUE(onent.get() == onent->create(vmap(), Value::undef()).get(),
      "create takes its route parameters from the entity");
  auto indata = rsdk->account_updater_subscription_with_result();
  ASSERT_TRUE(indata.get() == indata->create(vmap({{"account_id", Value("route101")}, {"subscription_id", Value("route102")}}), Value::undef()).get(),
      "create takes its route parameters from the data");
  auto dsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"params", vmap({{"account_id", Value("route101")}, {"subscription_id", Value("route102")}})}}));
  auto byopt = dsdk->account_updater_subscription_with_result();
  ASSERT_TRUE(byopt.get() == byopt->create(vmap(), Value::undef()).get(),
      "create takes its route parameters from the params option");
}

static void account_updater_subscription_with_result_entity_direct_route() {
  auto xsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"params", vmap({{"account_id", Value("route101")}, {"subscription_id", Value("route102")}})}}));
  std::string url;
  try {
    url = getp(xsdk->prepare(vmap({{"path", Value("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan")}, {"method", Value("GET")}})), "url")
      .as_string();
  } catch (const std::exception& err) {
    url = err.what();
  }
  ASSERT_TRUE(std::string::npos != url.find("route101") && std::string::npos != url.find("route102"), "direct takes its route parameters from the params option");
}

static void account_updater_subscription_with_result_entity_basic() {
  auto setup = account_updater_subscription_with_result_basic_setup(Value::undef());
  std::string mode = setup.live ? "live" : "unit";
  for (const std::string& op : std::vector<std::string>{"create"}) {
    auto sk = is_control_skipped("entityOp", std::string("account_updater_subscription_with_result.") + op, mode);
    if (sk.first) { std::cerr << "skip: " << (sk.second.empty()? "sdk-test-control.json" : sk.second) << "\n"; return; }
  }
  auto client = setup.client;
  // CREATE
  auto account_updater_subscription_with_result_ref01_ent = client->account_updater_subscription_with_result();
  Value account_updater_subscription_with_result_ref01_data = Helpers::toMapAny(getp(Struct::getpath(setup.data, {"new", "account_updater_subscription_with_result"}), "account_updater_subscription_with_result_ref01"));
  if (!account_updater_subscription_with_result_ref01_data.is_map()) account_updater_subscription_with_result_ref01_data = vmap();
  setp(account_updater_subscription_with_result_ref01_data, "account_id", getp(setup.idmap, "account01"));
  setp(account_updater_subscription_with_result_ref01_data, "subscription_id", getp(setup.idmap, "subscription01"));
  {
    Value account_updater_subscription_with_result_ref01_data_result = account_updater_subscription_with_result_ref01_ent->create(Struct::clone(account_updater_subscription_with_result_ref01_data), Value::undef())->data();
    account_updater_subscription_with_result_ref01_data = Helpers::toMapAny(account_updater_subscription_with_result_ref01_data_result);
    if (!account_updater_subscription_with_result_ref01_data.is_map()) account_updater_subscription_with_result_ref01_data = vmap();
    ASSERT_TRUE(account_updater_subscription_with_result_ref01_data.is_map(), "expected create result to be a map");
    ASSERT_TRUE(!getp(account_updater_subscription_with_result_ref01_data, "id").is_undef(), "expected created entity to have an id");
  }

}

int main() {
  T_RUN(account_updater_subscription_with_result_entity_instance);
  T_RUN(account_updater_subscription_with_result_entity_validate);
  T_RUN(account_updater_subscription_with_result_entity_create_route);
  T_RUN(account_updater_subscription_with_result_entity_direct_route);
  T_RUN(account_updater_subscription_with_result_entity_basic);
  return sdktest::summary("account_updater_subscription_with_result_entity_test");
}
