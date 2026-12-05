# ApplePayMerchantDetail entity test

require "minitest/autorun"
require "json"
require_relative "../BluefinPayconex_sdk"
require_relative "runner"

class BluefinPayconex::ApplePayMerchantDetailEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = BluefinPayconexSDK.test(nil, nil)
    ent = testsdk.ApplePayMerchantDetail(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = BluefinPayconexConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = BluefinPayconexSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.ApplePayMerchantDetail(nil).load({ "account_id" => "x" }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_create_route
    client = BluefinPayconexSDK.test(nil, nil)
    dflt = BluefinPayconexSDK.test(nil, { "params" => { "account_id" => 101 } })
    [[client.ApplePayMerchantDetail({ "account_id" => 101 }), {}], [client.ApplePayMerchantDetail(nil), { "account_id" => 101 }],
     [dflt.ApplePayMerchantDetail(nil), {}]].each do |ent, data|
      assert_same ent, ent.create(data, nil)
    end
  end

  def test_direct_route
    given = { "account_id" => 101 }
    fetchdef = BluefinPayconexSDK.test(nil, { "params" => given })
      .prepare({ "path" => "/api/v4/accounts/{accountId}/applePay/enrollment", "method" => "GET" })
    given.each_value { |val| assert_includes fetchdef["url"], val.to_s }
  end

  def test_basic_flow
    setup = apple_pay_merchant_detail_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["create", "load"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "apple_pay_merchant_detail." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      puts "LIVE STEP {\"id\":\"apple_pay_merchant_detail.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/applePay/enrollment\"}"
    client = setup[:client]

    # Bootstrap entity data from existing test data.
    apple_pay_merchant_detail_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.apple_pay_merchant_detail")))
    apple_pay_merchant_detail_ref01_data = nil
    if apple_pay_merchant_detail_ref01_data_raw.length > 0
      apple_pay_merchant_detail_ref01_data = Helpers.to_map(apple_pay_merchant_detail_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LOAD
    apple_pay_merchant_detail_ref01_ent = client.ApplePayMerchantDetail(nil)
    apple_pay_merchant_detail_ref01_match_dt0 = {}
    apple_pay_merchant_detail_ref01_data_dt0_loaded = apple_pay_merchant_detail_ref01_ent.load(apple_pay_merchant_detail_ref01_match_dt0, nil)
    assert !apple_pay_merchant_detail_ref01_data_dt0_loaded.nil?

      return
    end

    if setup[:live]
      ["account01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID")
        end
      end
    end
    client = setup[:client]

    Runner.live_pace if setup[:live]
    # CREATE
    apple_pay_merchant_detail_ref01_ent = client.ApplePayMerchantDetail(nil)
    apple_pay_merchant_detail_ref01_data = Helpers.to_map(Vs.getprop(
      Vs.getpath(setup[:data], "new.apple_pay_merchant_detail"), "apple_pay_merchant_detail_ref01"))
    apple_pay_merchant_detail_ref01_data["account_id"] = setup[:idmap]["account01"]

    apple_pay_merchant_detail_ref01_data_result = apple_pay_merchant_detail_ref01_ent.create(apple_pay_merchant_detail_ref01_data, nil)
    apple_pay_merchant_detail_ref01_data = Helpers.to_map(apple_pay_merchant_detail_ref01_data_result.respond_to?(:data_get) ? apple_pay_merchant_detail_ref01_data_result.data_get : apple_pay_merchant_detail_ref01_data_result)
    assert !apple_pay_merchant_detail_ref01_data.nil?

    Runner.live_pace if setup[:live]
    # LOAD
    apple_pay_merchant_detail_ref01_match_dt0 = {}
    apple_pay_merchant_detail_ref01_data_dt0_loaded = apple_pay_merchant_detail_ref01_ent.load(apple_pay_merchant_detail_ref01_match_dt0, nil)
    assert !apple_pay_merchant_detail_ref01_data_dt0_loaded.nil?

  end
end

def apple_pay_merchant_detail_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "apple_pay_merchant_detail", "ApplePayMerchantDetailTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = BluefinPayconexSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["apple_pay_merchant_detail01", "apple_pay_merchant_detail02", "apple_pay_merchant_detail03", "account01", "account02", "account03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID" => idmap,
    "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
    "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
    "BLUEFIN_PAYCONEX_APIKEY" => "",
    "BLUEFIN_PAYCONEX_SECRET" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID"])
  if idmap_resolved.nil?
    idmap_resolved = Helpers.to_map(idmap)
  end

  if env["BLUEFIN_PAYCONEX_TEST_LIVE"] == "TRUE"
    merged_opts = Vs.merge([
      # FIRST, so the generated fields below win: sdk-test-control.json's
      # test.client.options adds to the live client, it does not redirect it.
      Runner.live_client_options,
      {
        "apikey" => env["BLUEFIN_PAYCONEX_APIKEY"],
        "secret" => env["BLUEFIN_PAYCONEX_SECRET"],
      },
      extra || {},
    ])
    client = BluefinPayconexSDK.new(Helpers.to_map(merged_opts))
  end

  live = env["BLUEFIN_PAYCONEX_TEST_LIVE"] == "TRUE"
  {
    client: client,
    data: entity_data,
    idmap: idmap_resolved,
    env: env,
    explain: env["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] == "TRUE",
    live: live,
    synthetic_only: live && !idmap_overridden,
    now: (Time.now.to_f * 1000).to_i,
  }
end
