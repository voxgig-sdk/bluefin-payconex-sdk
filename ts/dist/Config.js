"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.FEATURE_PLUGINS = exports.config = void 0;
const AuditFeature_1 = require("./feature/audit/AuditFeature");
const ClienttrackFeature_1 = require("./feature/clienttrack/ClienttrackFeature");
const DebugFeature_1 = require("./feature/debug/DebugFeature");
const HmacFeature_1 = require("./feature/hmac/HmacFeature");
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
    hmac: HmacFeature_1.HmacFeature,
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
const FEATURE_PLUGINS = {};
exports.FEATURE_PLUGINS = FEATURE_PLUGINS;
class Config {
    makeFeature(fn) {
        const fc = FEATURE_CLASS[fn];
        const fi = new fc();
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
            "strict": true,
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
            "strict": true,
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
                ],
                "trace": false
            },
            "optspec": {
                "now": "`$FUNCTION`",
                "onEntry": "`$FUNCTION`"
            },
            "strict": true,
            "transport": "none"
        },
        hmac: {
            "options": {
                "active": true
            },
            "optspec": {},
            "strict": true,
            "transport": "sign"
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
            "strict": true,
            "transport": "none"
        },
        log: {
            "options": {
                "active": false
            },
            "optspec": {
                "level": "`$STRING`",
                "logger": "`$ANY`"
            },
            "strict": true,
            "transport": "none"
        },
        metrics: {
            "options": {
                "active": false
            },
            "optspec": {
                "now": "`$FUNCTION`",
                "sink": "`$FUNCTION`"
            },
            "strict": true,
            "transport": "none"
        },
        paging: {
            "options": {
                "active": false,
                "afterVar": "after",
                "cursorParam": "cursor",
                "firstVar": "first",
                "limitParam": "limit",
                "next": "auto",
                "pageParam": "page",
                "startPage": 1
            },
            "optspec": {
                "limit": "`$NUMBER`",
                "ops": "`$LIST`"
            },
            "strict": true,
            "transport": "none"
        },
        ratelimit: {
            "options": {
                "active": false,
                "rate": 5
            },
            "optspec": {
                "burst": "`$NUMBER`",
                "now": "`$FUNCTION`",
                "sleep": "`$FUNCTION`"
            },
            "strict": true,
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
            "strict": true,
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
            "strict": true,
            "transport": "none"
        },
        test: {
            "options": {
                "active": false
            },
            "optspec": {
                "binary": "`$MAP`",
                "entity": "`$MAP`",
                "net": "`$MAP`"
            },
            "strict": true,
            "transport": "base"
        },
        timeout: {
            "options": {
                "active": false,
                "ms": 30000
            },
            "optspec": {
                "clearTimer": "`$FUNCTION`",
                "now": "`$FUNCTION`",
                "setTimer": "`$FUNCTION`"
            },
            "strict": true,
            "transport": "wrap"
        },
    };
    options = {
        base: "https://api.payconex.net/",
        auth: {
            prefix: 'Bearer',
        },
        headers: {
            "content-type": "application/json"
        },
        entity: {
            account: {},
            account_updater_schedule_with_result: {},
            account_updater_subscription_with_result: {},
            account_updater_update: {},
            api_key: {},
            api_key_scope: {},
            apple_pay_merchant_detail: {},
            apple_pay_session: {},
            dynamic_descriptor: {},
            iframe: {},
            iframe_instance: {},
            n3_d: {},
            record: {},
            subscription: {},
            three_d_secure_browser_authenticate: {},
            three_d_secure_browser_init: {},
            transaction_detail: {},
            transaction_meta: {},
            webhook: {},
        }
    };
    entity = {
        "account": {
            "fields": [
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "account",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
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
                                    "var": "id"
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{id}",
                                "account-updater",
                                "pan",
                                "subscribe"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "id"
                                }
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
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    }
                                ]
                            },
                            "select": {
                                "$action": "account_updater_pan_subscribe",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/account-updater/payconex/subscribe",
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
                                    "var": "id"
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{id}",
                                "account-updater",
                                "payconex",
                                "subscribe"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "id"
                                }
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
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    }
                                ]
                            },
                            "select": {
                                "$action": "account_updater_payconex_subscribe",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe",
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
                                    "var": "id"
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{id}",
                                "account-updater",
                                "shieldconex",
                                "subscribe"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "id"
                                }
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
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    }
                                ]
                            },
                            "select": {
                                "$action": "account_updater_shieldconex_subscribe",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": []
            }
        },
        "account_updater_schedule_with_result": {
            "fields": [
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "When this record was created",
                    "format": "date-time"
                },
                {
                    "name": "enabled",
                    "title": "Enabled",
                    "type": "`$BOOLEAN`",
                    "req": true,
                    "short": "Whether this record is enabled or not"
                },
                {
                    "name": "expiry",
                    "title": "Expiry",
                    "type": "`$STRING`",
                    "short": "The card expiration of the record"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The ID of this record",
                    "readOnly": true,
                    "format": "uuid"
                },
                {
                    "name": "mostRecentUpdate",
                    "title": "Most Recent Update",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "token",
                    "title": "Token",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The token that can be used to fetch the real PAN to be updated"
                },
                {
                    "name": "type",
                    "title": "Type",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in."
                },
                {
                    "name": "updatedAt",
                    "title": "Updated At",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "When this record was updated",
                    "format": "date-time"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "account_updater_schedule_with_result",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "schedules",
                                "{schedule_id}",
                                "results"
                            ],
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "scheduleId": "schedule_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.records`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "account",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "schedule_id",
                                        "orig": "scheduleId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "css_42ffe2fd59e74d719970f1c966430323"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "schedule_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "account_updater_subscription_with_result": {
            "fields": [
                {
                    "name": "account_updater_pan_updates",
                    "title": "Account Updater Pan Updates",
                    "type": "`$ARRAY`",
                    "short": "Details about the subscription to create"
                },
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "short": "When this schedule was created",
                    "format": "date-time"
                },
                {
                    "name": "enabled",
                    "title": "Enabled",
                    "type": "`$BOOLEAN`",
                    "short": "Whether this schedule is enabled or not"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "short": "The ID of the schedule"
                },
                {
                    "name": "periodDate",
                    "title": "Period Date",
                    "type": "`$STRING`",
                    "short": "The date that should be used to calculate when a schedule should run",
                    "format": "date"
                },
                {
                    "name": "periodId",
                    "title": "Period Id",
                    "type": "`$STRING`",
                    "short": "How often a specified action should happen."
                },
                {
                    "name": "records",
                    "title": "Records",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "responseFormat",
                    "title": "Response Format",
                    "type": "`$STRING`",
                    "short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in."
                },
                {
                    "name": "templateRef",
                    "title": "Template Ref",
                    "type": "`$STRING`",
                    "short": "The ShieldConex template reference"
                },
                {
                    "name": "updatedAt",
                    "title": "Updated At",
                    "type": "`$STRING`",
                    "short": "When this record was last updated",
                    "format": "date-time"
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
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{subscription_id}",
                                "pan"
                            ],
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "subscription_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata.account_updater_pan_updates`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "account",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "subscription_id",
                                        "orig": "subscriptionId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "css_42ffe2fd59e74d719970f1c966430323"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "account_updater_pan_updates",
                                    "subscription_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{subscription_id}",
                                "payconex"
                            ],
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "subscription_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata.account_updater_token_updates`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "account",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "subscription_id",
                                        "orig": "subscriptionId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "css_42ffe2fd59e74d719970f1c966430323"
                                    }
                                ]
                            },
                            "select": {
                                "$action": "payconex",
                                "exist": [
                                    "account_id",
                                    "account_updater_token_updates",
                                    "subscription_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{subscription_id}",
                                "shieldconex"
                            ],
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "subscription_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata.account_updater_shieldconex_updates`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "account",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "subscription_id",
                                        "orig": "subscriptionId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "css_42ffe2fd59e74d719970f1c966430323"
                                    }
                                ]
                            },
                            "select": {
                                "$action": "shieldconex",
                                "exist": [
                                    "account_id",
                                    "account_updater_shieldconex_updates",
                                    "subscription_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account",
                        "$.main.kit.entity.subscription"
                    ]
                ]
            }
        },
        "account_updater_update": {
            "fields": [
                {
                    "name": "accountUpdaterScheduleRecordId",
                    "title": "Account Updater Schedule Record Id",
                    "type": "`$STRING`",
                    "short": "The Account Updater Schedule record associated with this update"
                },
                {
                    "name": "format",
                    "title": "Format",
                    "type": "`$STRING`",
                    "short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "short": "The ID of this specific update"
                },
                {
                    "name": "newExpiry",
                    "title": "New Expiry",
                    "type": "`$STRING`",
                    "short": "The new expiry that was fetched from the Account Updater"
                },
                {
                    "name": "newToken",
                    "title": "New Token",
                    "type": "`$STRING`",
                    "short": "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)"
                },
                {
                    "name": "oldExpiry",
                    "title": "Old Expiry",
                    "type": "`$STRING`",
                    "short": "The old expiry from before the update happened"
                },
                {
                    "name": "oldToken",
                    "title": "Old Token",
                    "type": "`$STRING`",
                    "short": "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)"
                },
                {
                    "name": "recurringSchedules",
                    "title": "Recurring Schedules",
                    "type": "`$ARRAY`",
                    "short": "The list of PayConex recurring schedules associated with this update"
                },
                {
                    "name": "status",
                    "title": "Status",
                    "type": "`$STRING`",
                    "short": "The status that was returned for a specific update request from the AccountUpdater Service."
                },
                {
                    "name": "updateId",
                    "title": "Update Id",
                    "type": "`$STRING`",
                    "short": "The ID linking updates together"
                },
                {
                    "name": "updatedAt",
                    "title": "Updated At",
                    "type": "`$STRING`",
                    "short": "The time that the record was updated at",
                    "format": "date-time"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "account_updater_update",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{account}/account-updater/updates/{updateId}",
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
                                    "var": "update_id"
                                }
                            ],
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "updates",
                                "{update_id}"
                            ],
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "updateId": "update_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "account",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "update_id",
                                        "orig": "updateId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "update_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "api_key": {
            "fields": [
                {
                    "name": "accounts",
                    "title": "Accounts",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "enabled",
                    "title": "Enabled",
                    "type": "`$BOOLEAN`",
                    "short": "Indicates if the key is enabled."
                },
                {
                    "name": "expiresAt",
                    "title": "Expires At",
                    "type": "`$STRING`",
                    "short": "Timestamp at which point this API Key will expire.",
                    "format": "date-time"
                },
                {
                    "name": "expiresIn",
                    "title": "Expires In",
                    "type": "`$STRING`",
                    "short": "How long this key should live for."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "short": "The ID of this APIKey"
                },
                {
                    "name": "label",
                    "title": "Label",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "A word or short phrase that describes an API Key."
                },
                {
                    "name": "methods",
                    "title": "Methods",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "scopes",
                    "title": "Scopes",
                    "type": "`$ARRAY`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$ARRAY`"
                        }
                    }
                },
                {
                    "name": "secret",
                    "title": "Secret",
                    "type": "`$STRING`",
                    "short": "Secret Key."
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
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/api-keys",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "api-keys"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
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
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/api-keys",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "api-keys"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 180000027666
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "limit",
                                        "orig": "limit",
                                        "type": "`$INTEGER`",
                                        "kind": "query",
                                        "example": 25
                                    },
                                    {
                                        "name": "page",
                                        "orig": "page",
                                        "type": "`$INTEGER`",
                                        "kind": "query",
                                        "example": 5
                                    },
                                    {
                                        "name": "query",
                                        "orig": "query",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "example": "words to search"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "api-keys",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "resourceId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 180000027666
                                    },
                                    {
                                        "name": "id",
                                        "orig": "resourceId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "api_d193148ac2624de7b43a191682a8822f"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "api-keys",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "resourceId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 180000027666
                                    },
                                    {
                                        "name": "id",
                                        "orig": "resourceId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "api_d193148ac2624de7b43a191682a8822f"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified"
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "api-keys",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "resourceId": "id"
                                }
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
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 180000027666
                                    },
                                    {
                                        "name": "id",
                                        "orig": "resourceId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "api_d193148ac2624de7b43a191682a8822f"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "api_key_scope": {
            "fields": [
                {
                    "name": "category",
                    "title": "Category",
                    "type": "`$STRING`",
                    "short": "Scoped category"
                },
                {
                    "name": "description",
                    "title": "Description",
                    "type": "`$STRING`",
                    "short": "A short description for the scope"
                },
                {
                    "name": "enabled",
                    "title": "Enabled",
                    "type": "`$BOOLEAN`",
                    "short": "Indicates if the scope is enabled."
                },
                {
                    "name": "level",
                    "title": "Level",
                    "type": "`$INTEGER`",
                    "short": "The scopes level."
                },
                {
                    "name": "scope",
                    "title": "Scope",
                    "type": "`$STRING`",
                    "short": "| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an…"
                }
            ],
            "name": "api_key_scope",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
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
                            "parts": [
                                "api",
                                "v4",
                                "api-key-scopes"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {},
                            "select": {},
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": []
            }
        },
        "apple_pay_merchant_detail": {
            "fields": [
                {
                    "name": "domains",
                    "title": "Domains",
                    "type": "`$ARRAY`",
                    "req": true,
                    "short": "The list of domains registered with ApplePay"
                },
                {
                    "name": "merchantUrl",
                    "title": "Merchant Url",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$STRING`"
                        }
                    },
                    "short": "The Merchant URL"
                },
                {
                    "name": "partnerMerchantName",
                    "title": "Partner Merchant Name",
                    "type": "`$STRING`",
                    "short": "The display name of the merchant"
                },
                {
                    "name": "payconexAccountId",
                    "title": "Payconex Account Id",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The Account ID of the account that made the request"
                }
            ],
            "name": "apple_pay_merchant_detail",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/applePay/enrollment",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "applePay",
                                "enrollment"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$INTEGER`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/applePay/enrollment",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "applePay",
                                "enrollment"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$INTEGER`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "apple_pay_session": {
            "fields": [
                {
                    "name": "displayName",
                    "title": "Display Name",
                    "type": "`$STRING`",
                    "short": "The name that will be printed on the button"
                },
                {
                    "name": "display_name",
                    "title": "Display Name",
                    "type": "`$STRING`",
                    "short": "The name to be displayed on the payment sheet"
                },
                {
                    "name": "domainName",
                    "title": "Domain Name",
                    "type": "`$STRING`",
                    "short": "The domain that requested the payment session"
                },
                {
                    "name": "epochTimestamp",
                    "title": "Epoch Timestamp",
                    "type": "`$INTEGER`",
                    "short": "The timestamp for when the session was requested"
                },
                {
                    "name": "expiresAt",
                    "title": "Expires At",
                    "type": "`$INTEGER`",
                    "short": "When the session expires"
                },
                {
                    "name": "merchantIdentifier",
                    "title": "Merchant Identifier",
                    "type": "`$STRING`",
                    "short": "The Base64 representation of the merhchant identifier"
                },
                {
                    "name": "merchantSessionIdentifier",
                    "title": "Merchant Session Identifier",
                    "type": "`$STRING`",
                    "short": "The identifier for the current session"
                },
                {
                    "name": "nonce",
                    "title": "Nonce",
                    "type": "`$INTEGER`",
                    "short": "A unique nonce"
                },
                {
                    "name": "operationalAnalyticsIdentifier",
                    "title": "Operational Analytics Identifier",
                    "type": "`$STRING`",
                    "short": "Identifier for Apple Analytics"
                },
                {
                    "name": "referrer",
                    "title": "Referrer",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The domain that the button will be loaded on"
                },
                {
                    "name": "retries",
                    "title": "Retries",
                    "type": "`$INTEGER`",
                    "short": "The number of retries"
                },
                {
                    "name": "signature",
                    "title": "Signature",
                    "type": "`$STRING`",
                    "short": "The signature returned by Apple"
                }
            ],
            "name": "apple_pay_session",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/applePay/session",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "applePay",
                                "session"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$INTEGER`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "dynamic_descriptor": {
            "fields": [
                {
                    "name": "city",
                    "title": "City",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "City for the dynamic descriptor"
                },
                {
                    "name": "descriptor",
                    "title": "Descriptor",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "Descriptor content"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "short": "The Alphanumeric ID of the dynamic descriptor",
                    "readOnly": true
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "Name of the dynamic descriptor"
                },
                {
                    "name": "state",
                    "title": "State",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    }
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
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/dynamic_descriptors",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "dynamic_descriptors"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 180000027666
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/dynamic_descriptors",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "dynamic_descriptors"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 180000027666
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "limit",
                                        "orig": "limit",
                                        "type": "`$INTEGER`",
                                        "kind": "query",
                                        "example": 25
                                    },
                                    {
                                        "name": "page",
                                        "orig": "page",
                                        "type": "`$INTEGER`",
                                        "kind": "query",
                                        "example": 5
                                    },
                                    {
                                        "name": "query",
                                        "orig": "query",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "example": "words to search"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "dynamic_descriptors",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 180000027666
                                    },
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "ddesc_1669911404412ae74cd5eef8f463495d6b"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "dynamic_descriptors",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 180000027666
                                    },
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "ddesc_1669911404412ae74cd5eef8f463495d6b"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified"
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "dynamic_descriptors",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 180000027666
                                    },
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "ddesc_1669911404412ae74cd5eef8f463495d6b"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "iframe": {
            "fields": [
                {
                    "name": "achSettings",
                    "title": "Ach Settings",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "allowedParentDomains",
                    "title": "Allowed Parent Domains",
                    "type": "`$ARRAY`",
                    "req": true,
                    "op": {
                        "list": {
                            "type": "`$ARRAY`"
                        },
                        "update": {
                            "type": "`$ARRAY`"
                        }
                    },
                    "short": "Only load the iframe if the parent page's domain matches one of the values."
                },
                {
                    "name": "allowedPaymentMethods",
                    "title": "Allowed Payment Methods",
                    "type": "`$ARRAY`",
                    "req": true,
                    "op": {
                        "list": {
                            "type": "`$ARRAY`"
                        },
                        "update": {
                            "type": "`$ARRAY`"
                        }
                    }
                },
                {
                    "name": "cardSettings",
                    "title": "Card Settings",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "clickToPaySettings",
                    "title": "Click To Pay Settings",
                    "type": "`$OBJECT`",
                    "short": "Settings for Click to Pay"
                },
                {
                    "name": "currency",
                    "title": "Currency",
                    "type": "`$STRING`"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "format": "uuid"
                },
                {
                    "name": "label",
                    "title": "Label",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "list": {
                            "type": "`$STRING`"
                        },
                        "update": {
                            "type": "`$STRING`"
                        }
                    },
                    "short": "A word or short phrase that describes the iframe instance."
                },
                {
                    "name": "language",
                    "title": "Language",
                    "type": "`$STRING`",
                    "short": "The language to render the payment form in"
                },
                {
                    "name": "timeout",
                    "title": "Timeout",
                    "type": "`$NUMBER`",
                    "short": "timeout in seconds"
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
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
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
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe",
                                "{iframe_id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "iframeId": "iframe_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "iframe_id",
                                        "orig": "iframeId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "ifr_d193148ac2624de7b43a191682a8822f"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "iframe_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe",
                                "{iframe_id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "iframeId": "iframe_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "iframe_id",
                                        "orig": "iframeId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "ifr_d193148ac2624de7b43a191682a8822f"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "iframe_id"
                                ]
                            },
                            "credential": "unspecified"
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe",
                                "{iframe_id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "iframeId": "iframe_id"
                                }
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
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "iframe_id",
                                        "orig": "iframeId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "ifr_d193148ac2624de7b43a191682a8822f"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "iframe_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ],
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "iframe_instance": {
            "fields": [
                {
                    "name": "amount",
                    "title": "Amount",
                    "type": "`$STRING`",
                    "short": "The amount that the payment iFrame is for"
                },
                {
                    "name": "currency",
                    "title": "Currency",
                    "type": "`$STRING`"
                },
                {
                    "name": "customer",
                    "title": "Customer",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`"
                },
                {
                    "name": "initializeTransaction",
                    "title": "Initialize Transaction",
                    "type": "`$BOOLEAN`",
                    "short": "Make a tranaction init in the background"
                },
                {
                    "name": "label",
                    "title": "Label",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "A word or short phrase that describes the iframe instance."
                },
                {
                    "name": "language",
                    "title": "Language",
                    "type": "`$STRING`"
                },
                {
                    "name": "reference",
                    "title": "Reference",
                    "type": "`$STRING`",
                    "short": "Merchant reference."
                },
                {
                    "name": "timeout",
                    "title": "Timeout",
                    "type": "`$NUMBER`",
                    "short": "timeout in seconds"
                },
                {
                    "name": "tokens",
                    "title": "Tokens",
                    "type": "`$ARRAY`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "iframe_instance",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe",
                                "{payment_iframe_id}",
                                "instance",
                                "init"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "iframeId": "payment_iframe_id"
                                }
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
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "payment_iframe_id",
                                        "orig": "iframeId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "payment_iframe_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payment-iframe",
                                "{payment_iframe_id}",
                                "instance",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "iframeId": "payment_iframe_id",
                                    "iframeInstanceId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "id",
                                        "orig": "iframeInstanceId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9"
                                    },
                                    {
                                        "name": "payment_iframe_id",
                                        "orig": "iframeId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id",
                                    "payment_iframe_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "n3_d": {
            "fields": [],
            "name": "n3_d",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/3DS/{resourceId}/status",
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
                                    "var": "resource_id"
                                },
                                {
                                    "lit": "status"
                                }
                            ],
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "3DS",
                                "{resource_id}",
                                "status"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "resourceId": "resource_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    },
                                    {
                                        "name": "resource_id",
                                        "orig": "resourceId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "tds_23d0e53de3c64e94887116da65abc8ce"
                                    }
                                ]
                            },
                            "select": {
                                "$action": "status",
                                "exist": [
                                    "account_id",
                                    "resource_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "record": {
            "fields": [
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "record",
            "op": {
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}",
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
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{subscription_id}",
                                "records",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "recordId": "id",
                                    "subscriptionId": "subscription_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "account",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "id",
                                        "orig": "recordId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "subscription_id",
                                        "orig": "subscriptionId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id",
                                    "subscription_id"
                                ]
                            },
                            "credential": "unspecified"
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account",
                        "$.main.kit.entity.subscription"
                    ]
                ]
            }
        },
        "subscription": {
            "fields": [
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "short": "When this schedule was created",
                    "format": "date-time"
                },
                {
                    "name": "enabled",
                    "title": "Enabled",
                    "type": "`$BOOLEAN`",
                    "short": "Whether this schedule is enabled or not"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "short": "The ID of the schedule"
                },
                {
                    "name": "periodDate",
                    "title": "Period Date",
                    "type": "`$STRING`",
                    "short": "The date that should be used to calculate when a schedule should run",
                    "format": "date"
                },
                {
                    "name": "periodId",
                    "title": "Period Id",
                    "type": "`$STRING`",
                    "short": "How often a specified action should happen."
                },
                {
                    "name": "records",
                    "title": "Records",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "responseFormat",
                    "title": "Response Format",
                    "type": "`$STRING`",
                    "short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in."
                },
                {
                    "name": "templateRef",
                    "title": "Template Ref",
                    "type": "`$STRING`",
                    "short": "The ShieldConex template reference"
                },
                {
                    "name": "updatedAt",
                    "title": "Updated At",
                    "type": "`$STRING`",
                    "short": "When this record was last updated",
                    "format": "date-time"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "subscription",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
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
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "account",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "id",
                                        "orig": "subscriptionId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "css_42ffe2fd59e74d719970f1c966430323"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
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
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "account",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "id",
                                        "orig": "subscriptionId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified"
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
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
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "account-updater",
                                "subscriptions",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "account": "account_id",
                                    "subscriptionId": "id"
                                }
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
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "account",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "id",
                                        "orig": "subscriptionId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "css_42ffe2fd59e74d719970f1c966430323"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "three_d_secure_browser_authenticate": {
            "fields": [
                {
                    "name": "browser",
                    "title": "Browser",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "card",
                    "title": "Card",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "challenge",
                    "title": "Challenge",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "customer",
                    "title": "Customer",
                    "type": [
                        "`$ONE`",
                        [
                            "`$OBJECT`",
                            "`$NULL`"
                        ]
                    ]
                },
                {
                    "name": "purchase",
                    "title": "Purchase",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "serverTransactionID",
                    "title": "Server Transaction Id",
                    "type": "`$STRING`",
                    "short": "server transaction id"
                },
                {
                    "name": "shipping",
                    "title": "Shipping",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "status",
                    "title": "Status",
                    "type": "`$STRING`",
                    "short": "3DS Internal status"
                },
                {
                    "name": "threeDSecureChallengeIndicator",
                    "title": "Three D Secure Challenge Indicator",
                    "type": "`$STRING`"
                },
                {
                    "name": "threeDSecureId",
                    "title": "Three D Secure Id",
                    "type": "`$STRING`",
                    "short": "3DSecure transaction id"
                },
                {
                    "name": "trace",
                    "title": "Trace",
                    "type": "`$OBJECT`"
                }
            ],
            "name": "three_d_secure_browser_authenticate",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate",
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
                                    "var": "resource_id"
                                },
                                {
                                    "lit": "browser-authenticate"
                                }
                            ],
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "3DS",
                                "{resource_id}",
                                "browser-authenticate"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "resourceId": "resource_id"
                                }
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
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    },
                                    {
                                        "name": "resource_id",
                                        "orig": "resourceId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "tds_23d0e53de3c64e94887116da65abc8ce"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "resource_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "three_d_secure_browser_init": {
            "fields": [
                {
                    "name": "acsResultUrl",
                    "title": "Acs Result Url",
                    "type": [
                        "`$ONE`",
                        [
                            "`$STRING`",
                            "`$NULL`"
                        ]
                    ],
                    "short": "acs result checker url"
                },
                {
                    "name": "acsUrl",
                    "title": "Acs Url",
                    "type": [
                        "`$ONE`",
                        [
                            "`$STRING`",
                            "`$NULL`"
                        ]
                    ],
                    "short": "acs url"
                },
                {
                    "name": "cvv",
                    "title": "Cvv",
                    "type": "`$STRING`",
                    "format": "number"
                },
                {
                    "name": "expiry",
                    "title": "Expiry",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The expiration date of the card"
                },
                {
                    "name": "pan",
                    "title": "Pan",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "number"
                },
                {
                    "name": "paymentDetailsReference",
                    "title": "Payment Details Reference",
                    "type": "`$STRING`",
                    "short": "This is a reference to your payment details, separate to your Bluefin Payment token reference"
                },
                {
                    "name": "serverTransactionID",
                    "title": "Server Transaction Id",
                    "type": "`$STRING`",
                    "short": "server transaction id"
                },
                {
                    "name": "status",
                    "title": "Status",
                    "type": "`$STRING`",
                    "short": "3DS Internal status"
                },
                {
                    "name": "threeDSecureData",
                    "title": "Three D Secure Data",
                    "type": "`$STRING`",
                    "short": "Acs method base 64 encoded url and token"
                },
                {
                    "name": "threeDSecureId",
                    "title": "Three D Secure Id",
                    "type": "`$STRING`",
                    "short": "3DSecure transaction id"
                }
            ],
            "name": "three_d_secure_browser_init",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/3DS/init-card-details",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "3DS",
                                "init-card-details"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": {
                                    "cvv": "`reqdata.cvv`",
                                    "expiry": "`reqdata.expiry`",
                                    "pan": "`reqdata.pan`"
                                },
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "transaction_detail": {
            "fields": [
                {
                    "name": "amounts",
                    "title": "Amounts",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "auth",
                    "title": "Auth",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "card",
                    "title": "Card",
                    "type": "`$OBJECT`",
                    "short": "Details about the card used for the transaction"
                },
                {
                    "name": "customer",
                    "title": "Customer",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "description",
                    "title": "Description",
                    "type": "`$STRING`"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "short": "Transaction id."
                },
                {
                    "name": "items",
                    "title": "Items",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "level2",
                    "title": "Level2",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "level3",
                    "title": "Level3",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "overrides",
                    "title": "Overrides",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "shippingAddress",
                    "title": "Shipping Address",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "status",
                    "title": "Status",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???"
                },
                {
                    "name": "timestamp",
                    "title": "Timestamp",
                    "type": "`$STRING`",
                    "format": "date-time"
                },
                {
                    "name": "trace",
                    "title": "Trace",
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
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/payments/{transactionId}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payments",
                                "{transaction_id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "transactionId": "transaction_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    },
                                    {
                                        "name": "transaction_id",
                                        "orig": "transactionId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 1861
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "transaction_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{accountId}/payments/{transactionId}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payments",
                                "{transaction_id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "transactionId": "transaction_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    },
                                    {
                                        "name": "transaction_id",
                                        "orig": "transactionId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 1861
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "transaction_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "transaction_meta": {
            "fields": [
                {
                    "name": "customer",
                    "title": "Customer",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "description",
                    "title": "Description",
                    "type": "`$STRING`"
                },
                {
                    "name": "items",
                    "title": "Items",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "level2",
                    "title": "Level2",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "level3",
                    "title": "Level3",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "shippingAddress",
                    "title": "Shipping Address",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "trace",
                    "title": "Trace",
                    "type": "`$OBJECT`"
                }
            ],
            "name": "transaction_meta",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/payments/init",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "payments",
                                "init"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        },
        "webhook": {
            "fields": [
                {
                    "name": "event",
                    "title": "Event",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "format": "uuid"
                },
                {
                    "name": "url",
                    "title": "Url",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "Where we should sent a notification about updates",
                    "format": "url"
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
                            "kind": "http",
                            "method": "POST",
                            "orig": "/api/v4/accounts/{accountId}/webhooks",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "webhooks"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/webhooks",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "webhooks"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "120615523104"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "webhooks",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "webhookID": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "id",
                                        "orig": "webhookID",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "wbh_d193148ac2624de7b43a191682a8822f"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "webhooks",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "webhookID": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "id",
                                        "orig": "webhookID",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "wbh_d193148ac2624de7b43a191682a8822f"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified"
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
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
                            "parts": [
                                "api",
                                "v4",
                                "accounts",
                                "{account_id}",
                                "webhooks",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "accountId": "account_id",
                                    "webhookID": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "account_id",
                                        "orig": "accountId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": 120615523104
                                    },
                                    {
                                        "name": "id",
                                        "orig": "webhookID",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true,
                                        "example": "wbh_d193148ac2624de7b43a191682a8822f"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "account_id",
                                    "id"
                                ]
                            },
                            "credential": "unspecified",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        "$.main.kit.entity.account"
                    ]
                ]
            }
        }
    };
    servers = [
        {
            "name": "prod",
            "url": "https://api.payconex.net/",
            "scheme": "hmac"
        },
        {
            "name": "cert",
            "url": "https://api-cert.payconex.net",
            "scheme": "basicAuth"
        }
    ];
    credential = ["apikey", "secret"];
    needs = ["apikey", "secret"];
    schemes = [
        {
            "name": "hmac",
            "kind": "hmac",
            "credential": [
                "apikey",
                "secret"
            ],
            "needs": [
                "apikey",
                "secret"
            ],
            "hmac": {
                "body": {
                    "digest": "sha256",
                    "output": "hex"
                },
                "decode": "utf8",
                "digest": "sha256",
                "header": "authorization",
                "nonce": {
                    "bytes": 32,
                    "output": "hex"
                },
                "output": "hex",
                "path": "path",
                "sign": [
                    "",
                    "method",
                    " ",
                    "path",
                    "\n",
                    "nonce",
                    "\n",
                    "timestamp",
                    "\n\n",
                    "bodyhash",
                    ""
                ],
                "time": "unix",
                "value": [
                    "Hmac id=\"",
                    "id",
                    "\", nonce=\"",
                    "nonce",
                    "\", timestamp=\"",
                    "timestamp",
                    "\", response=\"",
                    "signature",
                    "\""
                ]
            }
        },
        {
            "name": "basicAuth",
            "kind": "basic",
            "credential": [
                "apikey",
                "secret"
            ],
            "needs": [
                "apikey",
                "secret"
            ],
            "auth": {
                "prefix": "Basic",
                "basic": true,
                "in": "header",
                "name": "Authorization"
            }
        }
    ];
}
const config = new Config();
exports.config = config;
//# sourceMappingURL=Config.js.map