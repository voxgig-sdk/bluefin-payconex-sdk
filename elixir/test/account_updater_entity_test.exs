# AccountUpdater entity test (offline, mock transport)

defmodule BluefinPayconex.AccountUpdaterEntityTest do
  use ExUnit.Case

  alias Voxgig.Struct, as: S

  test "should create instance" do
    sdk = BluefinPayconex.test()
    ent = BluefinPayconex.account_updater(sdk)
    assert ent != nil
  end

  test "should refuse an invalid request" do
    if BluefinPayconex.FeatureHarness.has_feature("validate") do
      client = BluefinPayconex.test(nil, S.jm(["feature", S.jm(["validate", S.jm(["active", true])])]))

      err =
        assert_raise BluefinPayconex.Error, fn ->
          BluefinPayconex.Entity.AccountUpdater.remove(BluefinPayconex.account_updater(client), S.jm(["account_id", 1, "subscription_id", "x"]))
        end

      assert err.code == "validate_failed"
    end
  end
end
