# AccountUpdaterUpdate entity test (offline, mock transport)

defmodule BluefinPayconex.AccountUpdaterUpdateEntityTest do
  use ExUnit.Case

  alias Voxgig.Struct, as: S

  test "should create instance" do
    sdk = BluefinPayconex.test()
    ent = BluefinPayconex.account_updater_update(sdk)
    assert ent != nil
  end

  test "should refuse an invalid request" do
    if BluefinPayconex.FeatureHarness.has_feature("validate") do
      client = BluefinPayconex.test(nil, S.jm(["feature", S.jm(["validate", S.jm(["active", true])])]))

      err =
        assert_raise BluefinPayconex.Error, fn ->
          BluefinPayconex.Entity.AccountUpdaterUpdate.list(BluefinPayconex.account_updater_update(client), S.jm(["account_id", 1, "update_id", "x"]))
        end

      assert err.code == "validate_failed"
    end
  end
end
