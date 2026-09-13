# DynamicDescriptor entity test

require "minitest/autorun"
require "json"
require_relative "../BluefinPayconex_sdk"
require_relative "runner"

class DynamicDescriptorEntityTest < Minitest::Test
  def test_create_instance
    testsdk = BluefinPayconexSDK.test(nil, nil)
    ent = testsdk.DynamicDescriptor(nil)
    assert !ent.nil?
  end

  # Feature #4: the entity stream(action, ...) method runs the op pipeline and
  # returns an Enumerator over result items. With the streaming feature active
  # it yields the feature's incremental output; otherwise it falls back to the
  # materialised list so stream always yields.
  def test_stream
    seed = {
      "entity" => {
        "dynamic_descriptor" => {
          "s1" => { "id" => "s1" },
          "s2" => { "id" => "s2" },
          "s3" => { "id" => "s3" },
        },
      },
    }

    # Fallback: streaming inactive -> yields the materialised list items.
    base = BluefinPayconexSDK.test(seed, nil)
    seen = base.DynamicDescriptor(nil).stream("list", nil, nil).to_a
    assert_equal 3, seen.length

    # Inbound: streaming active -> yields each item from the feature.
    cfg = BluefinPayconexConfig.shared_config
    if cfg["feature"].is_a?(Hash) && cfg["feature"].key?("streaming")
      sdk = BluefinPayconexSDK.test(seed, { "feature" => { "streaming" => { "active" => true } } })
      got = []
      sdk.DynamicDescriptor(nil).stream("list", nil, nil).each do |item|
        if item.is_a?(Array)
          got.concat(item)
        else
          got << item
        end
      end
      assert_equal 3, got.length
    end
  end

  def test_basic_flow
    setup = dynamic_descriptor_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["create", "list", "update", "load", "remove"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "dynamic_descriptor." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    # The basic flow consumes synthetic IDs from the fixture. In live mode
    # without an *_ENTID env override, those IDs hit the live API and 4xx.
    if setup[:synthetic_only]
      skip "live entity test uses synthetic IDs from fixture — set BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID JSON to run live"
      return
    end
    client = setup[:client]

    # CREATE
    dynamic_descriptor_ref01_ent = client.DynamicDescriptor(nil)
    dynamic_descriptor_ref01_data = Helpers.to_map(Vs.getprop(
      Vs.getpath(setup[:data], "new.dynamic_descriptor"), "dynamic_descriptor_ref01"))
    dynamic_descriptor_ref01_data["account_id"] = setup[:idmap]["account01"]

    dynamic_descriptor_ref01_data_result = dynamic_descriptor_ref01_ent.create(dynamic_descriptor_ref01_data, nil)
    dynamic_descriptor_ref01_data = Helpers.to_map(dynamic_descriptor_ref01_data_result.respond_to?(:data_get) ? dynamic_descriptor_ref01_data_result.data_get : dynamic_descriptor_ref01_data_result)
    assert !dynamic_descriptor_ref01_data.nil?
    assert !dynamic_descriptor_ref01_data["id"].nil?

    # LIST
    dynamic_descriptor_ref01_match = {
      "account_id" => setup[:idmap]["account01"],
    }

    dynamic_descriptor_ref01_list_result = dynamic_descriptor_ref01_ent.list(dynamic_descriptor_ref01_match, nil)
    assert dynamic_descriptor_ref01_list_result.is_a?(Array)

    found_item = Vs.select(
      Runner.entity_list_to_data(dynamic_descriptor_ref01_list_result),
      { "id" => dynamic_descriptor_ref01_data["id"] })
    assert !Vs.isempty(found_item)

    # UPDATE
    dynamic_descriptor_ref01_data_up0_up = {
      "id" => dynamic_descriptor_ref01_data["id"],
      "account_id" => setup[:idmap]["account_id"],
    }

    dynamic_descriptor_ref01_markdef_up0_name = "city"
    dynamic_descriptor_ref01_markdef_up0_value = "Mark01-dynamic_descriptor_ref01_#{setup[:now]}"
    dynamic_descriptor_ref01_data_up0_up[dynamic_descriptor_ref01_markdef_up0_name] = dynamic_descriptor_ref01_markdef_up0_value

    dynamic_descriptor_ref01_resdata_up0_result = dynamic_descriptor_ref01_ent.update(dynamic_descriptor_ref01_data_up0_up, nil)
    dynamic_descriptor_ref01_resdata_up0 = Helpers.to_map(dynamic_descriptor_ref01_resdata_up0_result.respond_to?(:data_get) ? dynamic_descriptor_ref01_resdata_up0_result.data_get : dynamic_descriptor_ref01_resdata_up0_result)
    assert !dynamic_descriptor_ref01_resdata_up0.nil?
    assert_equal dynamic_descriptor_ref01_resdata_up0["id"], dynamic_descriptor_ref01_data_up0_up["id"]
    assert_equal dynamic_descriptor_ref01_resdata_up0[dynamic_descriptor_ref01_markdef_up0_name], dynamic_descriptor_ref01_markdef_up0_value

    # LOAD
    dynamic_descriptor_ref01_match_dt0 = {
      "id" => dynamic_descriptor_ref01_data["id"],
    }
    dynamic_descriptor_ref01_data_dt0_loaded = dynamic_descriptor_ref01_ent.load(dynamic_descriptor_ref01_match_dt0, nil)
    dynamic_descriptor_ref01_data_dt0_load_result = Helpers.to_map(dynamic_descriptor_ref01_data_dt0_loaded.respond_to?(:data_get) ? dynamic_descriptor_ref01_data_dt0_loaded.data_get : dynamic_descriptor_ref01_data_dt0_loaded)
    assert !dynamic_descriptor_ref01_data_dt0_load_result.nil?
    assert_equal dynamic_descriptor_ref01_data_dt0_load_result["id"], dynamic_descriptor_ref01_data["id"]

    # REMOVE
    dynamic_descriptor_ref01_match_rm0 = {
      "id" => dynamic_descriptor_ref01_data["id"],
    }
    dynamic_descriptor_ref01_ent.remove(dynamic_descriptor_ref01_match_rm0, nil)

    # LIST
    dynamic_descriptor_ref01_match_rt0 = {
      "account_id" => setup[:idmap]["account01"],
    }

    dynamic_descriptor_ref01_list_rt0_result = dynamic_descriptor_ref01_ent.list(dynamic_descriptor_ref01_match_rt0, nil)
    assert dynamic_descriptor_ref01_list_rt0_result.is_a?(Array)

    not_found_item = Vs.select(
      Runner.entity_list_to_data(dynamic_descriptor_ref01_list_rt0_result),
      { "id" => dynamic_descriptor_ref01_data["id"] })
    assert Vs.isempty(not_found_item)

  end
end

def dynamic_descriptor_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "dynamic_descriptor", "DynamicDescriptorTestData.json")
  entity_data_source = File.read(entity_data_file)
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = BluefinPayconexSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["dynamic_descriptor01", "dynamic_descriptor02", "dynamic_descriptor03", "account01", "account02", "account03"],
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
  entid_env_raw = ENV["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID" => idmap,
    "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
    "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
    "BLUEFIN_PAYCONEX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"])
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
