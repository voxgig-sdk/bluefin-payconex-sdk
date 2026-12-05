// Generated basic-flow test for the iframe_instance entity (model-driven,
// unit mode; mirrors the rust/go TestEntity generator).

#include "runner_support.hpp"

using namespace sdk;
using namespace sdk::rs;

struct IframeInstanceSetup {
  std::shared_ptr<BluefinPayconexSDK> client;
  Value data;
  Value idmap;
  Value env;
  bool live = false;
  bool synthetic_only = false;
  long long now = 0;
};

static IframeInstanceSetup iframe_instance_basic_setup(const Value& extra) {
  load_env_local();

  std::string entity_data_file = "../.sdk/test/entity/iframe_instance/IframeInstanceTestData.json";
  Value entity_data = vs::parse_json(read_file(entity_data_file));

  Value options = vmap({{"entity", getp(entity_data, "existing")}});
  auto client = BluefinPayconexSDK::testSDK(options, extra);

  // idmap via transform (upper-cased id name synthetics), matching the donors.
  Value idmap = Struct::transform(
      vlist({Value("iframe_instance01"), Value("iframe_instance02"), Value("iframe_instance03"), Value("account01"), Value("account02"), Value("account03"), Value("payment_iframe01")}),
      vmap({{"`$PACK`", vlist({
        Value(""),
        vmap({
          {"`$KEY`", Value("`$COPY`")},
          {"`$VAL`", vlist({Value("`$FORMAT`"), Value("upper"), Value("`$COPY`")})}
        })
      })}}));
  if (!idmap.is_map()) idmap = vmap();

  Value env = env_override(vmap({
    {"BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID", idmap},
    {"BLUEFIN_PAYCONEX_TEST_LIVE", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_APIKEY", Value("")},
    {"BLUEFIN_PAYCONEX_SECRET", Value("")}
  }));

  Value idmap_resolved = Helpers::toMapAny(getp(env, "BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID"));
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

  IframeInstanceSetup s;
  s.client = client;
  s.data = entity_data;
  s.idmap = idmap_resolved;
  s.env = env;
  s.live = live;
  s.synthetic_only = false;
  s.now = now_ms();
  return s;
}

static void iframe_instance_entity_instance() {
  auto testsdk = BluefinPayconexSDK::testSDK();
  auto ent = testsdk->iframe_instance();
  ASSERT_EQ(ent->getName(), std::string("iframe_instance"), "entity name");
}


static bool iframe_instance_has_feature(const std::string& name) {
  Value fm = Helpers::toMapAny(getp(sharedConfig(), "feature"));
  return fm.is_map() && !getp(fm, name).is_undef();
}

static void iframe_instance_entity_validate() {
  if (!iframe_instance_has_feature("validate")) {
    std::cerr << "skip: feature not present in this SDK: validate\n";
    return;
  }
  auto vsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"feature",
      vmap({{"validate", vmap({{"active", Value(true)}})}})}}));
  std::string code;
  try {
    vsdk->iframe_instance()->load(vmap({{"account_id", Value(1)}, {"id", Value("x")}, {"payment_iframe_id", Value("x")}}), Value::undef());
  } catch (const SdkErrorPtr& err) {
    code = err->code;
  }
  ASSERT_EQ(code, std::string("validate_failed"), "an invalid request fails with validate_failed");
}

static void iframe_instance_entity_create_route() {
  auto rsdk = BluefinPayconexSDK::testSDK(Value::undef(), Value::undef());
  auto onent = rsdk->iframe_instance(vmap({{"account_id", Value("route101")}, {"payment_iframe_id", Value("route102")}}));
  ASSERT_TRUE(onent.get() == onent->create(vmap(), Value::undef()).get(),
      "create takes its route parameters from the entity");
  auto indata = rsdk->iframe_instance();
  ASSERT_TRUE(indata.get() == indata->create(vmap({{"account_id", Value("route101")}, {"payment_iframe_id", Value("route102")}}), Value::undef()).get(),
      "create takes its route parameters from the data");
  auto dsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"params", vmap({{"account_id", Value("route101")}, {"payment_iframe_id", Value("route102")}})}}));
  auto byopt = dsdk->iframe_instance();
  ASSERT_TRUE(byopt.get() == byopt->create(vmap(), Value::undef()).get(),
      "create takes its route parameters from the params option");
}

