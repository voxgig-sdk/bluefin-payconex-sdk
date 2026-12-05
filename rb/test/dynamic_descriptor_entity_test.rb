# DynamicDescriptor entity test

require "minitest/autorun"
require "json"
require_relative "../BluefinPayconex_sdk"
require_relative "runner"

class BluefinPayconex::DynamicDescriptorEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = BluefinPayconexSDK.test(nil, nil)
    ent = testsdk.DynamicDescriptor(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = BluefinPayconexConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = BluefinPayconexSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.DynamicDescriptor(nil).list({ "account_id" => 1 }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_create_route
    client = BluefinPayconexSDK.test(nil, nil)
    dflt = BluefinPayconexSDK.test(nil, { "params" => { "account_id" => "route101" } })
    [[client.DynamicDescriptor({ "account_id" => "route101" }), {}], [client.DynamicDescriptor(nil), { "account_id" => "route101" }],
     [dflt.DynamicDescriptor(nil), {}]].each do |ent, data|
      assert_same ent, ent.create(data, nil)
    end
  end

  def test_direct_route
    given = { "account_id" => "route101" }
    fetchdef = BluefinPayconexSDK.test(nil, { "params" => given })
      .prepare({ "path" => "/api/v4/accounts/{accountId}/dynamic_descriptors", "method" => "GET" })
    given.each_value { |val| assert_includes fetchdef["url"], val.to_s }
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
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      puts "LIVE STEP {\"id\":\"dynamic_descriptor.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/dynamic_descriptors\"}"
      puts "LIVE STEP {\"id\":\"dynamic_descriptor.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}"
      puts "LIVE STEP {\"id\":\"dynamic_descriptor.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}"
      puts "LIVE STEP {\"id\":\"dynamic_descriptor.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}"
    if setup[:live]
      { "account01" => 180000027666 }.each do |_live_key, _live_ex|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          setup[:idmap][_live_key] = _live_ex
        end
      end
    end
    client = setup[:client]
    if setup[:live]
      _live_id = setup[:synthetic_only] ? nil : setup[:idmap]["dynamic_descriptor01"]
      _live_id = "ddesc_1669911404412ae74cd5eef8f463495d6b" if _live_id.nil?
      Runner.live_pace
      Runner.live_existing(setup, LIVE_STRICT, "dynamic_descriptor", "id", _live_id) do
        client.DynamicDescriptor(nil).list({"account_id" => setup[:idmap]["account01"]}, nil)
      end
    end

    # Bootstrap entity data from existing test data.
    dynamic_descriptor_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.dynamic_descriptor")))
    dynamic_descriptor_ref01_data = nil
    if dynamic_descriptor_ref01_data_raw.length > 0
      dynamic_descriptor_ref01_data = Helpers.to_map(dynamic_descriptor_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LIST
    dynamic_descriptor_ref01_ent = client.DynamicDescriptor(nil)
    dynamic_descriptor_ref01_match = {
      "account_id" => setup[:idmap]["account01"],
    }

    dynamic_descriptor_ref01_list_result = dynamic_descriptor_ref01_ent.list(dynamic_descriptor_ref01_match, nil)
    assert dynamic_descriptor_ref01_list_result.is_a?(Array)

    Runner.live_pace if setup[:live]
    # LOAD
    dynamic_descriptor_ref01_match_dt0 = {
      "id" => dynamic_descriptor_ref01_data["id"],
    }
    dynamic_descriptor_ref01_match_dt0["account_id"] = setup[:idmap]["account_id"] || setup[:idmap]["account01"]
    dynamic_descriptor_ref01_data_dt0_loaded = dynamic_descriptor_ref01_ent.load(dynamic_descriptor_ref01_match_dt0, nil)
    dynamic_descriptor_ref01_data_dt0_load_result = Helpers.to_map(dynamic_descriptor_ref01_data_dt0_loaded.respond_to?(:data_get) ? dynamic_descriptor_ref01_data_dt0_loaded.data_get : dynamic_descriptor_ref01_data_dt0_loaded)
    assert !dynamic_descriptor_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(dynamic_descriptor_ref01_data_dt0_load_result["id"], dynamic_descriptor_ref01_data["id"])

      return
    end

    if setup[:live]
      ["account01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID")
        end
      end
    end
    client = setup[:client]

    Runner.live_pace if setup[:live]
    # CREATE
    dynamic_descriptor_ref01_ent = client.DynamicDescriptor(nil)
    dynamic_descriptor_ref01_data = Helpers.to_map(Vs.getprop(
      Vs.getpath(setup[:data], "new.dynamic_descriptor"), "dynamic_descriptor_ref01"))
    dynamic_descriptor_ref01_data["account_id"] = setup[:idmap]["account01"]

    dynamic_descriptor_ref01_data_result = dynamic_descriptor_ref01_ent.create(dynamic_descriptor_ref01_data, nil)
    dynamic_descriptor_ref01_data = Helpers.to_map(dynamic_descriptor_ref01_data_result.respond_to?(:data_get) ? dynamic_descriptor_ref01_data_result.data_get : dynamic_descriptor_ref01_data_result)
    assert !dynamic_descriptor_ref01_data.nil?
    assert !dynamic_descriptor_ref01_data["id"].nil?

    Runner.live_pace if setup[:live]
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

    Runner.live_pace if setup[:live]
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
    assert Runner.live_same_id(dynamic_descriptor_ref01_resdata_up0["id"], dynamic_descriptor_ref01_data_up0_up["id"])
    assert_equal dynamic_descriptor_ref01_resdata_up0[dynamic_descriptor_ref01_markdef_up0_name], dynamic_descriptor_ref01_markdef_up0_value

    Runner.live_pace if setup[:live]
    # LOAD
    dynamic_descriptor_ref01_match_dt0 = {
      "id" => dynamic_descriptor_ref01_data["id"],
    }
    dynamic_descriptor_ref01_match_dt0["account_id"] = setup[:idmap]["account_id"] || setup[:idmap]["account01"]
    dynamic_descriptor_ref01_data_dt0_loaded = dynamic_descriptor_ref01_ent.load(dynamic_descriptor_ref01_match_dt0, nil)
    dynamic_descriptor_ref01_data_dt0_load_result = Helpers.to_map(dynamic_descriptor_ref01_data_dt0_loaded.respond_to?(:data_get) ? dynamic_descriptor_ref01_data_dt0_loaded.data_get : dynamic_descriptor_ref01_data_dt0_loaded)
    assert !dynamic_descriptor_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(dynamic_descriptor_ref01_data_dt0_load_result["id"], dynamic_descriptor_ref01_data["id"])

    Runner.live_pace if setup[:live]
    # REMOVE
    dynamic_descriptor_ref01_match_rm0 = {
      "id" => dynamic_descriptor_ref01_data["id"],
    }
    dynamic_descriptor_ref01_match_rm0["account_id"] = setup[:idmap]["account_id"] || setup[:idmap]["account01"]
    dynamic_descriptor_ref01_ent.remove(dynamic_descriptor_ref01_match_rm0, nil)

    Runner.live_pace if setup[:live]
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
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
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

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID" => idmap,
    "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
    "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
    "BLUEFIN_PAYCONEX_APIKEY" => "",
    "BLUEFIN_PAYCONEX_SECRET" => "",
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
