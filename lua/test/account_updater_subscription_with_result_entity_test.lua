-- AccountUpdaterSubscriptionWithResult entity test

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


describe("AccountUpdaterSubscriptionWithResultEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:AccountUpdaterSubscriptionWithResult(nil)
    assert.is_not_nil(ent)
  end)

  it("should refuse an invalid request", function()
    local config = require("config_shared")()
    if type(config.feature) ~= "table" or config.feature.validate == nil then
      pending("feature not present in this SDK: validate")
      return
    end
    local client = sdk.test(nil, { feature = { validate = { active = true } } })
    local _, err = client:AccountUpdaterSubscriptionWithResult(nil):load({ ["account_id"] = 1, ["subscription_id"] = "x" }, nil)
    assert.are.equal("validate_failed", type(err) == "table" and err.code or nil)
  end)

  it("should run basic flow", function()
    local setup = account_updater_subscription_with_result_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({"create", "update", "load"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "account_updater_subscription_with_result." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    if setup.live then
      for _, _live_key in ipairs({"account01", "subscription01"}) do
        if setup.synthetic_only or setup.idmap[_live_key] == nil then
          runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: needs " .. _live_key .. " via BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID")
        end
      end
    end
    local client = setup.client

    -- CREATE
    local account_updater_subscription_with_result_ref01_ent = client:AccountUpdaterSubscriptionWithResult(nil)
    local account_updater_subscription_with_result_ref01_data = helpers.to_map(vs.getprop(
      vs.getpath(setup.data, "new.account_updater_subscription_with_result"), "account_updater_subscription_with_result_ref01"))
    account_updater_subscription_with_result_ref01_data["account_id"] = setup.idmap["account01"]
    account_updater_subscription_with_result_ref01_data["subscription_id"] = setup.idmap["subscription01"]

    local account_updater_subscription_with_result_ref01_data_result, err = account_updater_subscription_with_result_ref01_ent:create(account_updater_subscription_with_result_ref01_data, nil)
    assert.is_nil(err)
    account_updater_subscription_with_result_ref01_data = helpers.to_map(type(account_updater_subscription_with_result_ref01_data_result) == 'table' and account_updater_subscription_with_result_ref01_data_result.data_get and account_updater_subscription_with_result_ref01_data_result:data_get() or account_updater_subscription_with_result_ref01_data_result)
    assert.is_not_nil(account_updater_subscription_with_result_ref01_data)
    assert.is_not_nil(account_updater_subscription_with_result_ref01_data["id"])

    -- UPDATE
    local account_updater_subscription_with_result_ref01_data_up0_up = {
      id = account_updater_subscription_with_result_ref01_data["id"],
      ["account_id"] = setup.idmap["account_id"],
    }

    local account_updater_subscription_with_result_ref01_markdef_up0_name = "createdAt"
    local account_updater_subscription_with_result_ref01_markdef_up0_value = "Mark01-account_updater_subscription_with_result_ref01_" .. tostring(setup.now)
    account_updater_subscription_with_result_ref01_data_up0_up[account_updater_subscription_with_result_ref01_markdef_up0_name] = account_updater_subscription_with_result_ref01_markdef_up0_value

    local account_updater_subscription_with_result_ref01_resdata_up0_result, err = account_updater_subscription_with_result_ref01_ent:update(account_updater_subscription_with_result_ref01_data_up0_up, nil)
    assert.is_nil(err)
    local account_updater_subscription_with_result_ref01_resdata_up0 = helpers.to_map(type(account_updater_subscription_with_result_ref01_resdata_up0_result) == 'table' and account_updater_subscription_with_result_ref01_resdata_up0_result.data_get and account_updater_subscription_with_result_ref01_resdata_up0_result:data_get() or account_updater_subscription_with_result_ref01_resdata_up0_result)
    assert.is_not_nil(account_updater_subscription_with_result_ref01_resdata_up0)
    assert.are.equal(account_updater_subscription_with_result_ref01_resdata_up0["id"], account_updater_subscription_with_result_ref01_data_up0_up["id"])
    assert.are.equal(account_updater_subscription_with_result_ref01_resdata_up0[account_updater_subscription_with_result_ref01_markdef_up0_name], account_updater_subscription_with_result_ref01_markdef_up0_value)

    -- LOAD
    local account_updater_subscription_with_result_ref01_match_dt0 = {
      id = account_updater_subscription_with_result_ref01_data["id"],
    }
    account_updater_subscription_with_result_ref01_match_dt0["account_id"] = setup.idmap["account_id"] or setup.idmap["account01"]
    local account_updater_subscription_with_result_ref01_data_dt0_loaded, err = account_updater_subscription_with_result_ref01_ent:load(account_updater_subscription_with_result_ref01_match_dt0, nil)
    assert.is_nil(err)
    local account_updater_subscription_with_result_ref01_data_dt0_load_result = helpers.to_map(type(account_updater_subscription_with_result_ref01_data_dt0_loaded) == 'table' and account_updater_subscription_with_result_ref01_data_dt0_loaded.data_get and account_updater_subscription_with_result_ref01_data_dt0_loaded:data_get() or account_updater_subscription_with_result_ref01_data_dt0_loaded)
    assert.is_not_nil(account_updater_subscription_with_result_ref01_data_dt0_load_result)
    assert.are.equal(account_updater_subscription_with_result_ref01_data_dt0_load_result["id"], account_updater_subscription_with_result_ref01_data["id"])

  end)
end)

function account_updater_subscription_with_result_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/account_updater_subscription_with_result/AccountUpdaterSubscriptionWithResultTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read account_updater_subscription_with_result test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "account_updater_subscription_with_result01", "account_updater_subscription_with_result02", "account_updater_subscription_with_result03", "account01", "subscription01" },
    {
      ["`$PACK`"] = { "", {
        ["`$KEY`"] = "`$COPY`",
        ["`$VAL`"] = { "`$FORMAT`", "upper", "`$COPY`" },
      }},
    }
  )

  -- Whether *_ENTID supplied the idmap, read before env_override consumes
  -- it: without it, the ids a live flow binds are the fixture's synthetic ones.
  local entid_env_raw = os.getenv("BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID"] = idmap,
    ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
    ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
    ["BLUEFIN_PAYCONEX_APIKEY"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID"])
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
