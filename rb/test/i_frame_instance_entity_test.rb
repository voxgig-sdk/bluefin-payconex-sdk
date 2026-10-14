# IFrameInstance entity test

require "minitest/autorun"
require "json"
require_relative "../BluefinPayconex_sdk"
require_relative "runner"

class IFrameInstanceEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = BluefinPayconexSDK.test(nil, nil)
    ent = testsdk.IFrameInstance(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = BluefinPayconexConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = BluefinPayconexSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.IFrameInstance(nil).load({ "account_id" => 1, "id" => "x", "payment_iframe_id" => "x" }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_basic_flow
    setup = i_frame_instance_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["load"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "i_frame_instance." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live]
      Runner.live_miss(LIVE_STRICT, "Live entity test blocked: " + "the flow loads a i_frame_instance record it has no list to find")
    end
    client = setup[:client]

    # Bootstrap entity data from existing test data.
    i_frame_instance_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.i_frame_instance")))
    i_frame_instance_ref01_data = nil
    if i_frame_instance_ref01_data_raw.length > 0
      i_frame_instance_ref01_data = Helpers.to_map(i_frame_instance_ref01_data_raw[0][1])
    end

    # LOAD
    i_frame_instance_ref01_ent = client.IFrameInstance(nil)
    i_frame_instance_ref01_match_dt0 = {
      "id" => i_frame_instance_ref01_data["id"],
    }
    i_frame_instance_ref01_match_dt0["account_id"] = setup[:idmap]["account_id"] || setup[:idmap]["account01"]
    i_frame_instance_ref01_match_dt0["payment_iframe_id"] = setup[:idmap]["payment_iframe_id"] || setup[:idmap]["payment_iframe01"]
    i_frame_instance_ref01_data_dt0_loaded = i_frame_instance_ref01_ent.load(i_frame_instance_ref01_match_dt0, nil)
    i_frame_instance_ref01_data_dt0_load_result = Helpers.to_map(i_frame_instance_ref01_data_dt0_loaded.respond_to?(:data_get) ? i_frame_instance_ref01_data_dt0_loaded.data_get : i_frame_instance_ref01_data_dt0_loaded)
    assert !i_frame_instance_ref01_data_dt0_load_result.nil?
    assert_equal i_frame_instance_ref01_data_dt0_load_result["id"], i_frame_instance_ref01_data["id"]

  end
end

def i_frame_instance_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "i_frame_instance", "IFrameInstanceTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = BluefinPayconexSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["i_frame_instance01", "i_frame_instance02", "i_frame_instance03", "payment_iframe01", "payment_iframe02", "payment_iframe03", "account01"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID" => idmap,
    "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
    "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
    "BLUEFIN_PAYCONEX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID"])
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
