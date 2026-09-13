-- ThreeDSecureBrowserInit entity test

local json = require("dkjson")
local vs = require("utility.struct.struct")
local sdk = require("bluefin-payconex_sdk")
local helpers = require("core.helpers")
local runner = require("test.runner")

local _test_dir = debug.getinfo(1, "S").source:match("^@(.+/)")  or "./"

describe("ThreeDSecureBrowserInitEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:ThreeDSecureBrowserInit(nil)
    assert.is_not_nil(ent)
  end)

  it("should run basic flow", function()
    local setup = three_d_secure_browser_init_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({"create"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "three_d_secure_browser_init." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    -- The basic flow consumes synthetic IDs from the fixture. In live mode
    -- without an *_ENTID env override, those IDs hit the live API and 4xx.
    if setup.synthetic_only then
      pending("live entity test uses synthetic IDs from fixture — set BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID JSON to run live")
      return
    end
    local client = setup.client

    -- CREATE
    local three_d_secure_browser_init_ref01_ent = client:ThreeDSecureBrowserInit(nil)
    local three_d_secure_browser_init_ref01_data = helpers.to_map(vs.getprop(
      vs.getpath(setup.data, "new.three_d_secure_browser_init"), "three_d_secure_browser_init_ref01"))
    three_d_secure_browser_init_ref01_data["account_id"] = setup.idmap["account01"]

    local three_d_secure_browser_init_ref01_data_result, err = three_d_secure_browser_init_ref01_ent:create(three_d_secure_browser_init_ref01_data, nil)
    assert.is_nil(err)
    three_d_secure_browser_init_ref01_data = helpers.to_map(type(three_d_secure_browser_init_ref01_data_result) == 'table' and three_d_secure_browser_init_ref01_data_result.data_get and three_d_secure_browser_init_ref01_data_result:data_get() or three_d_secure_browser_init_ref01_data_result)
    assert.is_not_nil(three_d_secure_browser_init_ref01_data)

  end)
end)

function three_d_secure_browser_init_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/three_d_secure_browser_init/ThreeDSecureBrowserInitTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read three_d_secure_browser_init test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "three_d_secure_browser_init01", "three_d_secure_browser_init02", "three_d_secure_browser_init03", "account01", "account02", "account03" },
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
  local entid_env_raw = os.getenv("BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID"] = idmap,
    ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
    ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
    ["BLUEFIN_PAYCONEX_APIKEY"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID"])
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