static void iframe_instance_entity_direct_route() {
  auto xsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"params", vmap({{"account_id", Value("route101")}, {"payment_iframe_id", Value("route102")}})}}));
  std::string url;
  try {
    url = getp(xsdk->prepare(vmap({{"path", Value("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init")}, {"method", Value("GET")}})), "url")
      .as_string();
  } catch (const std::exception& err) {
    url = err.what();
  }
  ASSERT_TRUE(std::string::npos != url.find("route101") && std::string::npos != url.find("route102"), "direct takes its route parameters from the params option");
}

static void iframe_instance_entity_basic() {
  auto setup = iframe_instance_basic_setup(Value::undef());
  std::string mode = setup.live ? "live" : "unit";
  for (const std::string& op : std::vector<std::string>{"create", "load"}) {
    auto sk = is_control_skipped("entityOp", std::string("iframe_instance.") + op, mode);
    if (sk.first) { std::cerr << "skip: " << (sk.second.empty()? "sdk-test-control.json" : sk.second) << "\n"; return; }
  }
  auto client = setup.client;
  // CREATE
  auto iframe_instance_ref01_ent = client->iframe_instance();
  Value iframe_instance_ref01_data = Helpers::toMapAny(getp(Struct::getpath(setup.data, {"new", "iframe_instance"}), "iframe_instance_ref01"));
  if (!iframe_instance_ref01_data.is_map()) iframe_instance_ref01_data = vmap();
  setp(iframe_instance_ref01_data, "account_id", getp(setup.idmap, "account01"));
  setp(iframe_instance_ref01_data, "payment_iframe_id", getp(setup.idmap, "payment_iframe01"));
  {
    Value iframe_instance_ref01_data_result = iframe_instance_ref01_ent->create(Struct::clone(iframe_instance_ref01_data), Value::undef())->data();
    iframe_instance_ref01_data = Helpers::toMapAny(iframe_instance_ref01_data_result);
    if (!iframe_instance_ref01_data.is_map()) iframe_instance_ref01_data = vmap();
    ASSERT_TRUE(iframe_instance_ref01_data.is_map(), "expected create result to be a map");
    ASSERT_TRUE(!getp(iframe_instance_ref01_data, "id").is_undef(), "expected created entity to have an id");
  }

  // LOAD
  Value iframe_instance_ref01_match_dt0 = vmap({{"id", getp(iframe_instance_ref01_data, "id")}});
  {
    Value parent_id = getp(setup.idmap, "account_id");
    if (parent_id.is_undef() || parent_id.is_null()) parent_id = getp(setup.idmap, "account01");
    setp(iframe_instance_ref01_match_dt0, "account_id", parent_id);
  }
  {
    Value parent_id = getp(setup.idmap, "payment_iframe_id");
    if (parent_id.is_undef() || parent_id.is_null()) parent_id = getp(setup.idmap, "payment_iframe01");
    setp(iframe_instance_ref01_match_dt0, "payment_iframe_id", parent_id);
  }
  Value iframe_instance_ref01_data_dt0_loaded = iframe_instance_ref01_ent->load(Struct::clone(iframe_instance_ref01_match_dt0), Value::undef())->data();
  Value iframe_instance_ref01_data_dt0_load_result = Helpers::toMapAny(iframe_instance_ref01_data_dt0_loaded);
  ASSERT_TRUE(iframe_instance_ref01_data_dt0_load_result.is_map(), "expected load result to be a map");
  ASSERT_EQ_VAL(getp(iframe_instance_ref01_data_dt0_load_result, "id"), getp(iframe_instance_ref01_data, "id"), "expected load result id to match");

}

int main() {
  T_RUN(iframe_instance_entity_instance);
  T_RUN(iframe_instance_entity_validate);
  T_RUN(iframe_instance_entity_create_route);
  T_RUN(iframe_instance_entity_direct_route);
  T_RUN(iframe_instance_entity_basic);
  return sdktest::summary("iframe_instance_entity_test");
}
