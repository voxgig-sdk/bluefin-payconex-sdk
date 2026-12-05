// Generated basic-flow test for the account entity (model-driven,
// unit mode; mirrors the rust/go TestEntity generator).

#include "runner_support.hpp"

using namespace sdk;
using namespace sdk::rs;

struct AccountSetup {
  std::shared_ptr<BluefinPayconexSDK> client;
  Value data;
  Value idmap;
  Value env;
  bool live = false;
  bool synthetic_only = false;
  long long now = 0;
};

static AccountSetup account_basic_setup(const Value& extra) {
  load_env_local();

  std::string entity_data_file = "../.sdk/test/entity/account/AccountTestData.json";
  Value entity_data = vs::parse_json(read_file(entity_data_file));

  Value options = vmap({{"entity", getp(entity_data, "existing")}});
  auto client = BluefinPayconexSDK::testSDK(options, extra);

  // idmap via transform (upper-cased id name synthetics), matching the donors.
  Value idmap = Struct::transform(
      vlist({Value("account01"), Value("account02"), Value("account03")}),
      vmap({{"`$PACK`", vlist({
        Value(""),
        vmap({
          {"`$KEY`", Value("`$COPY`")},
          {"`$VAL`", vlist({Value("`$FORMAT`"), Value("upper"), Value("`$COPY`")})}
        })
      })}}));
  if (!idmap.is_map()) idmap = vmap();

  Value env = env_override(vmap({
    {"BLUEFIN_PAYCONEX_TEST_ACCOUNT_ENTID", idmap},
    {"BLUEFIN_PAYCONEX_TEST_LIVE", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_APIKEY", Value("")},
    {"BLUEFIN_PAYCONEX_SECRET", Value("")}
  }));

  Value idmap_resolved = Helpers::toMapAny(getp(env, "BLUEFIN_PAYCONEX_TEST_ACCOUNT_ENTID"));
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

  AccountSetup s;
  s.client = client;
  s.data = entity_data;
  s.idmap = idmap_resolved;
  s.env = env;
  s.live = live;
  s.synthetic_only = false;
  s.now = now_ms();
  return s;
}

static void account_entity_instance() {
  auto testsdk = BluefinPayconexSDK::testSDK();
  auto ent = testsdk->account();
  ASSERT_EQ(ent->getName(), std::string("account"), "entity name");
}


static void account_entity_basic() {
  auto setup = account_basic_setup(Value::undef());
  std::string mode = setup.live ? "live" : "unit";
  for (const std::string& op : std::vector<std::string>{}) {
    auto sk = is_control_skipped("entityOp", std::string("account.") + op, mode);
    if (sk.first) { std::cerr << "skip: " << (sk.second.empty()? "sdk-test-control.json" : sk.second) << "\n"; return; }
  }
  auto client = setup.client;

  // Bootstrap entity data from existing test data (no create step in flow).
  // Declare _data at FUNCTION scope (later load/update steps reference it);
  // only _data_raw was declared, so the block-local assignment left _data
  // undeclared ("was not declared in this scope").
  Value account_ref01_data_raw = Helpers::toMapAny(Struct::getpath(setup.data, {"existing", "account"}));
  Value account_ref01_data = vmap();
  {
    std::vector<Value> its = Struct::items(account_ref01_data_raw);
    account_ref01_data = its.empty() ? vmap() : Helpers::toMapAny(pair_val(its[0]));
    if (!account_ref01_data.is_map()) account_ref01_data = vmap();
  }
}

int main() {
  T_RUN(account_entity_instance);
  T_RUN(account_entity_basic);
  return sdktest::summary("account_entity_test");
}
