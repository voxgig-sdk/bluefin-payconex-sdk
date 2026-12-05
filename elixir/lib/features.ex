# BluefinPayconex SDK feature factory

defmodule BluefinPayconex.Features do
  def make_feature(name) do
    case name do
      "audit" -> BluefinPayconex.Feature.Audit.new()
      "clienttrack" -> BluefinPayconex.Feature.Clienttrack.new()
      "debug" -> BluefinPayconex.Feature.Debug.new()
      "hmac" -> BluefinPayconex.Feature.Hmac.new()
      "idempotency" -> BluefinPayconex.Feature.Idempotency.new()
      "log" -> BluefinPayconex.Feature.Log.new()
      "metrics" -> BluefinPayconex.Feature.Metrics.new()
      "paging" -> BluefinPayconex.Feature.Paging.new()
      "ratelimit" -> BluefinPayconex.Feature.Ratelimit.new()
      "retry" -> BluefinPayconex.Feature.Retry.new()
      "telemetry" -> BluefinPayconex.Feature.Telemetry.new()
      "test" -> BluefinPayconex.Feature.Test.new()
      "timeout" -> BluefinPayconex.Feature.Timeout.new()
      _ -> BluefinPayconex.Feature.new()
    end
  end
end
