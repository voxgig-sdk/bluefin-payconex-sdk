-- DynamicDescriptor entity test

local json = require("dkjson")
local vs = require("utility.struct.struct")
local sdk = require("bluefin-payconex_sdk")
local helpers = require("core.helpers")
local runner = require("test.runner")

local _test_dir = debug.getinfo(1, "S").source:match("^@(.+/)")  or "./"

describe("DynamicDescriptorEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:DynamicDescriptor(nil)
    assert.is_not_nil(ent)
  end)

  -- Feature #4: the entity stream(action, ...) method runs the op pipeline and
  -- returns an iterator over result items. With the streaming feature active it
  -- yields the feature's incremental output; otherwise it falls back to the
  -- materialised list so stream always yields.
  it("should stream", function()
    local seed = {
      entity = {
        ["dynamic_descriptor"] = {
          s1 = { id = "s1" },
          s2 = { id = "s2" },
          s3 = { id = "s3" },
        },
      },
    }

    -- Fallback: streaming inactive -> yields the materialised list items.
    local base = sdk.test(seed, nil)
    local seen = {}
    for item in base:DynamicDescriptor(nil):stream("list", nil, nil) do
      table.insert(seen, item)
    end
    assert.are.equal(3, #seen)

    -- Inbound: streaming active -> yields each item from the feature.
    local config = require("config_shared")()
    if type(config.feature) == "table" and config.feature.streaming ~= nil then
      local streamsdk = sdk.test(seed, { feature = { streaming = { active = true } } })
      local got = {}
      for item in streamsdk:DynamicDescriptor(nil):stream("list", nil, nil) do
        if vs.islist(item) then
          for _, sub in ipairs(item) do
            table.insert(got, sub)
          end
        else
          table.insert(got, item)
        end
      end
      assert.are.equal(3, #got)
    end
  end)

  it("should run basic flow", function()
    local setup = dynamic_descriptor_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({"create", "list", "update", "load", "remove"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "dynamic_descriptor." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    -- The basic flow consumes synthetic IDs from the fixture. In live mode
    -- without an *_ENTID env override, those IDs hit the live API and 4xx.
    if setup.synthetic_only then
      pending("live entity test uses synthetic IDs from fixture — set BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID JSON to run live")
      return
    end
    local client = setup.client

    -- CREATE
    local dynamic_descriptor_ref01_ent = client:DynamicDescriptor(nil)
    local dynamic_descriptor_ref01_data = helpers.to_map(vs.getprop(
      vs.getpath(setup.data, "new.dynamic_descriptor"), "dynamic_descriptor_ref01"))
    dynamic_descriptor_ref01_data["account_id"] = setup.idmap["account01"]

    local dynamic_descriptor_ref01_data_result, err = dynamic_descriptor_ref01_ent:create(dynamic_descriptor_ref01_data, nil)
    assert.is_nil(err)
    dynamic_descriptor_ref01_data = helpers.to_map(type(dynamic_descriptor_ref01_data_result) == 'table' and dynamic_descriptor_ref01_data_result.data_get and dynamic_descriptor_ref01_data_result:data_get() or dynamic_descriptor_ref01_data_result)
    assert.is_not_nil(dynamic_descriptor_ref01_data)
    assert.is_not_nil(dynamic_descriptor_ref01_data["id"])

    -- LIST
    local dynamic_descriptor_ref01_match = {
      ["account_id"] = setup.idmap["account01"],
    }

    local dynamic_descriptor_ref01_list_result, err = dynamic_descriptor_ref01_ent:list(dynamic_descriptor_ref01_match, nil)
    assert.is_nil(err)
    assert.is_table(dynamic_descriptor_ref01_list_result)

    local found_item = vs.select(
      runner.entity_list_to_data(dynamic_descriptor_ref01_list_result),
      { id = dynamic_descriptor_ref01_data["id"] })
    assert.is_false(vs.isempty(found_item))

    -- UPDATE
    local dynamic_descriptor_ref01_data_up0_up = {
      id = dynamic_descriptor_ref01_data["id"],
      ["account_id"] = setup.idmap["account_id"],
    }

    local dynamic_descriptor_ref01_markdef_up0_name = "city"
    local dynamic_descriptor_ref01_markdef_up0_value = "Mark01-dynamic_descriptor_ref01_" .. tostring(setup.now)
    dynamic_descriptor_ref01_data_up0_up[dynamic_descriptor_ref01_markdef_up0_name] = dynamic_descriptor_ref01_markdef_up0_value

    local dynamic_descriptor_ref01_resdata_up0_result, err = dynamic_descriptor_ref01_ent:update(dynamic_descriptor_ref01_data_up0_up, nil)
    assert.is_nil(err)
    local dynamic_descriptor_ref01_resdata_up0 = helpers.to_map(type(dynamic_descriptor_ref01_resdata_up0_result) == 'table' and dynamic_descriptor_ref01_resdata_up0_result.data_get and dynamic_descriptor_ref01_resdata_up0_result:data_get() or dynamic_descriptor_ref01_resdata_up0_result)
    assert.is_not_nil(dynamic_descriptor_ref01_resdata_up0)
    assert.are.equal(dynamic_descriptor_ref01_resdata_up0["id"], dynamic_descriptor_ref01_data_up0_up["id"])
    assert.are.equal(dynamic_descriptor_ref01_resdata_up0[dynamic_descriptor_ref01_markdef_up0_name], dynamic_descriptor_ref01_markdef_up0_value)

    -- LOAD
    local dynamic_descriptor_ref01_match_dt0 = {
      id = dynamic_descriptor_ref01_data["id"],
    }
    local dynamic_descriptor_ref01_data_dt0_loaded, err = dynamic_descriptor_ref01_ent:load(dynamic_descriptor_ref01_match_dt0, nil)
    assert.is_nil(err)
    local dynamic_descriptor_ref01_data_dt0_load_result = helpers.to_map(type(dynamic_descriptor_ref01_data_dt0_loaded) == 'table' and dynamic_descriptor_ref01_data_dt0_loaded.data_get and dynamic_descriptor_ref01_data_dt0_loaded:data_get() or dynamic_descriptor_ref01_data_dt0_loaded)
    assert.is_not_nil(dynamic_descriptor_ref01_data_dt0_load_result)
    assert.are.equal(dynamic_descriptor_ref01_data_dt0_load_result["id"], dynamic_descriptor_ref01_data["id"])

    -- REMOVE
    local dynamic_descriptor_ref01_match_rm0 = {
      id = dynamic_descriptor_ref01_data["id"],
    }
    local _, err = dynamic_descriptor_ref01_ent:remove(dynamic_descriptor_ref01_match_rm0, nil)
    assert.is_nil(err)

    -- LIST
    local dynamic_descriptor_ref01_match_rt0 = {
      ["account_id"] = setup.idmap["account01"],
    }

    local dynamic_descriptor_ref01_list_rt0_result, err = dynamic_descriptor_ref01_ent:list(dynamic_descriptor_ref01_match_rt0, nil)
    assert.is_nil(err)
    assert.is_table(dynamic_descriptor_ref01_list_rt0_result)

    local not_found_item = vs.select(
      runner.entity_list_to_data(dynamic_descriptor_ref01_list_rt0_result),
      { id = dynamic_descriptor_ref01_data["id"] })
    assert.is_true(vs.isempty(not_found_item))

  end)
end)

function dynamic_descriptor_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/dynamic_descriptor/DynamicDescriptorTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read dynamic_descriptor test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "dynamic_descriptor01", "dynamic_descriptor02", "dynamic_descriptor03", "account01", "account02", "account03" },
    {
      ["`$PACK`"] = { "", {
        ["`$KEY`"] = "`$COPY`",
        ["`$VAL`"] = { "`$FORMAT`", "upper", "`$COPY`" },
      }},
    }
  )

  -- Detect ENTID env override before envOverride consumes it. When live
  -- mode is on without a real override, the basic test runs against synthetic
  -- IDs from the fixture and 4xx's. Surface this so the test can skip.
  local entid_env_raw = os.getenv("BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"] = idmap,
    ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
    ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
    ["BLUEFIN_PAYCONEX_APIKEY"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"])
  if idmap_resolved == nil then
    idmap_resolved = helpers.to_map(idmap)
  end
  if idmap_resolved["account_id"] == nil then
    idmap_resolved["account_id"] = idmap_resolved["account01"]
  end

  if env["BLUEFIN_PAYCONEX_TEST_LIVE"] == "TRUE" then
    local merged_opts = vs.merge({
      -- FIRST, so the generated fields below win: sdk-test-control.json's
      -- test.client.options adds to the live client, it does not redirect it.
      runner.live_client_options(),
      {
        apikey = env["BLUEFIN_PAYCONEX_APIKEY"],
      },
      extra or {},
    })
    client = sdk.new(helpers.to_map(merged_opts))
  end

  local live = env["BLUEFIN_PAYCONEX_TEST_LIVE"] == "TRUE"
  return {
    client = client,
    data = entity_data,
    idmap = idmap_resolved,
    env = env,
    explain = env["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] == "TRUE",
    live = live,
    synthetic_only = live and not idmap_overridden,
    now = os.time() * 1000,
  }
end
