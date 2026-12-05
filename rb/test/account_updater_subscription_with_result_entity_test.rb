# AccountUpdaterSubscriptionWithResult entity test

require "minitest/autorun"
require "json"
require_relative "../BluefinPayconex_sdk"
require_relative "runner"

class BluefinPayconex::AccountUpdaterSubscriptionWithResultEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = BluefinPayconexSDK.test(nil, nil)
    ent = testsdk.AccountUpdaterSubscriptionWithResult(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = BluefinPayconexConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = BluefinPayconexSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.AccountUpdaterSubscriptionWithResult(nil).create({ "account_id" => 1, "subscription_id" => "x" }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_create_route
    client = BluefinPayconexSDK.test(nil, nil)
    dflt = BluefinPayconexSDK.test(nil, { "params" => { "account_id" => "route101", "subscription_id" => "route102" } })
    [[client.AccountUpdaterSubscriptionWithResult({ "account_id" => "route101", "subscription_id" => "route102" }), {}], [client.AccountUpdaterSubscriptionWithResult(nil), { "account_id" => "route101", "subscription_id" => "route102" }],
     [dflt.AccountUpdaterSubscriptionWithResult(nil), {}]].each do |ent, data|
      assert_same ent, ent.create(data, nil)
    end
  end

  def test_direct_route
    given = { "account_id" => "route101", "subscription_id" => "route102" }
    fetchdef = BluefinPayconexSDK.test(nil, { "params" => given })
      .prepare({ "path" => "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan", "method" => "GET" })
    given.each_value { |val| assert_includes fetchdef["url"], val.to_s }
  end

  def test_basic_flow
    setup = account_updater_subscription_with_result_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["create"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "account_updater_subscription_with_result." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      puts "LIVE STEP {\"id\":\"account_updater_subscription_with_result.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan\"}"
      skip("Live coverage incomplete: account_updater_subscription_with_result.create.0 excluded (GET-only live run: needs POST /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan)")
    end

    if setup[:live]
      ["account01", "subscription01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID")
        end
      end
    end
    client = setup[:client]

    Runner.live_pace if setup[:live]
    # CREATE
    account_updater_subscription_with_result_ref01_ent = client.AccountUpdaterSubscriptionWithResult(nil)
    account_updater_subscription_with_result_ref01_data = Helpers.to_map(Vs.getprop(
      Vs.getpath(setup[:data], "new.account_updater_subscription_with_result"), "account_updater_subscription_with_result_ref01"))
    account_updater_subscription_with_result_ref01_data["account_id"] = setup[:idmap]["account01"]
    account_updater_subscription_with_result_ref01_data["subscription_id"] = setup[:idmap]["subscription01"]

    account_updater_subscription_with_result_ref01_data_result = account_updater_subscription_with_result_ref01_ent.create(account_updater_subscription_with_result_ref01_data, nil)
    account_updater_subscription_with_result_ref01_data = Helpers.to_map(account_updater_subscription_with_result_ref01_data_result.respond_to?(:data_get) ? account_updater_subscription_with_result_ref01_data_result.data_get : account_updater_subscription_with_result_ref01_data_result)
    assert !account_updater_subscription_with_result_ref01_data.nil?
    assert !account_updater_subscription_with_result_ref01_data["id"].nil?

  end
end

def account_updater_subscription_with_result_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "account_updater_subscription_with_result", "AccountUpdaterSubscriptionWithResultTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = BluefinPayconexSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["account_updater_subscription_with_result01", "account_updater_subscription_with_result02", "account_updater_subscription_with_result03", "account01", "account02", "account03", "subscription01", "subscription02", "subscription03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID" => idmap,
    "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
    "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
    "BLUEFIN_PAYCONEX_APIKEY" => "",
    "BLUEFIN_PAYCONEX_SECRET" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID"])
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
