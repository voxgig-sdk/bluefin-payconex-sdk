-- Subscription entity test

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


describe("SubscriptionEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:Subscription(nil)
    assert.is_not_nil(ent)
  end)

  it("should refuse an invalid request", function()
    local config = require("config_shared")()
    if type(config.feature) ~= "table" or config.feature.validate == nil then
      pending("feature not present in this SDK: validate")
      return
    end
    local client = sdk.test(nil, { feature = { validate = { active = true } } })
    local _, err = client:Subscription(nil):load({ ["account_id"] = 1, ["id"] = "x" }, nil)
    assert.are.equal("validate_failed", type(err) == "table" and err.code or nil)
  end)

  it("should run basic flow", function()
    local setup = subscription_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({"update", "load"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "subscription." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    if setup.live and os.getenv("VOXGIG_GETONLY_GUARD") == "TRUE" then
      print("LIVE STEP {\"id\":\"subscription.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}\"}")
    if setup.live then
      for _live_key, _live_ex in pairs({["account01"] = 120615523104, ["subscription01"] = "css_42ffe2fd59e74d719970f1c966430323"}) do
        if setup.synthetic_only or setup.idmap[_live_key] == nil then
          setup.idmap[_live_key] = _live_ex
        end
      end
    end
    local client = setup.client
    if setup.live then
      runner.live_existing(pending, setup, LIVE_STRICT, "subscription", function()
        return { { id = setup.idmap["subscription01"] } }
      end, "id", setup.idmap["subscription01"])
    end

    -- Bootstrap entity data from existing test data.
    local subscription_ref01_data_raw = vs.items(helpers.to_map(
      vs.getpath(setup.data, "existing.subscription")))
    local subscription_ref01_data = nil
    if #subscription_ref01_data_raw > 0 then
      subscription_ref01_data = helpers.to_map(subscription_ref01_data_raw[1][2])
    end

    if setup.live then
      runner.live_pace()
    end
    -- LOAD
    local subscription_ref01_ent = client:Subscription(nil)
    local subscription_ref01_match_dt0 = {
      id = subscription_ref01_data["id"],
    }
    subscription_ref01_match_dt0["account_id"] = setup.idmap["account_id"] or setup.idmap["account01"]
    local subscription_ref01_data_dt0_loaded, err = subscription_ref01_ent:load(subscription_ref01_match_dt0, nil)
    assert.is_nil(err)
    local subscription_ref01_data_dt0_load_result = helpers.to_map(type(subscription_ref01_data_dt0_loaded) == 'table' and subscription_ref01_data_dt0_loaded.data_get and subscription_ref01_data_dt0_loaded:data_get() or subscription_ref01_data_dt0_loaded)
    assert.is_not_nil(subscription_ref01_data_dt0_load_result)
    assert.is_true(runner.live_same_id(subscription_ref01_data_dt0_load_result["id"], subscription_ref01_data["id"]))

      return
    end

    if setup.live then
      for _, _live_key in ipairs({"account01"}) do
        if setup.synthetic_only or setup.idmap[_live_key] == nil then
          runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: needs " .. _live_key .. " via BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID")
        end
      end
    end
    if setup.live then
      runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: " .. "the flow updates a subscription record it did not create")
    end
    local client = setup.client

    -- Bootstrap entity data from existing test data.
    local subscription_ref01_data_raw = vs.items(helpers.to_map(
      vs.getpath(setup.data, "existing.subscription")))
    local subscription_ref01_data = nil
    if #subscription_ref01_data_raw > 0 then
      subscription_ref01_data = helpers.to_map(subscription_ref01_data_raw[1][2])
    end

    if setup.live then
      runner.live_pace()
    end
    -- UPDATE
    local subscription_ref01_ent = client:Subscription(nil)
    local subscription_ref01_data_up0_up = {
      id = subscription_ref01_data["id"],
      ["account_id"] = setup.idmap["account_id"],
    }

    local subscription_ref01_markdef_up0_name = "createdAt"
    local subscription_ref01_markdef_up0_value = "Mark01-subscription_ref01_" .. tostring(setup.now)
    subscription_ref01_data_up0_up[subscription_ref01_markdef_up0_name] = subscription_ref01_markdef_up0_value

    local subscription_ref01_resdata_up0_result, err = subscription_ref01_ent:update(subscription_ref01_data_up0_up, nil)
    assert.is_nil(err)
    local subscription_ref01_resdata_up0 = helpers.to_map(type(subscription_ref01_resdata_up0_result) == 'table' and subscription_ref01_resdata_up0_result.data_get and subscription_ref01_resdata_up0_result:data_get() or subscription_ref01_resdata_up0_result)
    assert.is_not_nil(subscription_ref01_resdata_up0)
    assert.is_true(runner.live_same_id(subscription_ref01_resdata_up0["id"], subscription_ref01_data_up0_up["id"]))
    assert.are.equal(subscription_ref01_resdata_up0[subscription_ref01_markdef_up0_name], subscription_ref01_markdef_up0_value)

    if setup.live then
      runner.live_pace()
    end
    -- LOAD
    local subscription_ref01_match_dt0 = {
      id = subscription_ref01_data["id"],
    }
    subscription_ref01_match_dt0["account_id"] = setup.idmap["account_id"] or setup.idmap["account01"]
    local subscription_ref01_data_dt0_loaded, err = subscription_ref01_ent:load(subscription_ref01_match_dt0, nil)
    assert.is_nil(err)
    local subscription_ref01_data_dt0_load_result = helpers.to_map(type(subscription_ref01_data_dt0_loaded) == 'table' and subscription_ref01_data_dt0_loaded.data_get and subscription_ref01_data_dt0_loaded:data_get() or subscription_ref01_data_dt0_loaded)
    assert.is_not_nil(subscription_ref01_data_dt0_load_result)
    assert.is_true(runner.live_same_id(subscription_ref01_data_dt0_load_result["id"], subscription_ref01_data["id"]))

  end)
end)

function subscription_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/subscription/SubscriptionTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read subscription test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "subscription01", "subscription02", "subscription03", "account01", "account02", "account03" },
    {
      ["`$PACK`"] = { "", {
        ["`$KEY`"] = "`$COPY`",
        ["`$VAL`"] = { "`$FORMAT`", "upper", "`$COPY`" },
      }},
    }
  )

  -- Whether *_ENTID supplied the idmap, read before env_override consumes
  -- it: without it, the ids a live flow binds are the fixture's synthetic ones.
  local entid_env_raw = os.getenv("BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"] = idmap,
    ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
    ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
    ["BLUEFIN_PAYCONEX_APIKEY"] = "",
    ["BLUEFIN_PAYCONEX_SECRET"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"])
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
