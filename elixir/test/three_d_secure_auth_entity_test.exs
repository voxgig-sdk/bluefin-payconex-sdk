# ThreeDSecureAuth entity test (offline, mock transport)

defmodule BluefinPayconex.ThreeDSecureAuthEntityTest do
  use ExUnit.Case

  alias Voxgig.Struct, as: S

  test "should create instance" do
    sdk = BluefinPayconex.test()
    ent = BluefinPayconex.three_d_secure_auth(sdk)
    assert ent != nil
  end

  test "should refuse an invalid request" do
    if BluefinPayconex.FeatureHarness.has_feature("validate") do
      client = BluefinPayconex.test(nil, S.jm(["feature", S.jm(["validate", S.jm(["active", true])])]))

      err =
        assert_raise BluefinPayconex.Error, fn ->
          BluefinPayconex.Entity.ThreeDSecureAuth.create(BluefinPayconex.three_d_secure_auth(client), S.jm(["account_id", 1, "resource_id", "x", "browser", "x", "card", "x", "purchase", "x", "shipping", "x"]))
        end

      assert err.code == "validate_failed"
    end
  end
end
