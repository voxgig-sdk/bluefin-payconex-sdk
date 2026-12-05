# N3D entity test (offline, mock transport)

defmodule BluefinPayconex.N3DEntityTest do
  use ExUnit.Case

  test "should create instance" do
    sdk = BluefinPayconex.test()
    ent = BluefinPayconex.n3_d(sdk)
    assert ent != nil
  end
end
