<?php
declare(strict_types=1);

// BluefinPayconex SDK feature factory

require_once __DIR__ . '/feature/BaseFeature.php';
require_once __DIR__ . '/feature/AuditFeature.php';
require_once __DIR__ . '/feature/ClienttrackFeature.php';
require_once __DIR__ . '/feature/DebugFeature.php';
require_once __DIR__ . '/feature/HmacFeature.php';
require_once __DIR__ . '/feature/IdempotencyFeature.php';
require_once __DIR__ . '/feature/LogFeature.php';
require_once __DIR__ . '/feature/MetricsFeature.php';
require_once __DIR__ . '/feature/PagingFeature.php';
require_once __DIR__ . '/feature/RatelimitFeature.php';
require_once __DIR__ . '/feature/RetryFeature.php';
require_once __DIR__ . '/feature/TelemetryFeature.php';
require_once __DIR__ . '/feature/TestFeature.php';
require_once __DIR__ . '/feature/TimeoutFeature.php';


class BluefinPayconexFeatures
{
    public static function make_feature(string $name)
    {
        switch ($name) {
            case "base":
                return new BluefinPayconexBaseFeature();
            case "audit":
                return new BluefinPayconexAuditFeature();
            case "clienttrack":
                return new BluefinPayconexClienttrackFeature();
            case "debug":
                return new BluefinPayconexDebugFeature();
            case "hmac":
                return new BluefinPayconexHmacFeature();
            case "idempotency":
                return new BluefinPayconexIdempotencyFeature();
            case "log":
                return new BluefinPayconexLogFeature();
            case "metrics":
                return new BluefinPayconexMetricsFeature();
            case "paging":
                return new BluefinPayconexPagingFeature();
            case "ratelimit":
                return new BluefinPayconexRatelimitFeature();
            case "retry":
                return new BluefinPayconexRetryFeature();
            case "telemetry":
                return new BluefinPayconexTelemetryFeature();
            case "test":
                return new BluefinPayconexTestFeature();
            case "timeout":
                return new BluefinPayconexTimeoutFeature();
            default:
                return new BluefinPayconexBaseFeature();
        }
    }

    /**
     * Does a generated feature class back this name? False for a name only
     * an options extend instance can supply (the station adopt path) - the
     * constructor uses this to skip make_feature for such names instead of
     * adding a stray BaseFeature.
     */
    public static function has_feature(string $name): bool
    {
        switch ($name) {
            case "base":
            case "audit":
            case "clienttrack":
            case "debug":
            case "hmac":
            case "idempotency":
            case "log":
            case "metrics":
            case "paging":
            case "ratelimit":
            case "retry":
            case "telemetry":
            case "test":
            case "timeout":
                return true;
            default:
                return false;
        }
    }
}
