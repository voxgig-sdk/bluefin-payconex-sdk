# BluefinPayconex SDK feature factory

from bluefinpayconex_sdk.feature.base_feature import BluefinPayconexBaseFeature
from bluefinpayconex_sdk.feature.audit_feature import BluefinPayconexAuditFeature
from bluefinpayconex_sdk.feature.clienttrack_feature import BluefinPayconexClienttrackFeature
from bluefinpayconex_sdk.feature.debug_feature import BluefinPayconexDebugFeature
from bluefinpayconex_sdk.feature.hmac_feature import BluefinPayconexHmacFeature
from bluefinpayconex_sdk.feature.idempotency_feature import BluefinPayconexIdempotencyFeature
from bluefinpayconex_sdk.feature.log_feature import BluefinPayconexLogFeature
from bluefinpayconex_sdk.feature.metrics_feature import BluefinPayconexMetricsFeature
from bluefinpayconex_sdk.feature.paging_feature import BluefinPayconexPagingFeature
from bluefinpayconex_sdk.feature.ratelimit_feature import BluefinPayconexRatelimitFeature
from bluefinpayconex_sdk.feature.retry_feature import BluefinPayconexRetryFeature
from bluefinpayconex_sdk.feature.telemetry_feature import BluefinPayconexTelemetryFeature
from bluefinpayconex_sdk.feature.test_feature import BluefinPayconexTestFeature
from bluefinpayconex_sdk.feature.timeout_feature import BluefinPayconexTimeoutFeature


_FEATURES = {
    "base": lambda: BluefinPayconexBaseFeature(),
    "audit": lambda: BluefinPayconexAuditFeature(),
    "clienttrack": lambda: BluefinPayconexClienttrackFeature(),
    "debug": lambda: BluefinPayconexDebugFeature(),
    "hmac": lambda: BluefinPayconexHmacFeature(),
    "idempotency": lambda: BluefinPayconexIdempotencyFeature(),
    "log": lambda: BluefinPayconexLogFeature(),
    "metrics": lambda: BluefinPayconexMetricsFeature(),
    "paging": lambda: BluefinPayconexPagingFeature(),
    "ratelimit": lambda: BluefinPayconexRatelimitFeature(),
    "retry": lambda: BluefinPayconexRetryFeature(),
    "telemetry": lambda: BluefinPayconexTelemetryFeature(),
    "test": lambda: BluefinPayconexTestFeature(),
    "timeout": lambda: BluefinPayconexTimeoutFeature(),
}


def _make_feature(name):
    factory = _FEATURES.get(name)
    if factory is not None:
        return factory()
    return _FEATURES["base"]()


# True when this SDK was generated with the named feature class - the
# constructor's tolerance for extend-carried features reads this (an
# active name with no generated class must not become a BaseFeature
# stray when an extend instance carries it).
def _has_feature(name):
    return name in _FEATURES
