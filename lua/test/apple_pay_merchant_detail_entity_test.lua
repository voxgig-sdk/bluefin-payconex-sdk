-- ApplePayMerchantDetail entity test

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


describe("ApplePayMerchantDetailEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:ApplePayMerchantDetail(nil)
    assert.is_not_nil(ent)
  end)

  it("should refuse an invalid request", function()
    local config = require("config_shared")()
    if type(config.feature) ~= "table" or config.feature.validate == nil then
      pending("feature not present in this SDK: validate")
      return
    end
    local client = sdk.test(nil, { feature = { validate = { active = true } } })
    local _, err = client:ApplePayMerchantDetail(nil):load({ ["account_id"] = "x" }, nil)
    assert.are.equal("validate_failed", type(err) == "table" and err.code or nil)
  end)

  it("should run basic flow", function()
    local setup = apple_pay_merchant_detail_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({"create", "load"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "apple_pay_merchant_detail." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    if setup.live and os.getenv("VOXGIG_GETONLY_GUARD") == "TRUE" then
      print("LIVE STEP {\"id\":\"apple_pay_merchant_detail.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/applePay/enrollment\"}")
    local client = setup.client

    -- Bootstrap entity data from existing test data.
    local apple_pay_merchant_detail_ref01_data_raw = vs.items(helpers.to_map(
      vs.getpath(setup.data, "existing.apple_pay_merchant_detail")))
    local apple_pay_merchant_detail_ref01_data = nil
    if #apple_pay_merchant_detail_ref01_data_raw > 0 then
      apple_pay_merchant_detail_ref01_data = helpers.to_map(apple_pay_merchant_detail_ref01_data_raw[1][2])
    end

    if setup.live then
      runner.live_pace()
    end
    -- LOAD
    local apple_pay_merchant_detail_ref01_ent = client:ApplePayMerchantDetail(nil)
    local apple_pay_merchant_detail_ref01_match_dt0 = {}
    local apple_pay_merchant_detail_ref01_data_dt0_loaded, err = apple_pay_merchant_detail_ref01_ent:load(apple_pay_merchant_detail_ref01_match_dt0, nil)
    assert.is_nil(err)
    assert.is_not_nil(apple_pay_merchant_detail_ref01_data_dt0_loaded)

      return
    end

    if setup.live then
      for _, _live_key in ipairs({"account01"}) do
        if setup.synthetic_only or setup.idmap[_live_key] == nil then
          runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: needs " .. _live_key .. " via BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID")
        end
      end
    end
    local client = setup.client

    if setup.live then
      runner.live_pace()
    end
    -- CREATE
    local apple_pay_merchant_detail_ref01_ent = client:ApplePayMerchantDetail(nil)
    local apple_pay_merchant_detail_ref01_data = helpers.to_map(vs.getprop(
      vs.getpath(setup.data, "new.apple_pay_merchant_detail"), "apple_pay_merchant_detail_ref01"))
    apple_pay_merchant_detail_ref01_data["account_id"] = setup.idmap["account01"]

    local apple_pay_merchant_detail_ref01_data_result, err = apple_pay_merchant_detail_ref01_ent:create(apple_pay_merchant_detail_ref01_data, nil)
    assert.is_nil(err)
    apple_pay_merchant_detail_ref01_data = helpers.to_map(type(apple_pay_merchant_detail_ref01_data_result) == 'table' and apple_pay_merchant_detail_ref01_data_result.data_get and apple_pay_merchant_detail_ref01_data_result:data_get() or apple_pay_merchant_detail_ref01_data_result)
    assert.is_not_nil(apple_pay_merchant_detail_ref01_data)

    if setup.live then
      runner.live_pace()
    end
    -- LOAD
    local apple_pay_merchant_detail_ref01_match_dt0 = {}
    local apple_pay_merchant_detail_ref01_data_dt0_loaded, err = apple_pay_merchant_detail_ref01_ent:load(apple_pay_merchant_detail_ref01_match_dt0, nil)
    assert.is_nil(err)
    assert.is_not_nil(apple_pay_merchant_detail_ref01_data_dt0_loaded)

  end)
end)

function apple_pay_merchant_detail_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/apple_pay_merchant_detail/ApplePayMerchantDetailTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read apple_pay_merchant_detail test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "apple_pay_merchant_detail01", "apple_pay_merchant_detail02", "apple_pay_merchant_detail03", "account01", "account02", "account03" },
    {
      ["`$PACK`"] = { "", {
        ["`$KEY`"] = "`$COPY`",
        ["`$VAL`"] = { "`$FORMAT`", "upper", "`$COPY`" },
      }},
    }
  )

  -- Whether *_ENTID supplied the idmap, read before env_override consumes
  -- it: without it, the ids a live flow binds are the fixture's synthetic ones.
  local entid_env_raw = os.getenv("BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID"] = idmap,
    ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
    ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
    ["BLUEFIN_PAYCONEX_APIKEY"] = "",
    ["BLUEFIN_PAYCONEX_SECRET"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID"])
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
