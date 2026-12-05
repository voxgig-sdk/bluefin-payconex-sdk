// Generated basic-flow test for the webhook entity (model-driven,
// unit mode; mirrors the rust/go TestEntity generator).

#include "runner_support.hpp"

using namespace sdk;
using namespace sdk::rs;

struct WebhookSetup {
  std::shared_ptr<BluefinPayconexSDK> client;
  Value data;
  Value idmap;
  Value env;
  bool live = false;
  bool synthetic_only = false;
  long long now = 0;
};

static WebhookSetup webhook_basic_setup(const Value& extra) {
  load_env_local();

  std::string entity_data_file = "../.sdk/test/entity/webhook/WebhookTestData.json";
  Value entity_data = vs::parse_json(read_file(entity_data_file));

  Value options = vmap({{"entity", getp(entity_data, "existing")}});
  auto client = BluefinPayconexSDK::testSDK(options, extra);

  // idmap via transform (upper-cased id name synthetics), matching the donors.
  Value idmap = Struct::transform(
      vlist({Value("webhook01"), Value("webhook02"), Value("webhook03"), Value("account01"), Value("account02"), Value("account03")}),
      vmap({{"`$PACK`", vlist({
        Value(""),
        vmap({
          {"`$KEY`", Value("`$COPY`")},
          {"`$VAL`", vlist({Value("`$FORMAT`"), Value("upper"), Value("`$COPY`")})}
        })
      })}}));
  if (!idmap.is_map()) idmap = vmap();

  Value env = env_override(vmap({
    {"BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID", idmap},
    {"BLUEFIN_PAYCONEX_TEST_LIVE", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_APIKEY", Value("")},
    {"BLUEFIN_PAYCONEX_SECRET", Value("")}
  }));

  Value idmap_resolved = Helpers::toMapAny(getp(env, "BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID"));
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

  WebhookSetup s;
  s.client = client;
  s.data = entity_data;
  s.idmap = idmap_resolved;
  s.env = env;
  s.live = live;
  s.synthetic_only = false;
  s.now = now_ms();
  return s;
}

static void webhook_entity_instance() {
  auto testsdk = BluefinPayconexSDK::testSDK();
  auto ent = testsdk->webhook();
  ASSERT_EQ(ent->getName(), std::string("webhook"), "entity name");
}


static bool webhook_has_feature(const std::string& name) {
  Value fm = Helpers::toMapAny(getp(sharedConfig(), "feature"));
  return fm.is_map() && !getp(fm, name).is_undef();
}

static void webhook_entity_validate() {
  if (!webhook_has_feature("validate")) {
    std::cerr << "skip: feature not present in this SDK: validate\n";
    return;
  }
  auto vsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"feature",
      vmap({{"validate", vmap({{"active", Value(true)}})}})}}));
  std::string code;
  try {
    vsdk->webhook()->list(vmap({{"account_id", Value(1)}}), Value::undef());
  } catch (const SdkErrorPtr& err) {
    code = err->code;
  }
  ASSERT_EQ(code, std::string("validate_failed"), "an invalid request fails with validate_failed");
}

static void webhook_entity_create_route() {
  auto rsdk = BluefinPayconexSDK::testSDK(Value::undef(), Value::undef());
  auto onent = rsdk->webhook(vmap({{"account_id", Value("route101")}}));
  ASSERT_TRUE(onent.get() == onent->create(vmap(), Value::undef()).get(),
      "create takes its route parameters from the entity");
  auto indata = rsdk->webhook();
  ASSERT_TRUE(indata.get() == indata->create(vmap({{"account_id", Value("route101")}}), Value::undef()).get(),
      "create takes its route parameters from the data");
  auto dsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"params", vmap({{"account_id", Value("route101")}})}}));
  auto byopt = dsdk->webhook();
  ASSERT_TRUE(byopt.get() == byopt->create(vmap(), Value::undef()).get(),
      "create takes its route parameters from the params option");
}

static void webhook_entity_direct_route() {
  auto xsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"params", vmap({{"account_id", Value("route101")}})}}));
  std::string url;
  try {
    url = getp(xsdk->prepare(vmap({{"path", Value("/api/v4/accounts/{accountId}/webhooks")}, {"method", Value("GET")}})), "url")
      .as_string();
  } catch (const std::exception& err) {
    url = err.what();
  }
  ASSERT_TRUE(std::string::npos != url.find("route101"), "direct takes its route parameters from the params option");
}

