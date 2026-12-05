# BluefinPayconex SDK feature factory

use strict;
use warnings;

use File::Basename ();
use Cwd ();

my $__dir;
BEGIN { $__dir = File::Basename::dirname(Cwd::abs_path(__FILE__)) }
require(Cwd::abs_path("$__dir/feature/base_feature.pm"));
require(Cwd::abs_path("$__dir/feature/audit_feature.pm"));
require(Cwd::abs_path("$__dir/feature/clienttrack_feature.pm"));
require(Cwd::abs_path("$__dir/feature/debug_feature.pm"));
require(Cwd::abs_path("$__dir/feature/hmac_feature.pm"));
require(Cwd::abs_path("$__dir/feature/idempotency_feature.pm"));
require(Cwd::abs_path("$__dir/feature/log_feature.pm"));
require(Cwd::abs_path("$__dir/feature/metrics_feature.pm"));
require(Cwd::abs_path("$__dir/feature/paging_feature.pm"));
require(Cwd::abs_path("$__dir/feature/ratelimit_feature.pm"));
require(Cwd::abs_path("$__dir/feature/retry_feature.pm"));
require(Cwd::abs_path("$__dir/feature/telemetry_feature.pm"));
require(Cwd::abs_path("$__dir/feature/test_feature.pm"));
require(Cwd::abs_path("$__dir/feature/timeout_feature.pm"));

package BluefinPayconexFeatures;

sub make_feature {
  my ($name) = @_;
  $name = '' unless defined $name;
  return BluefinPayconexBaseFeature->new if 'base' eq $name;
  return BluefinPayconexAuditFeature->new if 'audit' eq $name;
  return BluefinPayconexClienttrackFeature->new if 'clienttrack' eq $name;
  return BluefinPayconexDebugFeature->new if 'debug' eq $name;
  return BluefinPayconexHmacFeature->new if 'hmac' eq $name;
  return BluefinPayconexIdempotencyFeature->new if 'idempotency' eq $name;
  return BluefinPayconexLogFeature->new if 'log' eq $name;
  return BluefinPayconexMetricsFeature->new if 'metrics' eq $name;
  return BluefinPayconexPagingFeature->new if 'paging' eq $name;
  return BluefinPayconexRatelimitFeature->new if 'ratelimit' eq $name;
  return BluefinPayconexRetryFeature->new if 'retry' eq $name;
  return BluefinPayconexTelemetryFeature->new if 'telemetry' eq $name;
  return BluefinPayconexTestFeature->new if 'test' eq $name;
  return BluefinPayconexTimeoutFeature->new if 'timeout' eq $name;
  return BluefinPayconexBaseFeature->new;
}

1;
