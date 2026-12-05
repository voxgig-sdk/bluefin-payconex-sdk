// Generated basic-flow test for the api_key_scope entity (model-driven,
// unit mode; mirrors the rust/go TestEntity generator).

#include "runner_support.hpp"

using namespace sdk;
using namespace sdk::rs;

struct ApiKeyScopeSetup {
  std::shared_ptr<BluefinPayconexSDK> client;
  Value data;
  Value idmap;
  Value env;
  bool live = false;
  bool synthetic_only = false;
  long long now = 0;
};

static ApiKeyScopeSetup api_key_scope_basic_setup(const Value& extra) {
  load_env_local();

  std::string entity_data_file = "../.sdk/test/entity/api_key_scope/ApiKeyScopeTestData.json";
  Value entity_data = vs::parse_json(read_file(entity_data_file));

  Value options = vmap({{"entity", getp(entity_data, "existing")}});
  auto client = BluefinPayconexSDK::testSDK(options, extra);

  // idmap via transform (upper-cased id name synthetics), matching the donors.
  Value idmap = Struct::transform(
      vlist({Value("api_key_scope01"), Value("api_key_scope02"), Value("api_key_scope03")}),
      vmap({{"`$PACK`", vlist({
        Value(""),
        vmap({
          {"`$KEY`", Value("`$COPY`")},
          {"`$VAL`", vlist({Value("`$FORMAT`"), Value("upper"), Value("`$COPY`")})}
        })
      })}}));
  if (!idmap.is_map()) idmap = vmap();

  Value env = env_override(vmap({
    {"BLUEFIN_PAYCONEX_TEST_API_KEY_SCOPE_ENTID", idmap},
    {"BLUEFIN_PAYCONEX_TEST_LIVE", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value("FALSE")},
    {"BLUEFIN_PAYCONEX_APIKEY", Value("")},
    {"BLUEFIN_PAYCONEX_SECRET", Value("")}
  }));

  Value idmap_resolved = Helpers::toMapAny(getp(env, "BLUEFIN_PAYCONEX_TEST_API_KEY_SCOPE_ENTID"));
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

  ApiKeyScopeSetup s;
  s.client = client;
  s.data = entity_data;
  s.idmap = idmap_resolved;
  s.env = env;
  s.live = live;
  s.synthetic_only = false;
  s.now = now_ms();
  return s;
}

static void api_key_scope_entity_instance() {
  auto testsdk = BluefinPayconexSDK::testSDK();
  auto ent = testsdk->api_key_scope();
  ASSERT_EQ(ent->getName(), std::string("api_key_scope"), "entity name");
}


static void api_key_scope_entity_stream() {
  // stream() runs the list op through the full pipeline and returns the
  // result items. Seed two entities via test mode; with the streaming feature
  // active it yields the feature's incremental items, else it falls back to
  // the materialised items — either way every item is yielded.
  Value seed = vmap({{"entity", vmap({{"api_key_scope", vmap({
      {"strm01", vmap({{"id", Value("strm01")}})},
      {"strm02", vmap({{"id", Value("strm02")}})}})}})}});
  Value fm = Helpers::toMapAny(getp(sharedConfig(), "feature"));
  if (fm.is_map() && !getp(fm, "streaming").is_undef()) {
    Value sdkopts = vmap({{"feature",
        vmap({{"streaming", vmap({{"active", Value(true)}})}})}});

    auto strsdk = BluefinPayconexSDK::testSDK(seed, sdkopts);
    auto se = strsdk->api_key_scope();
    std::vector<Value> items = se->stream("list", Value::undef(), Value::undef());
    ASSERT_EQ((int)items.size(), 2, "stream yields both seeded items");
  }

  auto plainsdk = BluefinPayconexSDK::testSDK(seed, Value::undef());
  auto pe = plainsdk->api_key_scope();
  std::vector<Value> pitems = pe->stream("list", Value::undef(), Value::undef());
  ASSERT_EQ((int)pitems.size(), 2, "fallback stream yields both items");
}

static bool api_key_scope_has_feature(const std::string& name) {
  Value fm = Helpers::toMapAny(getp(sharedConfig(), "feature"));
  return fm.is_map() && !getp(fm, name).is_undef();
}

class ApiKeyScopeFailHook : public BaseFeature {
public:
  int unexpected = 0;
  ApiKeyScopeFailHook() : BaseFeature("failhook", "0.0.1", true) {}
  void preSpec(CtxPtr ctx) override {
    throw std::runtime_error("api_key_scope hook failed");
  }
  void preUnexpected(CtxPtr ctx) override {
    unexpected++;
  }
};

