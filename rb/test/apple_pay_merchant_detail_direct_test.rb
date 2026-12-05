# ApplePayMerchantDetail direct test

require "minitest/autorun"
require "json"
require_relative "../BluefinPayconex_sdk"
require_relative "runner"

class ApplePayMerchantDetailDirectTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def live_ok(result)
    status = Helpers.to_int(result["status"])
    result["err"].nil? && result["ok"] && status >= 200 && status < 300
  end

  def test_direct_load_apple_pay_merchant_detail
    setup = apple_pay_merchant_detail_direct_setup({ "id" => "direct01" })
    _should_skip, _reason = Runner.is_control_skipped("direct", "direct-load-apple_pay_merchant_detail", setup[:live] ? "live" : "unit")
    if _should_skip
      skip(_reason || "skipped via sdk-test-control.json")
      return
    end
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE" && setup[:idmap]["account01"].nil?
      puts "LIVE STEP {\"id\":\"direct-load-apple_pay_merchant_detail\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives\"}"
      skip("Live coverage incomplete: direct-load-apple_pay_merchant_detail excluded (GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives)")
    end
    if setup[:live]
      ["account01"].each do |_live_key|
        if setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live test blocked: needs #{_live_key} via BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID")
        end
      end
    end
    Runner.live_pace if setup[:live]
    client = setup[:client]

    params = {}
    query = {}
    if setup[:live]
      params["account_id"] = setup[:idmap]["account01"]
    else
      params["account_id"] = "direct01"
    end

    result = client.direct({
      "path" => "api/v4/accounts/{account_id}/applePay/enrollment",
      "method" => "GET",
      "params" => params,
      "query" => query,
    })
    if setup[:live]
      unless live_ok(result)
        Runner.live_miss(LIVE_STRICT, "Live load failed: " + Runner.live_describe(result))
      end
      if result["data"].nil?
        Runner.live_miss(LIVE_STRICT, "Live load returned no data: " + Runner.live_describe(result))
      end
      assert !result["data"].nil?
    else
      assert_nil result["err"]
      assert result["ok"]
      assert_equal 200, Helpers.to_int(result["status"])
      assert !result["data"].nil?
      if result["data"].is_a?(Hash)
        assert_equal "direct01", result["data"]["id"]
      end
      assert_equal setup[:body], result["text"]
      assert_equal 1, setup[:calls].length
    end
  end

end


def apple_pay_merchant_detail_direct_setup(mockres)
  Runner.load_env_local

  calls = []

  env = Runner.env_override({
    "BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID" => {},
    "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
    "BLUEFIN_PAYCONEX_APIKEY" => "",
    "BLUEFIN_PAYCONEX_SECRET" => "",
  })

  live = env["BLUEFIN_PAYCONEX_TEST_LIVE"] == "TRUE"

  if live
    # Merged so the generated fields win: sdk-test-control.json's
    # test.client.options adds to the live client, it does not redirect it.
    merged_opts = Runner.live_client_options.merge({
      "apikey" => env["BLUEFIN_PAYCONEX_APIKEY"],
      "secret" => env["BLUEFIN_PAYCONEX_SECRET"],
    })
    client = BluefinPayconexSDK.new(merged_opts)
    idmap = env["BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID"]
    return {
      client: client,
      calls: calls,
      live: true,
      idmap: idmap.is_a?(Hash) ? idmap : {},
    }
  end

  mockres = { "id" => "direct01" } if mockres.nil?
  body = JSON.generate(mockres)

  mock_fetch = ->(url, init) {
    calls.push({ "url" => url, "init" => init })
    return {
      "status" => 200,
      "statusText" => "OK",
      "headers" => {},
      "json" => ->() { mockres },
      "body" => body,
    }, nil
  }

  client = BluefinPayconexSDK.new({
    "auth" => nil,
    "base" => "http://localhost:8080",
    "system" => {
      "fetch" => mock_fetch,
    },
  })

  {
    client: client,
    calls: calls,
    live: false,
    idmap: {},
    body: body,
  }
end
