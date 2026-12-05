-- ApiKey entity test

local json = require("dkjson")
local vs = require("utility.struct.struct")
local sdk = require("bluefin-payconex_sdk")
local helpers = require("core.helpers")
local runner = require("test.runner")

local _test_dir = debug.getinfo(1, "S").source:match("^@(.+/)")  or "./"

-- main.kit.test.live.strict is true (the default is true): a live
-- request that fails, or a live test missing an input it needs,
-- fails the test.
-- An account with no record for a test to read skips it either way.
local LIVE_STRICT = true


describe("ApiKeyEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:ApiKey(nil)
    assert.is_not_nil(ent)
  end)

  it("should refuse an invalid request", function()
    local config = require("config_shared")()
    if type(config.feature) ~= "table" or config.feature.validate == nil then
      pending("feature not present in this SDK: validate")
      return
    end
    local client = sdk.test(nil, { feature = { validate = { active = true } } })
    local _, err = client:ApiKey(nil):list({ ["account_id"] = 1 }, nil)
    assert.are.equal("validate_failed", type(err) == "table" and err.code or nil)
  end)

  it("should run basic flow", function()
    local setup = api_key_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({"create", "list", "update", "load", "remove"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "api_key." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    if setup.live and os.getenv("VOXGIG_GETONLY_GUARD") == "TRUE" then
      print("LIVE STEP {\"id\":\"api_key.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/api-keys\"}")
      print("LIVE STEP {\"id\":\"api_key.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/api-keys/{resourceId}\"}")
      print("LIVE STEP {\"id\":\"api_key.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/api-keys/{resourceId}\"}")
      print("LIVE STEP {\"id\":\"api_key.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}")
    if setup.live then
      for _live_key, _live_ex in pairs({["account01"] = 180000027666}) do
        if setup.synthetic_only or setup.idmap[_live_key] == nil then
          setup.idmap[_live_key] = _live_ex
        end
      end
    end
    local client = setup.client
    if setup.live then
      local _live_id = nil
      if not setup.synthetic_only then
        _live_id = setup.idmap["api_key01"]
      end
      if _live_id == nil then
        _live_id = "api_d193148ac2624de7b43a191682a8822f"
      end
      runner.live_pace()
      runner.live_existing(pending, setup, LIVE_STRICT, "api_key", function()
        return client:ApiKey(nil):list({["account_id"] = setup.idmap["account01"]}, nil)
      end, "id", _live_id)
    end

    -- Bootstrap entity data from existing test data.
    local api_key_ref01_data_raw = vs.items(helpers.to_map(
      vs.getpath(setup.data, "existing.api_key")))
    local api_key_ref01_data = nil
    if #api_key_ref01_data_raw > 0 then
      api_key_ref01_data = helpers.to_map(api_key_ref01_data_raw[1][2])
    end

    if setup.live then
      runner.live_pace()
    end
    -- LIST
    local api_key_ref01_ent = client:ApiKey(nil)
    local api_key_ref01_match = {
      ["account_id"] = setup.idmap["account01"],
    }

    local api_key_ref01_list_result, err = api_key_ref01_ent:list(api_key_ref01_match, nil)
    assert.is_nil(err)
    assert.is_table(api_key_ref01_list_result)

    if setup.live then
      runner.live_pace()
    end
    -- LOAD
    local api_key_ref01_match_dt0 = {
      id = api_key_ref01_data["id"],
    }
    api_key_ref01_match_dt0["account_id"] = setup.idmap["account_id"] or setup.idmap["account01"]
    local api_key_ref01_data_dt0_loaded, err = api_key_ref01_ent:load(api_key_ref01_match_dt0, nil)
    assert.is_nil(err)
    local api_key_ref01_data_dt0_load_result = helpers.to_map(type(api_key_ref01_data_dt0_loaded) == 'table' and api_key_ref01_data_dt0_loaded.data_get and api_key_ref01_data_dt0_loaded:data_get() or api_key_ref01_data_dt0_loaded)
    assert.is_not_nil(api_key_ref01_data_dt0_load_result)
    assert.is_true(runner.live_same_id(api_key_ref01_data_dt0_load_result["id"], api_key_ref01_data["id"]))

      return
    end

    if setup.live then
      for _, _live_key in ipairs({"account01"}) do
        if setup.synthetic_only or setup.idmap[_live_key] == nil then
          runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: needs " .. _live_key .. " via BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID")
        end
      end
    end
    local client = setup.client

    if setup.live then
      runner.live_pace()
    end
    -- CREATE
    local api_key_ref01_ent = client:ApiKey(nil)
    local api_key_ref01_data = helpers.to_map(vs.getprop(
      vs.getpath(setup.data, "new.api_key"), "api_key_ref01"))
    api_key_ref01_data["account_id"] = setup.idmap["account01"]

    local api_key_ref01_data_result, err = api_key_ref01_ent:create(api_key_ref01_data, nil)
    assert.is_nil(err)
    api_key_ref01_data = helpers.to_map(type(api_key_ref01_data_result) == 'table' and api_key_ref01_data_result.data_get and api_key_ref01_data_result:data_get() or api_key_ref01_data_result)
    assert.is_not_nil(api_key_ref01_data)
    assert.is_not_nil(api_key_ref01_data["id"])

    if setup.live then
      runner.live_pace()
    end
    -- LIST
    local api_key_ref01_match = {
      ["account_id"] = setup.idmap["account01"],
    }

    local api_key_ref01_list_result, err = api_key_ref01_ent:list(api_key_ref01_match, nil)
    assert.is_nil(err)
    assert.is_table(api_key_ref01_list_result)

    local found_item = vs.select(
      runner.entity_list_to_data(api_key_ref01_list_result),
      { id = api_key_ref01_data["id"] })
    assert.is_false(vs.isempty(found_item))

    if setup.live then
      runner.live_pace()
    end
    -- UPDATE
    local api_key_ref01_data_up0_up = {
      id = api_key_ref01_data["id"],
      ["account_id"] = setup.idmap["account_id"],
    }

    local api_key_ref01_markdef_up0_name = "expiresAt"
    local api_key_ref01_markdef_up0_value = "Mark01-api_key_ref01_" .. tostring(setup.now)
    api_key_ref01_data_up0_up[api_key_ref01_markdef_up0_name] = api_key_ref01_markdef_up0_value

    local api_key_ref01_resdata_up0_result, err = api_key_ref01_ent:update(api_key_ref01_data_up0_up, nil)
    assert.is_nil(err)
    local api_key_ref01_resdata_up0 = helpers.to_map(type(api_key_ref01_resdata_up0_result) == 'table' and api_key_ref01_resdata_up0_result.data_get and api_key_ref01_resdata_up0_result:data_get() or api_key_ref01_resdata_up0_result)
    assert.is_not_nil(api_key_ref01_resdata_up0)
    assert.is_true(runner.live_same_id(api_key_ref01_resdata_up0["id"], api_key_ref01_data_up0_up["id"]))
    assert.are.equal(api_key_ref01_resdata_up0[api_key_ref01_markdef_up0_name], api_key_ref01_markdef_up0_value)

    if setup.live then
      runner.live_pace()
    end
    -- LOAD
    local api_key_ref01_match_dt0 = {
      id = api_key_ref01_data["id"],
    }
    api_key_ref01_match_dt0["account_id"] = setup.idmap["account_id"] or setup.idmap["account01"]
    local api_key_ref01_data_dt0_loaded, err = api_key_ref01_ent:load(api_key_ref01_match_dt0, nil)
    assert.is_nil(err)
    local api_key_ref01_data_dt0_load_result = helpers.to_map(type(api_key_ref01_data_dt0_loaded) == 'table' and api_key_ref01_data_dt0_loaded.data_get and api_key_ref01_data_dt0_loaded:data_get() or api_key_ref01_data_dt0_loaded)
    assert.is_not_nil(api_key_ref01_data_dt0_load_result)
    assert.is_true(runner.live_same_id(api_key_ref01_data_dt0_load_result["id"], api_key_ref01_data["id"]))

    if setup.live then
      runner.live_pace()
    end
    -- REMOVE
    local api_key_ref01_match_rm0 = {
      id = api_key_ref01_data["id"],
    }
    api_key_ref01_match_rm0["account_id"] = setup.idmap["account_id"] or setup.idmap["account01"]
    local _, err = api_key_ref01_ent:remove(api_key_ref01_match_rm0, nil)
    assert.is_nil(err)

    if setup.live then
      runner.live_pace()
    end
    -- LIST
    local api_key_ref01_match_rt0 = {
      ["account_id"] = setup.idmap["account01"],
    }

    local api_key_ref01_list_rt0_result, err = api_key_ref01_ent:list(api_key_ref01_match_rt0, nil)
    assert.is_nil(err)
    assert.is_table(api_key_ref01_list_rt0_result)

    local not_found_item = vs.select(
      runner.entity_list_to_data(api_key_ref01_list_rt0_result),
      { id = api_key_ref01_data["id"] })
    assert.is_true(vs.isempty(not_found_item))

  end)
end)

function api_key_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/api_key/ApiKeyTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read api_key test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "api_key01", "api_key02", "api_key03", "account01", "account02", "account03" },
    {
      ["`$PACK`"] = { "", {
        ["`$KEY`"] = "`$COPY`",
        ["`$VAL`"] = { "`$FORMAT`", "upper", "`$COPY`" },
      }},
    }
  )

  -- Whether *_ENTID supplied the idmap, read before env_override consumes
  -- it: without it, the ids a live flow binds are the fixture's synthetic ones.
  local entid_env_raw = os.getenv("BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID"] = idmap,
    ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
    ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
    ["BLUEFIN_PAYCONEX_APIKEY"] = "",
    ["BLUEFIN_PAYCONEX_SECRET"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID"])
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
        secret = env["BLUEFIN_PAYCONEX_SECRET"],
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