static void api_key_scope_entity_stream_error() {
  Value offline = vmap({{"net", vmap({{"offline", Value(true)}})}});
  std::string msg;
  try {
    BluefinPayconexSDK::testSDK(offline, Value::undef())->api_key_scope()
        ->stream("list", Value::undef(), Value::undef());
  } catch (const SdkErrorPtr& err) {
    msg = err->getMessage();
  }
  ASSERT_TRUE(msg.find("offline") != std::string::npos,
      "stream: a failed operation fails the stream");

  bool raised = false;
  try {
    BluefinPayconexSDK::testSDK(offline, Value::undef())->api_key_scope()
        ->stream("list", Value::undef(), vmap({{"ctrl", vmap({{"throw", Value(false)}})}}));
  } catch (const SdkErrorPtr&) {
    raised = true;
  }
  ASSERT_FALSE(raised, "stream: under throw false a failed stream ends");

  if (api_key_scope_has_feature("rbac")) {
    std::string code;
    try {
      BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"feature", vmap({{"rbac",
          vmap({{"active", Value(true)}, {"deny", Value(true)}})}})}}))->api_key_scope()
          ->stream("list", Value::undef(), Value::undef());
    } catch (const SdkErrorPtr& err) {
      code = err->code;
    }
    ASSERT_EQ(code, std::string("rbac_denied"), "stream: a denied operation fails the stream");
  }
}

static void api_key_scope_entity_stream_ctrl() {
  Value explain = vmap();
  Value ctrl = vmap({{"explain", explain}});
  BluefinPayconexSDK::testSDK()->api_key_scope()->stream("list", Value::undef(), vmap({{"ctrl", ctrl}}));
  ASSERT_TRUE(getp(ctrl, "stream").is_undef(), "stream: the caller's ctrl gains no key");
  ASSERT_TRUE(!explain.as_map()->empty(), "stream: the caller's explain record is filled");
}

static void api_key_scope_entity_unexpected() {
  auto hook = std::make_shared<ApiKeyScopeFailHook>();
  auto client = BluefinPayconexSDK::testSDK();
  client->getRootCtx()->utility->featureAdd(client->getRootCtx(), hook);

  std::string msg;
  try {
    client->api_key_scope()->list(Value::undef(), Value::undef());
  } catch (const SdkErrorPtr& err) {
    msg = err->getMessage();
  }
  ASSERT_TRUE(msg.find("hook failed") != std::string::npos, "a throwing hook fails the operation");
  ASSERT_TRUE(0 < hook->unexpected, "a throwing hook fires PreUnexpected");

  int fired = hook->unexpected;
  client->api_key_scope()->list(Value::undef(), vmap({{"throw", Value(false)}}));
  ASSERT_TRUE(fired < hook->unexpected, "under throw false PreUnexpected fires too");
}

static void api_key_scope_entity_validate() {
  if (!api_key_scope_has_feature("validate")) {
    std::cerr << "skip: feature not present in this SDK: validate\n";
    return;
  }
  auto vsdk = BluefinPayconexSDK::testSDK(Value::undef(), vmap({{"feature",
      vmap({{"validate", vmap({{"active", Value(true)}})}})}}));
  std::string code;
  try {
    vsdk->api_key_scope()->list(vmap({{"category", Value(1)}}), Value::undef());
  } catch (const SdkErrorPtr& err) {
    code = err->code;
  }
  ASSERT_EQ(code, std::string("validate_failed"), "an invalid request fails with validate_failed");
}

static void api_key_scope_entity_basic() {
  auto setup = api_key_scope_basic_setup(Value::undef());
  std::string mode = setup.live ? "live" : "unit";
  for (const std::string& op : std::vector<std::string>{"list"}) {
    auto sk = is_control_skipped("entityOp", std::string("api_key_scope.") + op, mode);
    if (sk.first) { std::cerr << "skip: " << (sk.second.empty()? "sdk-test-control.json" : sk.second) << "\n"; return; }
  }
  auto client = setup.client;

  // Bootstrap entity data from existing test data (no create step in flow).
  // Declare _data at FUNCTION scope (later load/update steps reference it);
  // only _data_raw was declared, so the block-local assignment left _data
  // undeclared ("was not declared in this scope").
  Value api_key_scope_ref01_data_raw = Helpers::toMapAny(Struct::getpath(setup.data, {"existing", "api_key_scope"}));
  Value api_key_scope_ref01_data = vmap();
  {
    std::vector<Value> its = Struct::items(api_key_scope_ref01_data_raw);
    api_key_scope_ref01_data = its.empty() ? vmap() : Helpers::toMapAny(pair_val(its[0]));
    if (!api_key_scope_ref01_data.is_map()) api_key_scope_ref01_data = vmap();
  }
  // LIST
  auto api_key_scope_ref01_ent = client->api_key_scope();
  Value api_key_scope_ref01_match = vmap();
  auto api_key_scope_ref01_list_ents = api_key_scope_ref01_ent->list(Struct::clone(api_key_scope_ref01_match), Value::undef());
  // list resolves to one ENTITY per record; the flow asserts on the records.
  Value api_key_scope_ref01_list = vlist();
  for (const auto& e : api_key_scope_ref01_list_ents) { api_key_scope_ref01_list.as_list()->push_back(e->data()); }
  ASSERT_TRUE(api_key_scope_ref01_list.is_list(), "expected list result to be an array");

}

int main() {
  T_RUN(api_key_scope_entity_instance);
  T_RUN(api_key_scope_entity_stream);
  T_RUN(api_key_scope_entity_stream_error);
  T_RUN(api_key_scope_entity_stream_ctrl);
  T_RUN(api_key_scope_entity_unexpected);
  T_RUN(api_key_scope_entity_validate);
  T_RUN(api_key_scope_entity_basic);
  return sdktest::summary("api_key_scope_entity_test");
}
