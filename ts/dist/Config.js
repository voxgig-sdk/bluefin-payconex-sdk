"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.FEATURE_PLUGINS = exports.config = void 0;
const AuditFeature_1 = require("./feature/audit/AuditFeature");
const ClienttrackFeature_1 = require("./feature/clienttrack/ClienttrackFeature");
const DebugFeature_1 = require("./feature/debug/DebugFeature");
const IdempotencyFeature_1 = require("./feature/idempotency/IdempotencyFeature");
const LogFeature_1 = require("./feature/log/LogFeature");
const MetricsFeature_1 = require("./feature/metrics/MetricsFeature");
const PagingFeature_1 = require("./feature/paging/PagingFeature");
const RatelimitFeature_1 = require("./feature/ratelimit/RatelimitFeature");
const RetryFeature_1 = require("./feature/retry/RetryFeature");
const TelemetryFeature_1 = require("./feature/telemetry/TelemetryFeature");
const TestFeature_1 = require("./feature/test/TestFeature");
const TimeoutFeature_1 = require("./feature/timeout/TimeoutFeature");
const FEATURE_CLASS = {
    audit: AuditFeature_1.AuditFeature,
    clienttrack: ClienttrackFeature_1.ClienttrackFeature,
    debug: DebugFeature_1.DebugFeature,
    idempotency: IdempotencyFeature_1.IdempotencyFeature,
    log: LogFeature_1.LogFeature,
    metrics: MetricsFeature_1.MetricsFeature,
    paging: PagingFeature_1.PagingFeature,
    ratelimit: RatelimitFeature_1.RatelimitFeature,
    retry: RetryFeature_1.RetryFeature,
    telemetry: TelemetryFeature_1.TelemetryFeature,
    test: TestFeature_1.TestFeature,
    timeout: TimeoutFeature_1.TimeoutFeature,
};
// Per-feature plugin DEFINITIONS (voxgig/plugin `Definition` values), from
// the model's active plugin groups. A feature that takes a `plugins` option
// (secrets over sekreto) reads its own entry; a feature with no plugins has
// none. Named imports above make each definition statically reachable, so
// an SDK carries exactly the plugin modules its model selects — the same
// leanness the old side-effect registry imports bought, without a registry.
const FEATURE_PLUGINS = {};
exports.FEATURE_PLUGINS = FEATURE_PLUGINS;
class Config {
    makeFeature(fn) {
        const fc = FEATURE_CLASS[fn];
        const fi = new fc();
        // TODO: errors etc
        return fi;
    }
    // False for a feature added at runtime via options.extend (station's
    // adopt path) - the constructor uses this to skip makeFeature for names
    // no generated class backs.
    hasFeature(fn) {
        return null != FEATURE_CLASS[fn];
    }
    main = {
        name: 'BluefinPayconex',
        slug: "bluefin-payconex",
        version: "0.1.1",
        target: "ts",
    };
    feature = {
        audit: {
            "options": {
                "active": false,
                "actor": "anonymous",
                "max": 1000
            },
            "optspec": {
                "now": "`$FUNCTION`",
                "sink": "`$FUNCTION`"
            },
            "strict": false,
            "transport": "none"
        },
        clienttrack: {
            "options": {
                "active": false,
                "clientVersion": "0.0.1"
            },
            "optspec": {
                "clientName": "`$STRING`",
                "clientVersion": "`$STRING`",
                "headers": "`$MAP`",
                "idgen": "`$FUNCTION`",
                "sessionId": "`$STRING`"
            },
            "strict": false,
            "transport": "none"
        },
        debug: {
            "options": {
                "active": false,
                "max": 100,
                "redact": [
                    "authorization",
                    "cookie",
                    "set-cookie",
                    "api-key",
                    "apikey",
                    "x-api-key",
                    "idempotency-key"
                ]
            },
            "optspec": {
                "now": "`$FUNCTION`",
                "onEntry": "`$FUNCTION`"
            },
            "strict": false,
            "transport": "none"
        },
        idempotency: {
            "options": {
                "active": false,
                "header": "Idempotency-Key",
                "methods": [
                    "POST",
                    "PUT",
                    "PATCH",
                    "DELETE"
                ],
                "ops": [
                    "create",
                    "update",
                    "remove"
                ]
            },
            "optspec": {
                "keygen": "`$FUNCTION`"
            },
            "strict": false,
            "transport": "none"
        },
        log: {
            "options": {
                "active": true
            },
            "optspec": {
                "level": "`$STRING`",
                "logger": "`$ANY`"
            },
            "strict": false,
            "transport": "none"
        },
        metrics: {
            "options": {
                "active": false
            },
            "optspec": {
                "now": "`$FUNCTION`"
            },
            "strict": false,
            "transport": "none"
        },
        paging: {
            "options": {
                "active": false,
                "afterVar": "after",
                "cursorParam": "cursor",
                "firstVar": "first",
                "limitParam": "limit",
                "pageParam": "page",
                "startPage": 1
            },
            "optspec": {
                "limit": "`$NUMBER`",
                "ops": "`$LIST`"
            },
            "strict": false,
            "transport": "none"
        },
        ratelimit: {
            "options": {
                "active": false,
                "burst": 5,
                "rate": 5
            },
            "optspec": {
                "now": "`$FUNCTION`",
                "sleep": "`$FUNCTION`"
            },
            "strict": false,
            "transport": "wrap"
        },
        retry: {
            "options": {
                "active": false,
                "factor": 2,
                "maxDelay": 2000,
                "minDelay": 50,
                "retries": 2,
                "statuses": [
                    408,
                    425,
                    429,
                    500,
                    502,
                    503,
                    504
                ]
            },
            "optspec": {
                "jitter": "`$BOOLEAN`",
                "sleep": "`$FUNCTION`"
            },
            "strict": false,
            "transport": "wrap"
        },
        telemetry: {
            "options": {
                "active": false
            },
            "optspec": {
                "exporter": "`$FUNCTION`",
                "headers": "`$MAP`",
                "idgen": "`$FUNCTION`",
                "now": "`$FUNCTION`"
            },
            "strict": false,
            "transport": "none"
        },
        test: {
            "options": {
                "active": false
            },
            "optspec": {
                "entity": "`$MAP`",
                "net": "`$MAP`"
            },
            "strict": false,
            "transport": "base"
        },
        timeout: {
            "options": {
                "active": false,
                "ms": 30000
            },
            "optspec": {
                "clearTimer": "`$FUNCTION`",
                "setTimer": "`$FUNCTION`"
            },
            "strict": false,
            "transport": "wrap"
        },
    };
    options = {
        base: "https://api.payconex.net/",
        auth: {
            prefix: 'Basic',
            basic: true,
        },
        headers: {
            "content-type": "application/json"
        },
        entity: {
            account_updater: {},
            account_updater_schedule: {},
            account_updater_schedule_with_result: {},
            account_updater_subscription_with_result: {},
            account_updater_update: {},
            api_key: {},
            apple_pay_merchant_detail: {},
            apple_pay_session: {},
            dynamic_descriptor: {},
            i_frame_create_instance: {},
            i_frame_instance: {},
            iframe: {},
            init: {},
            list_api_key_scopes_entry: {},
            payment_iframe: {},
            three_d_secure_auth: {},
            three_d_secure_browser_init: {},
            three_d_secure_status: {},
            transaction_detail: {},
            webhook: {},
        }
    };
    entity = {
        "account_updater": {
            "fields": [],
            "name": "account_updater",
            "op": {
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "record_id",
                                        "orig": "record_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "subscription_id",
                                        "orig": "subscription_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}",
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "recordId": "record_id",
                                    "subscriptionId": "subscription_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "subscriptions"
                                },
                                {
                                    "var": "subscription_id"
                                },
                                {
                                    "lit": "records"
                                },
                                {
                                    "var": "record_id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "record_id",
                                    "subscription_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{subscription_id}",
                                "records",
                                "{record_id}"
                            ]
                        },
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "subscription_id",
                                        "orig": "subscription_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "subscription_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "subscriptions"
                                },
                                {
                                    "var": "subscription_id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "subscription_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{subscription_id}"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account",
                        "subscription"
                    ],
                    [
                        "account",
                        "subscription",
                        "record"
                    ]
                ]
            }
        },
        "account_updater_schedule": {
            "fields": [
                {
                    "name": "enabled",
                    "short": "Whether the schedule is enabled or disabled",
                    "type": "`$BOOLEAN`"
                },
                {
                    "format": "date",
                    "name": "periodDate",
                    "short": "The date that should be used for calculating when a token should be sent to card_sync",
                    "type": "`$STRING`"
                },
                {
                    "name": "periodId",
                    "req": true,
                    "short": "How often a specified action should happen.",
                    "type": "`$STRING`"
                },
                {
                    "name": "responseFormat",
                    "short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                    "type": "`$STRING`"
                },
                {
                    "name": "tokens",
                    "req": true,
                    "type": "`$ARRAY`",
                    "union": {
                        "branches": 2,
                        "count": 1,
                        "depth": 3
                    }
                }
            ],
            "name": "account_updater_schedule",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/account-updater/payconex/subscribe",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "payconex"
                                },
                                {
                                    "lit": "subscribe"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": {
                                    "enabled": "`reqdata.enabled`",
                                    "periodDate": "`reqdata.period_date`",
                                    "periodId": "`reqdata.period_id`",
                                    "responseFormat": "`reqdata.response_format`",
                                    "tokens": "`reqdata.token`"
                                },
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "payconex",
                                "subscribe"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ]
                ]
            }
        },
        "account_updater_schedule_with_result": {
            "fields": [
                {
                    "name": "cards",
                    "req": true,
                    "type": "`$ARRAY`"
                },
                {
                    "format": "date-time",
                    "name": "createdAt",
                    "req": true,
                    "short": "When this record was created",
                    "type": "`$STRING`"
                },
                {
                    "name": "enabled",
                    "op": {
                        "list": {
                            "req": true,
                            "type": "`$BOOLEAN`"
                        }
                    },
                    "short": "Whether the schedule is enabled or disabled",
                    "type": "`$BOOLEAN`"
                },
                {
                    "name": "expiry",
                    "short": "The card expiration of the record",
                    "type": "`$STRING`"
                },
                {
                    "format": "uuid",
                    "name": "id",
                    "readOnly": true,
                    "req": true,
                    "short": "The ID of this record",
                    "type": "`$STRING`"
                },
                {
                    "name": "mostRecentUpdate",
                    "type": "`$OBJECT`"
                },
                {
                    "format": "date",
                    "name": "periodDate",
                    "short": "The date that should be used for calculating when a token should be sent to card_sync",
                    "type": "`$STRING`"
                },
                {
                    "name": "periodId",
                    "req": true,
                    "short": "How often a specified action should happen.",
                    "type": "`$STRING`"
                },
                {
                    "name": "responseFormat",
                    "short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                    "type": "`$STRING`"
                },
                {
                    "name": "token",
                    "req": true,
                    "short": "The token that can be used to fetch the real PAN to be updated",
                    "type": "`$STRING`"
                },
                {
                    "name": "tokens",
                    "req": true,
                    "type": "`$ARRAY`",
                    "union": {
                        "branches": 2,
                        "count": 1,
                        "depth": 3
                    }
                },
                {
                    "name": "type",
                    "req": true,
                    "short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                    "type": "`$STRING`"
                },
                {
                    "format": "date-time",
                    "name": "updatedAt",
                    "req": true,
                    "short": "When this record was updated",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "account_updater_schedule_with_result",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "pan"
                                },
                                {
                                    "lit": "subscribe"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": {
                                    "cards": "`reqdata.card`",
                                    "enabled": "`reqdata.enabled`",
                                    "periodDate": "`reqdata.period_date`",
                                    "periodId": "`reqdata.period_id`",
                                    "responseFormat": "`reqdata.response_format`"
                                },
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "pan",
                                "subscribe"
                            ]
                        },
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "shieldconex"
                                },
                                {
                                    "lit": "subscribe"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": {
                                    "enabled": "`reqdata.enabled`",
                                    "periodDate": "`reqdata.period_date`",
                                    "periodId": "`reqdata.period_id`",
                                    "responseFormat": "`reqdata.response_format`",
                                    "tokens": "`reqdata.token`"
                                },
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "shieldconex",
                                "subscribe"
                            ]
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "css_42ffe2fd59e74d719970f1c966430323",
                                        "kind": "param",
                                        "name": "schedule_id",
                                        "orig": "schedule_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results",
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "scheduleId": "schedule_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "schedules"
                                },
                                {
                                    "var": "schedule_id"
                                },
                                {
                                    "lit": "results"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "schedule_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.records`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "schedules",
                                "{schedule_id}",
                                "results"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ],
                    [
                        "account",
                        "schedule"
                    ]
                ]
            }
        },
        "account_updater_subscription_with_result": {
            "fields": [
                {
                    "format": "date-time",
                    "name": "createdAt",
                    "short": "When this schedule was created",
                    "type": "`$STRING`"
                },
                {
                    "name": "enabled",
                    "short": "Whether this schedule is enabled or not",
                    "type": "`$BOOLEAN`"
                },
                {
                    "name": "id",
                    "short": "The ID of the schedule",
                    "type": "`$STRING`"
                },
                {
                    "format": "date",
                    "name": "periodDate",
                    "short": "The date that should be used to calculate when a schedule should run",
                    "type": "`$STRING`"
                },
                {
                    "name": "periodId",
                    "short": "How often a specified action should happen.",
                    "type": "`$STRING`"
                },
                {
                    "name": "records",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "responseFormat",
                    "short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                    "type": "`$STRING`"
                },
                {
                    "name": "templateRef",
                    "short": "The ShieldConex template reference",
                    "type": "`$STRING`"
                },
                {
                    "format": "date-time",
                    "name": "updatedAt",
                    "short": "When this record was last updated",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "account_updater_subscription_with_result",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "css_42ffe2fd59e74d719970f1c966430323",
                                        "kind": "param",
                                        "name": "subscription_id",
                                        "orig": "subscription_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan",
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "subscription_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "subscriptions"
                                },
                                {
                                    "var": "subscription_id"
                                },
                                {
                                    "lit": "pan"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "subscription_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{subscription_id}",
                                "pan"
                            ]
                        },
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "css_42ffe2fd59e74d719970f1c966430323",
                                        "kind": "param",
                                        "name": "subscription_id",
                                        "orig": "subscription_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex",
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "subscription_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "subscriptions"
                                },
                                {
                                    "var": "subscription_id"
                                },
                                {
                                    "lit": "payconex"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "subscription_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{subscription_id}",
                                "payconex"
                            ]
                        },
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "css_42ffe2fd59e74d719970f1c966430323",
                                        "kind": "param",
                                        "name": "subscription_id",
                                        "orig": "subscription_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex",
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "subscription_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "subscriptions"
                                },
                                {
                                    "var": "subscription_id"
                                },
                                {
                                    "lit": "shieldconex"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "subscription_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{subscription_id}",
                                "shieldconex"
                            ]
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "css_42ffe2fd59e74d719970f1c966430323",
                                        "kind": "param",
                                        "name": "subscription_id",
                                        "orig": "subscription_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "subscription_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "subscriptions"
                                },
                                {
                                    "var": "subscription_id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "subscription_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{subscription_id}"
                            ]
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "css_42ffe2fd59e74d719970f1c966430323",
                                        "kind": "param",
                                        "name": "subscription_id",
                                        "orig": "subscription_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "subscription_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "subscriptions"
                                },
                                {
                                    "var": "subscription_id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "subscription_id"
                                ]
                            },
                            "transform": {
                                "req": {
                                    "enabled": "`reqdata.enabled`",
                                    "periodDate": "`reqdata.period_date`",
                                    "periodId": "`reqdata.period_id`",
                                    "responseFormat": "`reqdata.response_format`"
                                },
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{subscription_id}"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account",
                        "subscription"
                    ]
                ]
            }
        },
        "account_updater_update": {
            "fields": [
                {
                    "name": "accountUpdaterScheduleRecordId",
                    "short": "The Account Updater Schedule record associated with this update",
                    "type": "`$STRING`"
                },
                {
                    "name": "format",
                    "short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                    "type": "`$STRING`"
                },
                {
                    "name": "id",
                    "short": "The ID of this specific update",
                    "type": "`$STRING`"
                },
                {
                    "name": "newExpiry",
                    "short": "The new expiry that was fetched from the Account Updater",
                    "type": "`$STRING`"
                },
                {
                    "name": "newToken",
                    "short": "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)",
                    "type": "`$STRING`"
                },
                {
                    "name": "oldExpiry",
                    "short": "The old expiry from before the update happened",
                    "type": "`$STRING`"
                },
                {
                    "name": "oldToken",
                    "short": "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)",
                    "type": "`$STRING`"
                },
                {
                    "name": "recurringSchedules",
                    "short": "The list of PayConex recurring schedules associated with this update",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "status",
                    "short": "The status that was returned for a specific update request from the AccountUpdater Service.",
                    "type": "`$STRING`"
                },
                {
                    "name": "updateId",
                    "short": "The ID linking updates together",
                    "type": "`$STRING`"
                },
                {
                    "format": "date-time",
                    "name": "updatedAt",
                    "short": "The time that the record was updated at",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "account_updater_update",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "update_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{account}/account-updater/updates/{updateId}",
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "updateId": "id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "account-updater"
                                },
                                {
                                    "lit": "updates"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "updates",
                                "{id}"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ]
                ]
            }
        },
        "api_key": {
            "fields": [
                {
                    "name": "accounts",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "enabled",
                    "short": "Indicates if the key is enabled.",
                    "type": "`$BOOLEAN`"
                },
                {
                    "format": "date-time",
                    "name": "expiresAt",
                    "short": "Timestamp at which point this API Key will expire.",
                    "type": "`$STRING`"
                },
                {
                    "name": "expiresIn",
                    "short": "How long this key should live for.",
                    "type": "`$STRING`"
                },
                {
                    "name": "id",
                    "short": "The ID of this APIKey",
                    "type": "`$STRING`"
                },
                {
                    "name": "label",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "A word or short phrase that describes an API Key.",
                    "type": "`$STRING`"
                },
                {
                    "name": "methods",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "scopes",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$ARRAY`"
                        }
                    },
                    "type": "`$ARRAY`"
                },
                {
                    "name": "secret",
                    "short": "Secret Key.",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "api_key",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/api-keys",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "api-keys"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": {
                                    "accounts": "`reqdata.account`",
                                    "enabled": "`reqdata.enabled`",
                                    "expiresAt": "`reqdata.expires_at`",
                                    "expiresIn": "`reqdata.expires_in`",
                                    "label": "`reqdata.label`",
                                    "methods": "`reqdata.method`",
                                    "scopes": "`reqdata.scope`"
                                },
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "api-keys"
                            ]
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 180000027666,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ],
                                "query": [
                                    {
                                        "example": 25,
                                        "kind": "query",
                                        "name": "limit",
                                        "orig": "limit",
                                        "type": "`$INTEGER`"
                                    },
                                    {
                                        "example": 5,
                                        "kind": "query",
                                        "name": "page",
                                        "orig": "page",
                                        "type": "`$INTEGER`"
                                    },
                                    {
                                        "example": "words to search",
                                        "kind": "query",
                                        "name": "query",
                                        "orig": "query",
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/api-keys",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "api-keys"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "limit",
                                    "page",
                                    "query"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "api-keys"
                            ]
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 180000027666,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "api_d193148ac2624de7b43a191682a8822f",
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "resource_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "resourceId": "id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "api-keys"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "api-keys",
                                "{id}"
                            ]
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 180000027666,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "api_d193148ac2624de7b43a191682a8822f",
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "resource_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "resourceId": "id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "api-keys"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "api-keys",
                                "{id}"
                            ]
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 180000027666,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "api_d193148ac2624de7b43a191682a8822f",
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "resource_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "resourceId": "id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "api-keys"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "transform": {
                                "req": {
                                    "accounts": "`reqdata.account`",
                                    "enabled": "`reqdata.enabled`",
                                    "expiresAt": "`reqdata.expires_at`",
                                    "expiresIn": "`reqdata.expires_in`",
                                    "label": "`reqdata.label`",
                                    "methods": "`reqdata.method`",
                                    "scopes": "`reqdata.scope`"
                                },
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "api-keys",
                                "{id}"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ]
                ]
            }
        },
        "apple_pay_merchant_detail": {
            "fields": [
                {
                    "name": "domains",
                    "req": true,
                    "short": "The list of domains registered with ApplePay",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "merchantUrl",
                    "op": {
                        "create": {
                            "type": "`$STRING`"
                        }
                    },
                    "req": true,
                    "short": "The Merchant URL",
                    "type": "`$STRING`"
                },
                {
                    "name": "partnerMerchantName",
                    "short": "The display name of the merchant",
                    "type": "`$STRING`"
                },
                {
                    "name": "payconexAccountId",
                    "req": true,
                    "short": "The Account ID of the account that made the request",
                    "type": "`$STRING`"
                }
            ],
            "name": "apple_pay_merchant_detail",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$INTEGER`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/applePay/enrollment",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "applePay"
                                },
                                {
                                    "lit": "enrollment"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "applePay",
                                "enrollment"
                            ]
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$INTEGER`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/applePay/enrollment",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "applePay"
                                },
                                {
                                    "lit": "enrollment"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.domains`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "applePay",
                                "enrollment"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ]
                ]
            }
        },
        "apple_pay_session": {
            "fields": [
                {
                    "name": "displayName",
                    "short": "The name that will be printed on the button",
                    "type": "`$STRING`"
                },
                {
                    "name": "display_name",
                    "short": "The name to be displayed on the payment sheet",
                    "type": "`$STRING`"
                },
                {
                    "name": "domainName",
                    "short": "The domain that requested the payment session",
                    "type": "`$STRING`"
                },
                {
                    "name": "epochTimestamp",
                    "short": "The timestamp for when the session was requested",
                    "type": "`$INTEGER`"
                },
                {
                    "name": "expiresAt",
                    "short": "When the session expires",
                    "type": "`$INTEGER`"
                },
                {
                    "name": "merchantIdentifier",
                    "short": "The Base64 representation of the merhchant identifier",
                    "type": "`$STRING`"
                },
                {
                    "name": "merchantSessionIdentifier",
                    "short": "The identifier for the current session",
                    "type": "`$STRING`"
                },
                {
                    "name": "nonce",
                    "short": "A unique nonce",
                    "type": "`$INTEGER`"
                },
                {
                    "name": "operationalAnalyticsIdentifier",
                    "short": "Identifier for Apple Analytics",
                    "type": "`$STRING`"
                },
                {
                    "name": "referrer",
                    "req": true,
                    "short": "The domain that the button will be loaded on",
                    "type": "`$STRING`"
                },
                {
                    "name": "retries",
                    "short": "The number of retries",
                    "type": "`$INTEGER`"
                },
                {
                    "name": "signature",
                    "short": "The signature returned by Apple",
                    "type": "`$STRING`"
                }
            ],
            "name": "apple_pay_session",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$INTEGER`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/applePay/session",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "applePay"
                                },
                                {
                                    "lit": "session"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "applePay",
                                "session"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ]
                ]
            }
        },
        "dynamic_descriptor": {
            "fields": [
                {
                    "name": "city",
                    "short": "City for the dynamic descriptor",
                    "type": "`$STRING`"
                },
                {
                    "name": "descriptor",
                    "short": "Descriptor content",
                    "type": "`$STRING`"
                },
                {
                    "name": "id",
                    "readOnly": true,
                    "short": "The Alphanumeric ID of the dynamic descriptor",
                    "type": "`$STRING`"
                },
                {
                    "name": "name",
                    "short": "Name of the dynamic descriptor",
                    "type": "`$STRING`"
                },
                {
                    "name": "state",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "dynamic_descriptor",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 180000027666,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/dynamic_descriptors",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "dynamic_descriptors"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "dynamic_descriptors"
                            ]
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 180000027666,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ],
                                "query": [
                                    {
                                        "example": 25,
                                        "kind": "query",
                                        "name": "limit",
                                        "orig": "limit",
                                        "type": "`$INTEGER`"
                                    },
                                    {
                                        "example": 5,
                                        "kind": "query",
                                        "name": "page",
                                        "orig": "page",
                                        "type": "`$INTEGER`"
                                    },
                                    {
                                        "example": "words to search",
                                        "kind": "query",
                                        "name": "query",
                                        "orig": "query",
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/dynamic_descriptors",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "dynamic_descriptors"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "limit",
                                    "page",
                                    "query"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "dynamic_descriptors"
                            ]
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 180000027666,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "ddesc_1669911404412ae74cd5eef8f463495d6b",
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "dynamic_descriptors"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "dynamic_descriptors",
                                "{id}"
                            ]
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 180000027666,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "ddesc_1669911404412ae74cd5eef8f463495d6b",
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "dynamic_descriptors"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "dynamic_descriptors",
                                "{id}"
                            ]
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 180000027666,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "ddesc_1669911404412ae74cd5eef8f463495d6b",
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "dynamic_descriptors"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "dynamic_descriptors",
                                "{id}"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ]
                ]
            }
        },
        "i_frame_create_instance": {
            "fields": [
                {
                    "name": "amount",
                    "short": "The amount that the payment iFrame is for",
                    "type": "`$STRING`"
                },
                {
                    "name": "currency",
                    "type": "`$STRING`"
                },
                {
                    "name": "customer",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "initializeTransaction",
                    "short": "Make a tranaction init in the background",
                    "type": "`$BOOLEAN`"
                },
                {
                    "name": "label",
                    "req": true,
                    "short": "A word or short phrase that describes the iframe instance.",
                    "type": "`$STRING`"
                },
                {
                    "name": "language",
                    "type": "`$STRING`"
                },
                {
                    "name": "reference",
                    "short": "Merchant reference.",
                    "type": "`$STRING`"
                },
                {
                    "name": "timeout",
                    "short": "timeout in seconds",
                    "type": "`$NUMBER`"
                },
                {
                    "name": "tokens",
                    "type": "`$ARRAY`"
                }
            ],
            "name": "i_frame_create_instance",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
                                        "kind": "param",
                                        "name": "payment_iframe_id",
                                        "orig": "iframe_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "iframeId": "payment_iframe_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "payment-iframe"
                                },
                                {
                                    "var": "payment_iframe_id"
                                },
                                {
                                    "lit": "instance"
                                },
                                {
                                    "lit": "init"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "payment_iframe_id"
                                ]
                            },
                            "transform": {
                                "req": {
                                    "amount": "`reqdata.amount`",
                                    "currency": "`reqdata.currency`",
                                    "customer": "`reqdata.customer`",
                                    "initializeTransaction": "`reqdata.initialize_transaction`",
                                    "label": "`reqdata.label`",
                                    "language": "`reqdata.language`",
                                    "reference": "`reqdata.reference`",
                                    "timeout": "`reqdata.timeout`",
                                    "tokens": "`reqdata.token`"
                                },
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe",
                                "{payment_iframe_id}",
                                "instance",
                                "init"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account",
                        "payment_iframe"
                    ]
                ]
            }
        },
        "i_frame_instance": {
            "fields": [
                {
                    "name": "id",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "i_frame_instance",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "iframe_instance_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
                                        "kind": "param",
                                        "name": "payment_iframe_id",
                                        "orig": "iframe_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "iframeId": "payment_iframe_id",
                                    "iframeInstanceId": "id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "payment-iframe"
                                },
                                {
                                    "var": "payment_iframe_id"
                                },
                                {
                                    "lit": "instance"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id",
                                    "payment_iframe_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe",
                                "{payment_iframe_id}",
                                "instance",
                                "{id}"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account",
                        "payment_iframe"
                    ]
                ]
            }
        },
        "iframe": {
            "fields": [
                {
                    "name": "achSettings",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "allowedParentDomains",
                    "op": {
                        "list": {
                            "type": "`$ARRAY`"
                        },
                        "update": {
                            "type": "`$ARRAY`"
                        }
                    },
                    "req": true,
                    "short": "Only load the iframe if the parent page's domain matches one of the values.",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "allowedPaymentMethods",
                    "op": {
                        "list": {
                            "type": "`$ARRAY`"
                        },
                        "update": {
                            "type": "`$ARRAY`"
                        }
                    },
                    "req": true,
                    "type": "`$ARRAY`"
                },
                {
                    "name": "cardSettings",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "clickToPaySettings",
                    "short": "Settings for Click to Pay",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "currency",
                    "type": "`$STRING`"
                },
                {
                    "format": "uuid",
                    "name": "id",
                    "type": "`$STRING`"
                },
                {
                    "name": "label",
                    "op": {
                        "list": {
                            "type": "`$STRING`"
                        },
                        "update": {
                            "type": "`$STRING`"
                        }
                    },
                    "req": true,
                    "short": "A word or short phrase that describes the iframe instance.",
                    "type": "`$STRING`"
                },
                {
                    "name": "language",
                    "short": "The language to render the payment form in",
                    "type": "`$STRING`"
                },
                {
                    "name": "timeout",
                    "short": "timeout in seconds",
                    "type": "`$NUMBER`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "iframe",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "payment-iframe"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": {
                                    "achSettings": "`reqdata.ach_setting`",
                                    "allowedParentDomains": "`reqdata.allowed_parent_domain`",
                                    "allowedPaymentMethods": "`reqdata.allowed_payment_method`",
                                    "cardSettings": "`reqdata.card_setting`",
                                    "clickToPaySettings": "`reqdata.click_to_pay_setting`",
                                    "currency": "`reqdata.currency`",
                                    "label": "`reqdata.label`",
                                    "language": "`reqdata.language`",
                                    "timeout": "`reqdata.timeout`"
                                },
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe"
                            ]
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "payment-iframe"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe"
                            ]
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "ifr_d193148ac2624de7b43a191682a8822f",
                                        "kind": "param",
                                        "name": "iframe_id",
                                        "orig": "iframe_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "iframeId": "iframe_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "payment-iframe"
                                },
                                {
                                    "var": "iframe_id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "iframe_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe",
                                "{iframe_id}"
                            ]
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "ifr_d193148ac2624de7b43a191682a8822f",
                                        "kind": "param",
                                        "name": "iframe_id",
                                        "orig": "iframe_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "iframeId": "iframe_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "payment-iframe"
                                },
                                {
                                    "var": "iframe_id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "iframe_id"
                                ]
                            },
                            "transform": {
                                "req": {
                                    "achSettings": "`reqdata.ach_setting`",
                                    "allowedParentDomains": "`reqdata.allowed_parent_domain`",
                                    "allowedPaymentMethods": "`reqdata.allowed_payment_method`",
                                    "cardSettings": "`reqdata.card_setting`",
                                    "clickToPaySettings": "`reqdata.click_to_pay_setting`",
                                    "currency": "`reqdata.currency`",
                                    "label": "`reqdata.label`",
                                    "language": "`reqdata.language`",
                                    "timeout": "`reqdata.timeout`"
                                },
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe",
                                "{iframe_id}"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ],
                    [
                        "account",
                        "payment_iframe"
                    ]
                ]
            }
        },
        "init": {
            "fields": [
                {
                    "name": "customer",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "description",
                    "type": "`$STRING`"
                },
                {
                    "name": "items",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "level2",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "level3",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "shippingAddress",
                    "req": true,
                    "type": "`$OBJECT`"
                },
                {
                    "name": "trace",
                    "type": "`$OBJECT`"
                }
            ],
            "name": "init",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/payments/init",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "payments"
                                },
                                {
                                    "lit": "init"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payments",
                                "init"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ]
                ]
            }
        },
        "list_api_key_scopes_entry": {
            "fields": [
                {
                    "name": "category",
                    "short": "Scoped category",
                    "type": "`$STRING`"
                },
                {
                    "name": "description",
                    "short": "A short description for the scope",
                    "type": "`$STRING`"
                },
                {
                    "name": "enabled",
                    "short": "Indicates if the scope is enabled.",
                    "type": "`$BOOLEAN`"
                },
                {
                    "name": "level",
                    "short": "The scopes level.",
                    "type": "`$INTEGER`"
                },
                {
                    "name": "scope",
                    "short": "| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account…",
                    "type": "`$STRING`"
                }
            ],
            "name": "list_api_key_scopes_entry",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "args": {},
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/api-key-scopes",
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "api-key-scopes"
                                }
                            ],
                            "select": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "api-key-scopes"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": []
            }
        },
        "payment_iframe": {
            "fields": [
                {
                    "name": "id",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "payment_iframe",
            "op": {
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "ifr_d193148ac2624de7b43a191682a8822f",
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "iframe_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "iframeId": "id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "payment-iframe"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe",
                                "{id}"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ]
                ]
            }
        },
        "three_d_secure_auth": {
            "fields": [
                {
                    "name": "browser",
                    "req": true,
                    "type": "`$OBJECT`"
                },
                {
                    "name": "card",
                    "req": true,
                    "type": "`$OBJECT`"
                },
                {
                    "name": "customer",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "form",
                    "type": "`$ANY`"
                },
                {
                    "name": "purchase",
                    "req": true,
                    "type": "`$OBJECT`"
                },
                {
                    "name": "responseCode",
                    "short": "Response code",
                    "type": "`$STRING`"
                },
                {
                    "name": "responseMessage",
                    "short": "Response Message",
                    "type": "`$STRING`"
                },
                {
                    "name": "shipping",
                    "req": true,
                    "type": "`$OBJECT`"
                },
                {
                    "name": "threeDSecureChallengeIndicator",
                    "type": "`$STRING`"
                },
                {
                    "name": "trace",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "transactionID",
                    "short": "3D Secure Id",
                    "type": "`$STRING`"
                }
            ],
            "name": "three_d_secure_auth",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "tds_23d0e53de3c64e94887116da65abc8ce",
                                        "kind": "param",
                                        "name": "3_d_id",
                                        "orig": "resource_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "resourceId": "3_d_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "3DS"
                                },
                                {
                                    "var": "3_d_id"
                                },
                                {
                                    "lit": "browser-authenticate"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "3_d_id",
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": {
                                    "browser": "`reqdata.browser`",
                                    "card": "`reqdata.card`",
                                    "customer": "`reqdata.customer`",
                                    "purchase": "`reqdata.purchase`",
                                    "shipping": "`reqdata.shipping`",
                                    "threeDSecureChallengeIndicator": "`reqdata.three_d_secure_challenge_indicator`",
                                    "trace": "`reqdata.trace`"
                                },
                                "res": "`body.challenge`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "3DS",
                                "{3_d_id}",
                                "browser-authenticate"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account",
                        "3_d"
                    ]
                ]
            }
        },
        "three_d_secure_browser_init": {
            "fields": [
                {
                    "name": "acsResultUrl",
                    "short": "acs result checker url",
                    "type": "`$STRING`"
                },
                {
                    "name": "acsUrl",
                    "short": "acs url",
                    "type": "`$STRING`"
                },
                {
                    "format": "number",
                    "name": "cvv",
                    "type": "`$STRING`"
                },
                {
                    "name": "expiry",
                    "req": true,
                    "short": "The expiration date of the card",
                    "type": "`$STRING`"
                },
                {
                    "format": "number",
                    "name": "pan",
                    "req": true,
                    "type": "`$STRING`"
                },
                {
                    "name": "paymentDetailsReference",
                    "short": "This is a reference to your payment details, separate to your Bluefin Payment token reference",
                    "type": "`$STRING`"
                },
                {
                    "name": "serverTransactionID",
                    "short": "server transaction id",
                    "type": "`$STRING`"
                },
                {
                    "name": "status",
                    "short": "3DS Internal status",
                    "type": "`$STRING`"
                },
                {
                    "name": "threeDSecureData",
                    "short": "Acs method base 64 encoded url and token",
                    "type": "`$STRING`"
                },
                {
                    "name": "threeDSecureId",
                    "short": "3DSecure transaction id",
                    "type": "`$STRING`"
                }
            ],
            "name": "three_d_secure_browser_init",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/3DS/init-card-details",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "3DS"
                                },
                                {
                                    "lit": "init-card-details"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": {
                                    "cvv": "`reqdata.cvv`",
                                    "expiry": "`reqdata.expiry`",
                                    "pan": "`reqdata.pan`"
                                },
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "3DS",
                                "init-card-details"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ]
                ]
            }
        },
        "three_d_secure_status": {
            "fields": [
                {
                    "name": "error",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "info",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "serverTransactionID",
                    "short": "server transaction id",
                    "type": "`$STRING`"
                },
                {
                    "name": "status",
                    "short": "3DS Internal status",
                    "type": "`$STRING`"
                },
                {
                    "name": "threeDSecure",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "threeDSecureId",
                    "short": "3DSecure transaction id",
                    "type": "`$STRING`"
                }
            ],
            "name": "three_d_secure_status",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "tds_23d0e53de3c64e94887116da65abc8ce",
                                        "kind": "param",
                                        "name": "3_d_id",
                                        "orig": "resource_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/3DS/{resourceId}/status",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "resourceId": "3_d_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "3DS"
                                },
                                {
                                    "var": "3_d_id"
                                },
                                {
                                    "lit": "status"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "3_d_id",
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "3DS",
                                "{3_d_id}",
                                "status"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account",
                        "3_d"
                    ]
                ]
            }
        },
        "transaction_detail": {
            "fields": [
                {
                    "name": "amounts",
                    "req": true,
                    "type": "`$OBJECT`"
                },
                {
                    "name": "auth",
                    "req": true,
                    "type": "`$OBJECT`"
                },
                {
                    "name": "card",
                    "short": "Details about the card used for the transaction",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "customer",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "description",
                    "type": "`$STRING`"
                },
                {
                    "name": "id",
                    "short": "Transaction id.",
                    "type": "`$STRING`"
                },
                {
                    "name": "items",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "level2",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "level3",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "overrides",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "shippingAddress",
                    "op": {
                        "update": {
                            "type": "`$OBJECT`"
                        }
                    },
                    "req": true,
                    "type": "`$OBJECT`"
                },
                {
                    "name": "status",
                    "req": true,
                    "short": "The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???",
                    "type": "`$STRING`"
                },
                {
                    "format": "date-time",
                    "name": "timestamp",
                    "type": "`$STRING`"
                },
                {
                    "name": "trace",
                    "type": "`$OBJECT`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "transaction_detail",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": 1861,
                                        "kind": "param",
                                        "name": "transaction_id",
                                        "orig": "transaction_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/payments/{transactionId}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "transactionId": "transaction_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "payments"
                                },
                                {
                                    "var": "transaction_id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "transaction_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payments",
                                "{transaction_id}"
                            ]
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": 1861,
                                        "kind": "param",
                                        "name": "transaction_id",
                                        "orig": "transaction_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{accountId}/payments/{transactionId}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "transactionId": "transaction_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "payments"
                                },
                                {
                                    "var": "transaction_id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "transaction_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payments",
                                "{transaction_id}"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account",
                        "payment"
                    ]
                ]
            }
        },
        "webhook": {
            "fields": [
                {
                    "name": "event",
                    "req": true,
                    "type": "`$STRING`"
                },
                {
                    "format": "uuid",
                    "name": "id",
                    "type": "`$STRING`"
                },
                {
                    "format": "url",
                    "name": "url",
                    "req": true,
                    "short": "Where we should sent a notification about updates",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "webhook",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/webhooks",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "webhooks"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "webhooks"
                            ]
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": "120615523104",
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/webhooks",
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "webhooks"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "webhooks"
                            ]
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "wbh_d193148ac2624de7b43a191682a8822f",
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "webhook_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "webhookID": "id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "webhooks"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "webhooks",
                                "{id}"
                            ]
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "wbh_d193148ac2624de7b43a191682a8822f",
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "webhook_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "webhookID": "id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "webhooks"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "webhooks",
                                "{id}"
                            ]
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "args": {
                                "params": [
                                    {
                                        "example": 120615523104,
                                        "kind": "param",
                                        "name": "account_id",
                                        "orig": "account_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    },
                                    {
                                        "example": "wbh_d193148ac2624de7b43a191682a8822f",
                                        "kind": "param",
                                        "name": "id",
                                        "orig": "webhook_id",
                                        "reqd": true,
                                        "type": "`$STRING`"
                                    }
                                ]
                            },
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "webhookID": "id"
                                }
                            },
                            "segments": [
                                {
                                    "lit": "api"
                                },
                                {
                                    "lit": "v4"
                                },
                                {
                                    "lit": "accounts"
                                },
                                {
                                    "var": "account_id"
                                },
                                {
                                    "lit": "webhooks"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "webhooks",
                                "{id}"
                            ]
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "account"
                    ]
                ]
            }
        }
    };
}
const config = new Config();
exports.config = config;
//# sourceMappingURL=Config.js.map