static void webhook_entity_basic() {
  auto setup = webhook_basic_setup(Value::undef());
  std::string mode = setup.live ? "live" : "unit";
  for (const std::string& op : std::vector<std::string>{"create", "list", "update", "load", "remove"}) {
    auto sk = is_control_skipped("entityOp", std::string("webhook.") + op, mode);
    if (sk.first) { std::cerr << "skip: " << (sk.second.empty()? "sdk-test-control.json" : sk.second) << "\n"; return; }
  }
  auto client = setup.client;
  // CREATE
  auto webhook_ref01_ent = client->webhook();
  Value webhook_ref01_data = Helpers::toMapAny(getp(Struct::getpath(setup.data, {"new", "webhook"}), "webhook_ref01"));
  if (!webhook_ref01_data.is_map()) webhook_ref01_data = vmap();
  setp(webhook_ref01_data, "account_id", getp(setup.idmap, "account01"));
  {
    Value webhook_ref01_data_result = webhook_ref01_ent->create(Struct::clone(webhook_ref01_data), Value::undef())->data();
    webhook_ref01_data = Helpers::toMapAny(webhook_ref01_data_result);
    if (!webhook_ref01_data.is_map()) webhook_ref01_data = vmap();
    ASSERT_TRUE(webhook_ref01_data.is_map(), "expected create result to be a map");
    ASSERT_TRUE(!getp(webhook_ref01_data, "id").is_undef(), "expected created entity to have an id");
  }

  // LIST
  Value webhook_ref01_match = vmap();
  setp(webhook_ref01_match, "account_id", getp(setup.idmap, "account01"));
  auto webhook_ref01_list_ents = webhook_ref01_ent->list(Struct::clone(webhook_ref01_match), Value::undef());
  // list resolves to one ENTITY per record; the flow asserts on the records.
  Value webhook_ref01_list = vlist();
  for (const auto& e : webhook_ref01_list_ents) { webhook_ref01_list.as_list()->push_back(e->data()); }
  ASSERT_TRUE(webhook_ref01_list.is_list(), "expected list result to be an array");
  {
    std::vector<Value> found = Struct::select(entity_list_to_data(webhook_ref01_list), vmap({{"id", getp(webhook_ref01_data, "id")}}));
    ASSERT_TRUE(!found.empty(), "expected to find created entity in list");
  }

  // UPDATE
  Value webhook_ref01_data_up0_up = vmap();
  setp(webhook_ref01_data_up0_up, "id", getp(webhook_ref01_data, "id"));
  setp(webhook_ref01_data_up0_up, "account_id", getp(setup.idmap, "account_id"));
  std::string webhook_ref01_data_up0_markval = std::string("Mark01-webhook_ref01_") + std::to_string(setup.now);
  setp(webhook_ref01_data_up0_up, "event", Value(webhook_ref01_data_up0_markval));
  Value webhook_ref01_resdata_up0_result = webhook_ref01_ent->update(Struct::clone(webhook_ref01_data_up0_up), Value::undef())->data();
  Value webhook_ref01_resdata_up0 = Helpers::toMapAny(webhook_ref01_resdata_up0_result);
  if (!webhook_ref01_resdata_up0.is_map()) webhook_ref01_resdata_up0 = vmap();
  ASSERT_TRUE(webhook_ref01_resdata_up0.is_map(), "expected update result to be a map");
  ASSERT_EQ_VAL(getp(webhook_ref01_resdata_up0, "id"), getp(webhook_ref01_data_up0_up, "id"), "expected update result id to match");
  ASSERT_EQ_VAL(getp(webhook_ref01_resdata_up0, "event"), Value(webhook_ref01_data_up0_markval), "expected event to be updated");

  // LOAD
  Value webhook_ref01_match_dt0 = vmap({{"id", getp(webhook_ref01_data, "id")}});
  {
    Value parent_id = getp(setup.idmap, "account_id");
    if (parent_id.is_undef() || parent_id.is_null()) parent_id = getp(setup.idmap, "account01");
    setp(webhook_ref01_match_dt0, "account_id", parent_id);
  }
  Value webhook_ref01_data_dt0_loaded = webhook_ref01_ent->load(Struct::clone(webhook_ref01_match_dt0), Value::undef())->data();
  Value webhook_ref01_data_dt0_load_result = Helpers::toMapAny(webhook_ref01_data_dt0_loaded);
  ASSERT_TRUE(webhook_ref01_data_dt0_load_result.is_map(), "expected load result to be a map");
  ASSERT_EQ_VAL(getp(webhook_ref01_data_dt0_load_result, "id"), getp(webhook_ref01_data, "id"), "expected load result id to match");

  // REMOVE
  {
    Value webhook_ref01_match_rm0 = vmap({{"id", getp(webhook_ref01_data, "id")}});
    {
      Value parent_id = getp(setup.idmap, "account_id");
      if (parent_id.is_undef() || parent_id.is_null()) parent_id = getp(setup.idmap, "account01");
      setp(webhook_ref01_match_rm0, "account_id", parent_id);
    }
    webhook_ref01_ent->remove(Struct::clone(webhook_ref01_match_rm0), Value::undef());
  }

  // LIST
  Value webhook_ref01_match_rt0 = vmap();
  setp(webhook_ref01_match_rt0, "account_id", getp(setup.idmap, "account01"));
  auto webhook_ref01_list_rt0_ents = webhook_ref01_ent->list(Struct::clone(webhook_ref01_match_rt0), Value::undef());
  // list resolves to one ENTITY per record; the flow asserts on the records.
  Value webhook_ref01_list_rt0 = vlist();
  for (const auto& e : webhook_ref01_list_rt0_ents) { webhook_ref01_list_rt0.as_list()->push_back(e->data()); }
  ASSERT_TRUE(webhook_ref01_list_rt0.is_list(), "expected list result to be an array");
  {
    std::vector<Value> found = Struct::select(entity_list_to_data(webhook_ref01_list_rt0), vmap({{"id", getp(webhook_ref01_data, "id")}}));
    ASSERT_TRUE(found.empty(), "expected removed entity to not be in list");
  }

}

int main() {
  T_RUN(webhook_entity_instance);
  T_RUN(webhook_entity_validate);
  T_RUN(webhook_entity_create_route);
  T_RUN(webhook_entity_direct_route);
  T_RUN(webhook_entity_basic);
  return sdktest::summary("webhook_entity_test");
}
