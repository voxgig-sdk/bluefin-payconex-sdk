# IFrameCreateInstance entity test (offline, mock transport)

defmodule BluefinPayconex.IFrameCreateInstanceEntityTest do
  use ExUnit.Case

  alias Voxgig.Struct, as: S

  test "should create instance" do
    sdk = BluefinPayconex.test()
    ent = BluefinPayconex.i_frame_create_instance(sdk)
    assert ent != nil
  end

  test "should refuse an invalid request" do
    if BluefinPayconex.FeatureHarness.has_feature("validate") do
      client = BluefinPayconex.test(nil, S.jm(["feature", S.jm(["validate", S.jm(["active", true])])]))

      err =
        assert_raise BluefinPayconex.Error, fn ->
          BluefinPayconex.Entity.IFrameCreateInstance.create(BluefinPayconex.i_frame_create_instance(client), S.jm(["account_id", 1, "payment_iframe_id", "x", "label", "x"]))
        end

      assert err.code == "validate_failed"
    end
  end
end
