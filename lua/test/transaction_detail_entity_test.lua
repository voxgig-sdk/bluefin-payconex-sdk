-- TransactionDetail entity test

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


describe("TransactionDetailEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:TransactionDetail(nil)
    assert.is_not_nil(ent)
  end)

  it("should refuse an invalid request", function()
    local config = require("config_shared")()
    if type(config.feature) ~= "table" or config.feature.validate == nil then
      pending("feature not present in this SDK: validate")
      return
    end
    local client = sdk.test(nil, { feature = { validate = { active = true } } })
    local _, err = client:TransactionDetail(nil):load({ ["account_id"] = 1, ["transaction_id"] = "x" }, nil)
    assert.are.equal("validate_failed", type(err) == "table" and err.code or nil)
  end)

  it("should run basic flow", function()
    local setup = transaction_detail_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "transaction_detail." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    if setup.live and os.getenv("VOXGIG_GETONLY_GUARD") == "TRUE" then
      print("LIVE STEP {\"id\":\"transaction_detail.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/payments/{transactionId}\"}")
      pending("Live coverage incomplete: transaction_detail.update.0 excluded (GET-only live run: needs PATCH /api/v4/accounts/{accountId}/payments/{transactionId})")
      return
    end

    if setup.live then
      pending("Live coverage incomplete: the flow has no step to run")
      return
    end

    local client = setup.client

    -- Bootstrap entity data from existing test data.
    local transaction_detail_ref01_data_raw = vs.items(helpers.to_map(
      vs.getpath(setup.data, "existing.transaction_detail")))
    local transaction_detail_ref01_data = nil
    if #transaction_detail_ref01_data_raw > 0 then
      transaction_detail_ref01_data = helpers.to_map(transaction_detail_ref01_data_raw[1][2])
    end

  end)
end)

function transaction_detail_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/transaction_detail/TransactionDetailTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read transaction_detail test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "transaction_detail01", "transaction_detail02", "transaction_detail03", "account01", "account02", "account03" },
    {
      ["`$PACK`"] = { "", {
        ["`$KEY`"] = "`$COPY`",
        ["`$VAL`"] = { "`$FORMAT`", "upper", "`$COPY`" },
      }},
    }
  )

  -- Whether *_ENTID supplied the idmap, read before env_override consumes
  -- it: without it, the ids a live flow binds are the fixture's synthetic ones.
  local entid_env_raw = os.getenv("BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID"] = idmap,
    ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
    ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
    ["BLUEFIN_PAYCONEX_APIKEY"] = "",
    ["BLUEFIN_PAYCONEX_SECRET"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID"])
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
