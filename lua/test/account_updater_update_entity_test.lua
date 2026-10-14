-- AccountUpdaterUpdate entity test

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


describe("AccountUpdaterUpdateEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:AccountUpdaterUpdate(nil)
    assert.is_not_nil(ent)
  end)

  it("should refuse an invalid request", function()
    local config = require("config_shared")()
    if type(config.feature) ~= "table" or config.feature.validate == nil then
      pending("feature not present in this SDK: validate")
      return
    end
    local client = sdk.test(nil, { feature = { validate = { active = true } } })
    local _, err = client:AccountUpdaterUpdate(nil):load({ ["account_id"] = 1, ["id"] = "x" }, nil)
    assert.are.equal("validate_failed", type(err) == "table" and err.code or nil)
  end)

  it("should run basic flow", function()
    local setup = account_updater_update_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({"load"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "account_updater_update." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    if setup.live then
      runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: " .. "the flow loads a account_updater_update record it has no list to find")
    end
    local client = setup.client

    -- Bootstrap entity data from existing test data.
    local account_updater_update_ref01_data_raw = vs.items(helpers.to_map(
      vs.getpath(setup.data, "existing.account_updater_update")))
    local account_updater_update_ref01_data = nil
    if #account_updater_update_ref01_data_raw > 0 then
      account_updater_update_ref01_data = helpers.to_map(account_updater_update_ref01_data_raw[1][2])
    end

    -- LOAD
    local account_updater_update_ref01_ent = client:AccountUpdaterUpdate(nil)
    local account_updater_update_ref01_match_dt0 = {
      id = account_updater_update_ref01_data["id"],
    }
    account_updater_update_ref01_match_dt0["account_id"] = setup.idmap["account_id"] or setup.idmap["account01"]
    local account_updater_update_ref01_data_dt0_loaded, err = account_updater_update_ref01_ent:load(account_updater_update_ref01_match_dt0, nil)
    assert.is_nil(err)
    local account_updater_update_ref01_data_dt0_load_result = helpers.to_map(type(account_updater_update_ref01_data_dt0_loaded) == 'table' and account_updater_update_ref01_data_dt0_loaded.data_get and account_updater_update_ref01_data_dt0_loaded:data_get() or account_updater_update_ref01_data_dt0_loaded)
    assert.is_not_nil(account_updater_update_ref01_data_dt0_load_result)
    assert.are.equal(account_updater_update_ref01_data_dt0_load_result["id"], account_updater_update_ref01_data["id"])

  end)
end)

function account_updater_update_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/account_updater_update/AccountUpdaterUpdateTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read account_updater_update test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "account_updater_update01", "account_updater_update02", "account_updater_update03", "account01" },
    {
      ["`$PACK`"] = { "", {
        ["`$KEY`"] = "`$COPY`",
        ["`$VAL`"] = { "`$FORMAT`", "upper", "`$COPY`" },
      }},
    }
  )

  -- Whether *_ENTID supplied the idmap, read before env_override consumes
  -- it: without it, the ids a live flow binds are the fixture's synthetic ones.
  local entid_env_raw = os.getenv("BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID"] = idmap,
    ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
    ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
    ["BLUEFIN_PAYCONEX_APIKEY"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID"])
  if idmap_resolved == nil then
    idmap_resolved = helpers.to_map(idmap)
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
