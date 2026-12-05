# Account entity test (offline, mock transport)

defmodule BluefinPayconex.AccountEntityTest do
  use ExUnit.Case

  test "should create instance" do
    sdk = BluefinPayconex.test()
    ent = BluefinPayconex.account(sdk)
    assert ent != nil
  end
end
