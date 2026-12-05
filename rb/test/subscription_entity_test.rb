# Subscription entity test

require "minitest/autorun"
require "json"
require_relative "../BluefinPayconex_sdk"
require_relative "runner"

class BluefinPayconex::SubscriptionEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = BluefinPayconexSDK.test(nil, nil)
    ent = testsdk.Subscription(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = BluefinPayconexConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = BluefinPayconexSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.Subscription(nil).load({ "account_id" => 1, "id" => "x" }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_basic_flow
    setup = subscription_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["update", "load"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "subscription." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      puts "LIVE STEP {\"id\":\"subscription.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}\"}"
    if setup[:live]
      { "account01" => 120615523104, "subscription01" => "css_42ffe2fd59e74d719970f1c966430323" }.each do |_live_key, _live_ex|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          setup[:idmap][_live_key] = _live_ex
        end
      end
    end
    client = setup[:client]
    if setup[:live]
      Runner.live_existing(setup, LIVE_STRICT, "subscription", "id", setup[:idmap]["subscription01"]) do
        [{ "id" => setup[:idmap]["subscription01"] }]
      end
    end

    # Bootstrap entity data from existing test data.
    subscription_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.subscription")))
    subscription_ref01_data = nil
    if subscription_ref01_data_raw.length > 0
      subscription_ref01_data = Helpers.to_map(subscription_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LOAD
    subscription_ref01_ent = client.Subscription(nil)
    subscription_ref01_match_dt0 = {
      "id" => subscription_ref01_data["id"],
    }
    subscription_ref01_match_dt0["account_id"] = setup[:idmap]["account_id"] || setup[:idmap]["account01"]
    subscription_ref01_data_dt0_loaded = subscription_ref01_ent.load(subscription_ref01_match_dt0, nil)
    subscription_ref01_data_dt0_load_result = Helpers.to_map(subscription_ref01_data_dt0_loaded.respond_to?(:data_get) ? subscription_ref01_data_dt0_loaded.data_get : subscription_ref01_data_dt0_loaded)
    assert !subscription_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(subscription_ref01_data_dt0_load_result["id"], subscription_ref01_data["id"])

      return
    end

    if setup[:live]
      ["account01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID")
        end
      end
    end
    if setup[:live]
      Runner.live_miss(LIVE_STRICT, "Live entity test blocked: " + "the flow updates a subscription record it did not create")
    end
    client = setup[:client]

    # Bootstrap entity data from existing test data.
    subscription_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.subscription")))
    subscription_ref01_data = nil
    if subscription_ref01_data_raw.length > 0
      subscription_ref01_data = Helpers.to_map(subscription_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # UPDATE
    subscription_ref01_ent = client.Subscription(nil)
    subscription_ref01_data_up0_up = {
      "id" => subscription_ref01_data["id"],
      "account_id" => setup[:idmap]["account_id"],
    }

    subscription_ref01_markdef_up0_name = "createdAt"
    subscription_ref01_markdef_up0_value = "Mark01-subscription_ref01_#{setup[:now]}"
    subscription_ref01_data_up0_up[subscription_ref01_markdef_up0_name] = subscription_ref01_markdef_up0_value

    subscription_ref01_resdata_up0_result = subscription_ref01_ent.update(subscription_ref01_data_up0_up, nil)
    subscription_ref01_resdata_up0 = Helpers.to_map(subscription_ref01_resdata_up0_result.respond_to?(:data_get) ? subscription_ref01_resdata_up0_result.data_get : subscription_ref01_resdata_up0_result)
    assert !subscription_ref01_resdata_up0.nil?
    assert Runner.live_same_id(subscription_ref01_resdata_up0["id"], subscription_ref01_data_up0_up["id"])
    assert_equal subscription_ref01_resdata_up0[subscription_ref01_markdef_up0_name], subscription_ref01_markdef_up0_value

    Runner.live_pace if setup[:live]
    # LOAD
    subscription_ref01_match_dt0 = {
      "id" => subscription_ref01_data["id"],
    }
    subscription_ref01_match_dt0["account_id"] = setup[:idmap]["account_id"] || setup[:idmap]["account01"]
    subscription_ref01_data_dt0_loaded = subscription_ref01_ent.load(subscription_ref01_match_dt0, nil)
    subscription_ref01_data_dt0_load_result = Helpers.to_map(subscription_ref01_data_dt0_loaded.respond_to?(:data_get) ? subscription_ref01_data_dt0_loaded.data_get : subscription_ref01_data_dt0_loaded)
    assert !subscription_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(subscription_ref01_data_dt0_load_result["id"], subscription_ref01_data["id"])

  end
end

def subscription_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "subscription", "SubscriptionTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = BluefinPayconexSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["subscription01", "subscription02", "subscription03", "account01", "account02", "account03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID" => idmap,
    "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
    "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
    "BLUEFIN_PAYCONEX_APIKEY" => "",
    "BLUEFIN_PAYCONEX_SECRET" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"])
  if idmap_resolved.nil?
    idmap_resolved = Helpers.to_map(idmap)
  end
  if idmap_resolved["account_id"].nil?
    idmap_resolved["account_id"] = idmap_resolved["account01"]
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
