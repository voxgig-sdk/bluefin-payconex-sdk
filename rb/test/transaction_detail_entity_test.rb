# TransactionDetail entity test

require "minitest/autorun"
require "json"
require_relative "../BluefinPayconex_sdk"
require_relative "runner"

class TransactionDetailEntityTest < Minitest::Test
  def test_create_instance
    testsdk = BluefinPayconexSDK.test(nil, nil)
    ent = testsdk.TransactionDetail(nil)
    assert !ent.nil?
  end

  def test_basic_flow
    setup = transaction_detail_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["update", "load"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "transaction_detail." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    # The basic flow consumes synthetic IDs from the fixture. In live mode
    # without an *_ENTID env override, those IDs hit the live API and 4xx.
    if setup[:synthetic_only]
      skip "live entity test uses synthetic IDs from fixture — set BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID JSON to run live"
      return
    end
    client = setup[:client]

    # Bootstrap entity data from existing test data.
    transaction_detail_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.transaction_detail")))
    transaction_detail_ref01_data = nil
    if transaction_detail_ref01_data_raw.length > 0
      transaction_detail_ref01_data = Helpers.to_map(transaction_detail_ref01_data_raw[0][1])
    end

    # UPDATE
    transaction_detail_ref01_ent = client.TransactionDetail(nil)
    transaction_detail_ref01_data_up0_up = {
      "id" => transaction_detail_ref01_data["id"],
      "account_id" => setup[:idmap]["account_id"],
    }

    transaction_detail_ref01_markdef_up0_name = "description"
    transaction_detail_ref01_markdef_up0_value = "Mark01-transaction_detail_ref01_#{setup[:now]}"
    transaction_detail_ref01_data_up0_up[transaction_detail_ref01_markdef_up0_name] = transaction_detail_ref01_markdef_up0_value

    transaction_detail_ref01_resdata_up0_result = transaction_detail_ref01_ent.update(transaction_detail_ref01_data_up0_up, nil)
    transaction_detail_ref01_resdata_up0 = Helpers.to_map(transaction_detail_ref01_resdata_up0_result.respond_to?(:data_get) ? transaction_detail_ref01_resdata_up0_result.data_get : transaction_detail_ref01_resdata_up0_result)
    assert !transaction_detail_ref01_resdata_up0.nil?
    assert_equal transaction_detail_ref01_resdata_up0["id"], transaction_detail_ref01_data_up0_up["id"]
    assert_equal transaction_detail_ref01_resdata_up0[transaction_detail_ref01_markdef_up0_name], transaction_detail_ref01_markdef_up0_value

    # LOAD
    transaction_detail_ref01_match_dt0 = {
      "id" => transaction_detail_ref01_data["id"],
    }
    transaction_detail_ref01_data_dt0_loaded = transaction_detail_ref01_ent.load(transaction_detail_ref01_match_dt0, nil)
    transaction_detail_ref01_data_dt0_load_result = Helpers.to_map(transaction_detail_ref01_data_dt0_loaded.respond_to?(:data_get) ? transaction_detail_ref01_data_dt0_loaded.data_get : transaction_detail_ref01_data_dt0_loaded)
    assert !transaction_detail_ref01_data_dt0_load_result.nil?
    assert_equal transaction_detail_ref01_data_dt0_load_result["id"], transaction_detail_ref01_data["id"]

  end
end

def transaction_detail_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "transaction_detail", "TransactionDetailTestData.json")
  entity_data_source = File.read(entity_data_file)
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = BluefinPayconexSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["transaction_detail01", "transaction_detail02", "transaction_detail03", "account01", "account02", "account03", "payment01", "payment02", "payment03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Detect ENTID env override before envOverride consumes it. When live
  # mode is on without a real override, the basic test runs against synthetic
  # IDs from the fixture and 4xx's. Surface this so the test can skip.
  entid_env_raw = ENV["BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID" => idmap,
    "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
    "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
    "BLUEFIN_PAYCONEX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID"])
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
