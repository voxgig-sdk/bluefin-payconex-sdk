// Generated direct-call tests for the apple_pay_merchant_detail entity (unit mode;
// a mock system.fetch records calls). Mirrors the rust/go TestDirect.

#include "runner_support.hpp"

using namespace sdk;
using namespace sdk::rs;

struct ApplePayMerchantDetailDirectSetup {
  std::shared_ptr<BluefinPayconexSDK> client;
  Value calls;
  bool live = false;
  std::string body;
};

static ApplePayMerchantDetailDirectSetup apple_pay_merchant_detail_direct_setup(const Value& mockres) {
  Value calls = vlist();
  Value cshared = calls;
  Value data = is_nullish(mockres) ? vmap({{"id", Value("direct01")}}) : mockres;
  std::string body = Struct::jsonify(data);

  vs::Injector mock_fetch = [cshared, data, body](vs::Injection&, const Value& args, const std::string&, const Value&) -> Value {
    Value url = vs::getelem(args, Value(int64_t(0)));
    Value init = vs::getelem(args, Value(int64_t(1)));
    cshared.as_list()->push_back(vmap({{"url", url}, {"init", init}}));
    Value out = vmap();
    map_put(out, "status", Value(200));
    map_put(out, "statusText", Value("OK"));
    map_put(out, "headers", vmap());
    map_put(out, "json", json_thunk(data));
    map_put(out, "body", Value(body));
    return out;
  };

  Value opts = vmap({
    {"auth", Value(nullptr)},
    {"base", Value("http://localhost:8080")},
    {"system", vmap({{"fetch", Value(mock_fetch)}})}
  });
  auto client = std::make_shared<BluefinPayconexSDK>(opts);

  ApplePayMerchantDetailDirectSetup s;
  s.client = client;
  s.calls = calls;
  s.live = false;
  s.body = body;
  return s;
}

static void apple_pay_merchant_detail_direct_load() {
  auto setup = apple_pay_merchant_detail_direct_setup(vmap({{"id", Value("direct01")}}));
  auto sk = is_control_skipped("direct", "direct-load-apple_pay_merchant_detail", "unit");
  if (sk.first) { std::cerr << "skip\n"; return; }
  auto client = setup.client;

  Value params = vmap();
  setp(params, "account_id", Value("direct01"));

  Value result = client->direct(vmap({
    {"path", Value("api/v4/accounts/{account_id}/applePay/enrollment")},
    {"method", Value("GET")},
    {"params", params}
  }));

  ASSERT_EQ_VAL(getp(result, "ok"), Value(true), "expected ok true");
  ASSERT_EQ(Helpers::toInt(getp(result, "status")), 200, "expected status 200");
  ASSERT_TRUE(!getp(result, "data").is_undef(), "expected data to be non-nil");
  {
    Value data = getp(result, "data");
    if (data.is_map()) {
      ASSERT_EQ_VAL(getp(data, "id"), Value("direct01"), "expected data.id to be direct01");
    }
    ASSERT_EQ_VAL(getp(result, "text"), Value(setup.body), "expected text to be the body sent");
    ASSERT_EQ((int)setup.calls.as_list()->size(), 1, "expected 1 call");
    Value call = (*setup.calls.as_list())[0];
    ASSERT_EQ_VAL(getp(getp(call, "init"), "method"), Value("GET"), "expected method GET");
    ASSERT_EQ_VAL(getp(getp(getp(call, "init"), "headers"), "accept"), Value("application/json"),
      "expected accept application/json");
    std::string url = as_str(getp(call, "url"));
    ASSERT_TRUE(url.find("direct01") != std::string::npos, "expected url to contain direct01");
  }
}

int main() {
  T_RUN(apple_pay_merchant_detail_direct_load);
  return sdktest::summary("apple_pay_merchant_detail_direct_test");
}
