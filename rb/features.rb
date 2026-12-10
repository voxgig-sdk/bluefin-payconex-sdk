# BluefinPayconex SDK feature factory

require_relative 'feature/base_feature'
require_relative 'feature/audit_feature'
require_relative 'feature/clienttrack_feature'
require_relative 'feature/debug_feature'
require_relative 'feature/hmac_feature'
require_relative 'feature/idempotency_feature'
require_relative 'feature/log_feature'
require_relative 'feature/metrics_feature'
require_relative 'feature/paging_feature'
require_relative 'feature/ratelimit_feature'
require_relative 'feature/retry_feature'
require_relative 'feature/telemetry_feature'
require_relative 'feature/test_feature'
require_relative 'feature/timeout_feature'


module BluefinPayconexFeatures
  def self.make_feature(name)
    case name
    when "base"
      BluefinPayconexBaseFeature.new
    when "audit"
      BluefinPayconexAuditFeature.new
    when "clienttrack"
      BluefinPayconexClienttrackFeature.new
    when "debug"
      BluefinPayconexDebugFeature.new
    when "hmac"
      BluefinPayconexHmacFeature.new
    when "idempotency"
      BluefinPayconexIdempotencyFeature.new
    when "log"
      BluefinPayconexLogFeature.new
    when "metrics"
      BluefinPayconexMetricsFeature.new
    when "paging"
      BluefinPayconexPagingFeature.new
    when "ratelimit"
      BluefinPayconexRatelimitFeature.new
    when "retry"
      BluefinPayconexRetryFeature.new
    when "telemetry"
      BluefinPayconexTelemetryFeature.new
    when "test"
      BluefinPayconexTestFeature.new
    when "timeout"
      BluefinPayconexTimeoutFeature.new
    else
      BluefinPayconexBaseFeature.new
    end
  end
end
