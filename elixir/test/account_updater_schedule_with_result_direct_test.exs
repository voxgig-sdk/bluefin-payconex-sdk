# AccountUpdaterScheduleWithResult direct test (offline, mock system.fetch)

defmodule BluefinPayconex.AccountUpdaterScheduleWithResultDirectTest do
  use ExUnit.Case

  alias Voxgig.Struct, as: S
  alias BluefinPayconex.Helpers, as: H

  # A recording live-mode SDK whose transport returns `canned`, read from `body`.
  defp mk(canned, body) do
    parent = self()

    fetch = fn url, _fetchdef ->
      send(parent, {:called, url})
      {S.jm(["status", 200, "statusText", "OK", "headers", S.jm([]), "json", fn -> canned end, "body", body]), nil}
    end

    BluefinPayconex.new(S.jm(["auth", nil, "base", "http://localhost:8080", "system", S.jm(["fetch", fetch])]))
  end

  test "should direct list account_updater_schedule_with_result" do
    canned = S.jt([S.jm(["id", "direct01"]), S.jm(["id", "direct02"])])
    body = ~s([{"id":"direct01"},{"id":"direct02"}])
    sdk = mk(canned, body)
    res = BluefinPayconex.direct(sdk, H.deep(%{"path" => "/account_updater_schedule_with_result", "method" => "GET", "params" => %{}}))
    assert S.getprop(res, "ok") == true
    assert H.to_int(S.getprop(res, "status")) == 200
    assert S.islist(S.getprop(res, "data"))
    assert S.size(S.getprop(res, "data")) == 2
    assert S.getprop(res, "text") == body
    assert_received {:called, _url}
  end
end
