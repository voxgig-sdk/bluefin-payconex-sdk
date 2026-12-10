// Generated API configuration (mirrors go/rust core/config).

const std = @import("std");
const h = @import("helpers.zig");
const types = @import("types.zig");
const Value = h.Value;
const Feature = types.Feature;

pub fn make_config() Value {
    return h.jo(&.{
        .{ "main", h.jo(&.{
            .{ "name", h.vstr("BluefinPayconex") },
            .{ "slug", h.vstr("bluefin-payconex") },
            .{ "version", h.vstr("0.1.1") },
            .{ "target", h.vstr("zig") },
        }) },
        .{ "feature", h.jo(&.{
            .{ "audit", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "actor", h.vstr("anonymous") },
                    .{ "max", h.vnum(1000) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "now", h.vstr("`$FUNCTION`") },
                    .{ "sink", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "clienttrack", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "clientVersion", h.vstr("0.0.1") },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "clientName", h.vstr("`$STRING`") },
                    .{ "clientVersion", h.vstr("`$STRING`") },
                    .{ "headers", h.vstr("`$MAP`") },
                    .{ "idgen", h.vstr("`$FUNCTION`") },
                    .{ "sessionId", h.vstr("`$STRING`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "debug", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "max", h.vnum(100) },
                    .{ "redact", h.ja(&.{
                        h.vstr("authorization"),
                        h.vstr("cookie"),
                        h.vstr("set-cookie"),
                        h.vstr("api-key"),
                        h.vstr("apikey"),
                        h.vstr("x-api-key"),
                        h.vstr("idempotency-key"),
                    }) },
                    .{ "trace", h.vbool(false) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "now", h.vstr("`$FUNCTION`") },
                    .{ "onEntry", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "hmac", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(true) },
                }) },
                .{ "optspec", h.omap() },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("sign") },
            }) },
            .{ "idempotency", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "header", h.vstr("Idempotency-Key") },
                    .{ "methods", h.ja(&.{
                        h.vstr("POST"),
                        h.vstr("PUT"),
                        h.vstr("PATCH"),
                        h.vstr("DELETE"),
                    }) },
                    .{ "ops", h.ja(&.{
                        h.vstr("create"),
                        h.vstr("update"),
                        h.vstr("remove"),
                    }) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "keygen", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "log", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "level", h.vstr("`$STRING`") },
                    .{ "logger", h.vstr("`$ANY`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "metrics", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "now", h.vstr("`$FUNCTION`") },
                    .{ "sink", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "paging", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "afterVar", h.vstr("after") },
                    .{ "cursorParam", h.vstr("cursor") },
                    .{ "firstVar", h.vstr("first") },
                    .{ "limitParam", h.vstr("limit") },
                    .{ "next", h.vstr("auto") },
                    .{ "pageParam", h.vstr("page") },
                    .{ "startPage", h.vnum(1) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "limit", h.vstr("`$NUMBER`") },
                    .{ "ops", h.vstr("`$LIST`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "ratelimit", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "rate", h.vnum(5) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "burst", h.vstr("`$NUMBER`") },
                    .{ "now", h.vstr("`$FUNCTION`") },
                    .{ "sleep", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("wrap") },
            }) },
            .{ "retry", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "factor", h.vnum(2) },
                    .{ "maxDelay", h.vnum(2000) },
                    .{ "minDelay", h.vnum(50) },
                    .{ "retries", h.vnum(2) },
                    .{ "statuses", h.ja(&.{
                        h.vnum(408),
                        h.vnum(425),
                        h.vnum(429),
                        h.vnum(500),
                        h.vnum(502),
                        h.vnum(503),
                        h.vnum(504),
                    }) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "jitter", h.vstr("`$BOOLEAN`") },
                    .{ "sleep", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("wrap") },
            }) },
            .{ "telemetry", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "exporter", h.vstr("`$FUNCTION`") },
                    .{ "headers", h.vstr("`$MAP`") },
                    .{ "idgen", h.vstr("`$FUNCTION`") },
                    .{ "now", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "test", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "binary", h.vstr("`$MAP`") },
                    .{ "entity", h.vstr("`$MAP`") },
                    .{ "net", h.vstr("`$MAP`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("base") },
            }) },
            .{ "timeout", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "ms", h.vnum(30000) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "clearTimer", h.vstr("`$FUNCTION`") },
                    .{ "now", h.vstr("`$FUNCTION`") },
                    .{ "setTimer", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("wrap") },
            }) },
        }) },
        .{ "options", h.jo(&.{
            .{ "base", h.vstr("https://api.payconex.net/") },
            .{ "auth", h.jo(&.{
                .{ "prefix", h.vstr("Bearer") },
            }) },
            .{ "headers", h.jo(&.{
                .{ "content-type", h.vstr("application/json") },
            }) },
            .{ "entity", h.jo(&.{
                .{ "account", h.omap() },
                .{ "account_updater_schedule_with_result", h.omap() },
                .{ "account_updater_subscription_with_result", h.omap() },
                .{ "account_updater_update", h.omap() },
                .{ "api_key", h.omap() },
                .{ "api_key_scope", h.omap() },
                .{ "apple_pay_merchant_detail", h.omap() },
                .{ "apple_pay_session", h.omap() },
                .{ "dynamic_descriptor", h.omap() },
                .{ "iframe", h.omap() },
                .{ "iframe_instance", h.omap() },
                .{ "n3_d", h.omap() },
                .{ "record", h.omap() },
                .{ "subscription", h.omap() },
                .{ "three_d_secure_browser_authenticate", h.omap() },
                .{ "three_d_secure_browser_init", h.omap() },
                .{ "transaction_detail", h.omap() },
                .{ "transaction_meta", h.omap() },
                .{ "webhook", h.omap() },
            }) },
        }) },
        .{ "entity", h.jo(&.{
            .{ "account", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("account") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/account-updater/pan/subscribe") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("pan") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscribe") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("pan"),
                                    h.vstr("subscribe"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "cards", h.vstr("`reqdata.card`") },
                                        .{ "enabled", h.vstr("`reqdata.enabled`") },
                                        .{ "periodDate", h.vstr("`reqdata.period_date`") },
                                        .{ "periodId", h.vstr("`reqdata.period_id`") },
                                        .{ "responseFormat", h.vstr("`reqdata.response_format`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("account_updater_pan_subscribe") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/account-updater/payconex/subscribe") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payconex") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscribe") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("payconex"),
                                    h.vstr("subscribe"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "enabled", h.vstr("`reqdata.enabled`") },
                                        .{ "periodDate", h.vstr("`reqdata.period_date`") },
                                        .{ "periodId", h.vstr("`reqdata.period_id`") },
                                        .{ "responseFormat", h.vstr("`reqdata.response_format`") },
                                        .{ "tokens", h.vstr("`reqdata.token`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("account_updater_payconex_subscribe") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("shieldconex") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscribe") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("shieldconex"),
                                    h.vstr("subscribe"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "enabled", h.vstr("`reqdata.enabled`") },
                                        .{ "periodDate", h.vstr("`reqdata.period_date`") },
                                        .{ "periodId", h.vstr("`reqdata.period_id`") },
                                        .{ "responseFormat", h.vstr("`reqdata.response_format`") },
                                        .{ "tokens", h.vstr("`reqdata.token`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("account_updater_shieldconex_subscribe") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.olist() },
                }) },
            }) },
            .{ "account_updater_schedule_with_result", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("When this record was created") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "title", h.vstr("Enabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Whether this record is enabled or not") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiry") },
                        .{ "title", h.vstr("Expiry") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The card expiration of the record") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The ID of this record") },
                        .{ "readOnly", h.vbool(true) },
                        .{ "format", h.vstr("uuid") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("mostRecentUpdate") },
                        .{ "title", h.vstr("Most Recent Update") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("token") },
                        .{ "title", h.vstr("Token") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The token that can be used to fetch the real PAN to be updated") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("type") },
                        .{ "title", h.vstr("Type") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The formats that an Account Updater schedule can be created with, and that the values can be returned in.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("updatedAt") },
                        .{ "title", h.vstr("Updated At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("When this record was updated") },
                        .{ "format", h.vstr("date-time") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("account_updater_schedule_with_result") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("schedules") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("schedule_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("results") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("schedules"),
                                    h.vstr("{schedule_id}"),
                                    h.vstr("results"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "scheduleId", h.vstr("schedule_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.records`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("schedule_id") },
                                            .{ "orig", h.vstr("scheduleId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("schedule_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "account_updater_subscription_with_result", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("account_updater_pan_updates") },
                        .{ "title", h.vstr("Account Updater Pan Updates") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("Details about the subscription to create") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When this schedule was created") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "title", h.vstr("Enabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Whether this schedule is enabled or not") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The ID of the schedule") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("periodDate") },
                        .{ "title", h.vstr("Period Date") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The date that should be used to calculate when a schedule should run") },
                        .{ "format", h.vstr("date") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("periodId") },
                        .{ "title", h.vstr("Period Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("How often a specified action should happen.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("records") },
                        .{ "title", h.vstr("Records") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("responseFormat") },
                        .{ "title", h.vstr("Response Format") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The formats that an Account Updater schedule can be created with, and that the values can be returned in.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("templateRef") },
                        .{ "title", h.vstr("Template Ref") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The ShieldConex template reference") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("updatedAt") },
                        .{ "title", h.vstr("Updated At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When this record was last updated") },
                        .{ "format", h.vstr("date-time") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("account_updater_subscription_with_result") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscriptions") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("subscription_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("pan") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("subscriptions"),
                                    h.vstr("{subscription_id}"),
                                    h.vstr("pan"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("subscription_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata.account_updater_pan_updates`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("subscription_id") },
                                            .{ "orig", h.vstr("subscriptionId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("account_updater_pan_updates"),
                                        h.vstr("subscription_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscriptions") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("subscription_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payconex") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("subscriptions"),
                                    h.vstr("{subscription_id}"),
                                    h.vstr("payconex"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("subscription_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata.account_updater_token_updates`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("subscription_id") },
                                            .{ "orig", h.vstr("subscriptionId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("payconex") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("account_updater_token_updates"),
                                        h.vstr("subscription_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscriptions") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("subscription_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("shieldconex") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("subscriptions"),
                                    h.vstr("{subscription_id}"),
                                    h.vstr("shieldconex"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("subscription_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata.account_updater_shieldconex_updates`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("subscription_id") },
                                            .{ "orig", h.vstr("subscriptionId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("shieldconex") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("account_updater_shieldconex_updates"),
                                        h.vstr("subscription_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                            h.vstr("$.main.kit.entity.subscription"),
                        }),
                    }) },
                }) },
            }) },
            .{ "account_updater_update", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("accountUpdaterScheduleRecordId") },
                        .{ "title", h.vstr("Account Updater Schedule Record Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The Account Updater Schedule record associated with this update") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("format") },
                        .{ "title", h.vstr("Format") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The formats that an Account Updater schedule can be created with, and that the values can be returned in.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The ID of this specific update") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("newExpiry") },
                        .{ "title", h.vstr("New Expiry") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The new expiry that was fetched from the Account Updater") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("newToken") },
                        .{ "title", h.vstr("New Token") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("oldExpiry") },
                        .{ "title", h.vstr("Old Expiry") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The old expiry from before the update happened") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("oldToken") },
                        .{ "title", h.vstr("Old Token") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("recurringSchedules") },
                        .{ "title", h.vstr("Recurring Schedules") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("The list of PayConex recurring schedules associated with this update") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "title", h.vstr("Status") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The status that was returned for a specific update request from the AccountUpdater Service.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("updateId") },
                        .{ "title", h.vstr("Update Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The ID linking updates together") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("updatedAt") },
                        .{ "title", h.vstr("Updated At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The time that the record was updated at") },
                        .{ "format", h.vstr("date-time") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("account_updater_update") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/updates/{updateId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("updates") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("update_id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("updates"),
                                    h.vstr("{update_id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "updateId", h.vstr("update_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("update_id") },
                                            .{ "orig", h.vstr("updateId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("update_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "api_key", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("accounts") },
                        .{ "title", h.vstr("Accounts") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "title", h.vstr("Enabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Indicates if the key is enabled.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiresAt") },
                        .{ "title", h.vstr("Expires At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Timestamp at which point this API Key will expire.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiresIn") },
                        .{ "title", h.vstr("Expires In") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("How long this key should live for.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The ID of this APIKey") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("label") },
                        .{ "title", h.vstr("Label") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("A word or short phrase that describes an API Key.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("methods") },
                        .{ "title", h.vstr("Methods") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("scopes") },
                        .{ "title", h.vstr("Scopes") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("secret") },
                        .{ "title", h.vstr("Secret") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Secret Key.") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("api_key") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/api-keys") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api-keys") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("api-keys"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "accounts", h.vstr("`reqdata.account`") },
                                        .{ "enabled", h.vstr("`reqdata.enabled`") },
                                        .{ "expiresAt", h.vstr("`reqdata.expires_at`") },
                                        .{ "expiresIn", h.vstr("`reqdata.expires_in`") },
                                        .{ "label", h.vstr("`reqdata.label`") },
                                        .{ "methods", h.vstr("`reqdata.method`") },
                                        .{ "scopes", h.vstr("`reqdata.scope`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/api-keys") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api-keys") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("api-keys"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(180000027666) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("limit") },
                                            .{ "orig", h.vstr("limit") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vnum(25) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("page") },
                                            .{ "orig", h.vstr("page") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vnum(5) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("query") },
                                            .{ "orig", h.vstr("query") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vstr("words to search") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/api-keys/{resourceId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api-keys") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("api-keys"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "resourceId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(180000027666) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("resourceId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("api_d193148ac2624de7b43a191682a8822f") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/api-keys/{resourceId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api-keys") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("api-keys"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "resourceId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(180000027666) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("resourceId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("api_d193148ac2624de7b43a191682a8822f") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/api-keys/{resourceId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api-keys") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("api-keys"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "resourceId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "accounts", h.vstr("`reqdata.account`") },
                                        .{ "enabled", h.vstr("`reqdata.enabled`") },
                                        .{ "expiresAt", h.vstr("`reqdata.expires_at`") },
                                        .{ "expiresIn", h.vstr("`reqdata.expires_in`") },
                                        .{ "label", h.vstr("`reqdata.label`") },
                                        .{ "methods", h.vstr("`reqdata.method`") },
                                        .{ "scopes", h.vstr("`reqdata.scope`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(180000027666) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("resourceId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("api_d193148ac2624de7b43a191682a8822f") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "api_key_scope", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("category") },
                        .{ "title", h.vstr("Category") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Scoped category") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("description") },
                        .{ "title", h.vstr("Description") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("A short description for the scope") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "title", h.vstr("Enabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Indicates if the scope is enabled.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("level") },
                        .{ "title", h.vstr("Level") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("The scopes level.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("scope") },
                        .{ "title", h.vstr("Scope") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an…") },
                    }),
                }) },
                .{ "name", h.vstr("api_key_scope") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/api-key-scopes") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api-key-scopes") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("api-key-scopes"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.omap() },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.olist() },
                }) },
            }) },
            .{ "apple_pay_merchant_detail", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("domains") },
                        .{ "title", h.vstr("Domains") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The list of domains registered with ApplePay") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("merchantUrl") },
                        .{ "title", h.vstr("Merchant Url") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The Merchant URL") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("partnerMerchantName") },
                        .{ "title", h.vstr("Partner Merchant Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The display name of the merchant") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("payconexAccountId") },
                        .{ "title", h.vstr("Payconex Account Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The Account ID of the account that made the request") },
                    }),
                }) },
                .{ "name", h.vstr("apple_pay_merchant_detail") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/applePay/enrollment") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("applePay") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("enrollment") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("applePay"),
                                    h.vstr("enrollment"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/applePay/enrollment") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("applePay") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("enrollment") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("applePay"),
                                    h.vstr("enrollment"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "apple_pay_session", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("displayName") },
                        .{ "title", h.vstr("Display Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The name that will be printed on the button") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("display_name") },
                        .{ "title", h.vstr("Display Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The name to be displayed on the payment sheet") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("domainName") },
                        .{ "title", h.vstr("Domain Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The domain that requested the payment session") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("epochTimestamp") },
                        .{ "title", h.vstr("Epoch Timestamp") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("The timestamp for when the session was requested") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiresAt") },
                        .{ "title", h.vstr("Expires At") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("When the session expires") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("merchantIdentifier") },
                        .{ "title", h.vstr("Merchant Identifier") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The Base64 representation of the merhchant identifier") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("merchantSessionIdentifier") },
                        .{ "title", h.vstr("Merchant Session Identifier") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The identifier for the current session") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("nonce") },
                        .{ "title", h.vstr("Nonce") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("A unique nonce") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("operationalAnalyticsIdentifier") },
                        .{ "title", h.vstr("Operational Analytics Identifier") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Identifier for Apple Analytics") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("referrer") },
                        .{ "title", h.vstr("Referrer") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The domain that the button will be loaded on") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("retries") },
                        .{ "title", h.vstr("Retries") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("The number of retries") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("signature") },
                        .{ "title", h.vstr("Signature") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The signature returned by Apple") },
                    }),
                }) },
                .{ "name", h.vstr("apple_pay_session") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/applePay/session") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("applePay") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("session") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("applePay"),
                                    h.vstr("session"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "dynamic_descriptor", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("city") },
                        .{ "title", h.vstr("City") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("City for the dynamic descriptor") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("descriptor") },
                        .{ "title", h.vstr("Descriptor") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Descriptor content") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The Alphanumeric ID of the dynamic descriptor") },
                        .{ "readOnly", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Name of the dynamic descriptor") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("state") },
                        .{ "title", h.vstr("State") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("dynamic_descriptor") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/dynamic_descriptors") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("dynamic_descriptors") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("dynamic_descriptors"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(180000027666) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/dynamic_descriptors") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("dynamic_descriptors") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("dynamic_descriptors"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(180000027666) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("limit") },
                                            .{ "orig", h.vstr("limit") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vnum(25) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("page") },
                                            .{ "orig", h.vstr("page") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vnum(5) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("query") },
                                            .{ "orig", h.vstr("query") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vstr("words to search") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("dynamic_descriptors") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("dynamic_descriptors"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(180000027666) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("ddesc_1669911404412ae74cd5eef8f463495d6b") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("dynamic_descriptors") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("dynamic_descriptors"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(180000027666) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("ddesc_1669911404412ae74cd5eef8f463495d6b") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("dynamic_descriptors") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("dynamic_descriptors"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(180000027666) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("ddesc_1669911404412ae74cd5eef8f463495d6b") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "iframe", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("achSettings") },
                        .{ "title", h.vstr("Ach Settings") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("allowedParentDomains") },
                        .{ "title", h.vstr("Allowed Parent Domains") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "list", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Only load the iframe if the parent page's domain matches one of the values.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("allowedPaymentMethods") },
                        .{ "title", h.vstr("Allowed Payment Methods") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "list", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cardSettings") },
                        .{ "title", h.vstr("Card Settings") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("clickToPaySettings") },
                        .{ "title", h.vstr("Click To Pay Settings") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("Settings for Click to Pay") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("currency") },
                        .{ "title", h.vstr("Currency") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("uuid") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("label") },
                        .{ "title", h.vstr("Label") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "list", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("A word or short phrase that describes the iframe instance.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("language") },
                        .{ "title", h.vstr("Language") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The language to render the payment form in") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("timeout") },
                        .{ "title", h.vstr("Timeout") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "short", h.vstr("timeout in seconds") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("iframe") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payment-iframe") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "achSettings", h.vstr("`reqdata.ach_setting`") },
                                        .{ "allowedParentDomains", h.vstr("`reqdata.allowed_parent_domain`") },
                                        .{ "allowedPaymentMethods", h.vstr("`reqdata.allowed_payment_method`") },
                                        .{ "cardSettings", h.vstr("`reqdata.card_setting`") },
                                        .{ "clickToPaySettings", h.vstr("`reqdata.click_to_pay_setting`") },
                                        .{ "currency", h.vstr("`reqdata.currency`") },
                                        .{ "label", h.vstr("`reqdata.label`") },
                                        .{ "language", h.vstr("`reqdata.language`") },
                                        .{ "timeout", h.vstr("`reqdata.timeout`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payment-iframe") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payment-iframe") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("iframe_id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                    h.vstr("{iframe_id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "iframeId", h.vstr("iframe_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("iframe_id") },
                                            .{ "orig", h.vstr("iframeId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("ifr_d193148ac2624de7b43a191682a8822f") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("iframe_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payment-iframe") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("iframe_id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                    h.vstr("{iframe_id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "iframeId", h.vstr("iframe_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("iframe_id") },
                                            .{ "orig", h.vstr("iframeId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("ifr_d193148ac2624de7b43a191682a8822f") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("iframe_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payment-iframe") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("iframe_id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                    h.vstr("{iframe_id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "iframeId", h.vstr("iframe_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "achSettings", h.vstr("`reqdata.ach_setting`") },
                                        .{ "allowedParentDomains", h.vstr("`reqdata.allowed_parent_domain`") },
                                        .{ "allowedPaymentMethods", h.vstr("`reqdata.allowed_payment_method`") },
                                        .{ "cardSettings", h.vstr("`reqdata.card_setting`") },
                                        .{ "clickToPaySettings", h.vstr("`reqdata.click_to_pay_setting`") },
                                        .{ "currency", h.vstr("`reqdata.currency`") },
                                        .{ "label", h.vstr("`reqdata.label`") },
                                        .{ "language", h.vstr("`reqdata.language`") },
                                        .{ "timeout", h.vstr("`reqdata.timeout`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("iframe_id") },
                                            .{ "orig", h.vstr("iframeId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("ifr_d193148ac2624de7b43a191682a8822f") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("iframe_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "iframe_instance", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("amount") },
                        .{ "title", h.vstr("Amount") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The amount that the payment iFrame is for") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("currency") },
                        .{ "title", h.vstr("Currency") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("customer") },
                        .{ "title", h.vstr("Customer") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("initializeTransaction") },
                        .{ "title", h.vstr("Initialize Transaction") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Make a tranaction init in the background") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("label") },
                        .{ "title", h.vstr("Label") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("A word or short phrase that describes the iframe instance.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("language") },
                        .{ "title", h.vstr("Language") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("reference") },
                        .{ "title", h.vstr("Reference") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Merchant reference.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("timeout") },
                        .{ "title", h.vstr("Timeout") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "short", h.vstr("timeout in seconds") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("tokens") },
                        .{ "title", h.vstr("Tokens") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("iframe_instance") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payment-iframe") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("payment_iframe_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("instance") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("init") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                    h.vstr("{payment_iframe_id}"),
                                    h.vstr("instance"),
                                    h.vstr("init"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "iframeId", h.vstr("payment_iframe_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "amount", h.vstr("`reqdata.amount`") },
                                        .{ "currency", h.vstr("`reqdata.currency`") },
                                        .{ "customer", h.vstr("`reqdata.customer`") },
                                        .{ "initializeTransaction", h.vstr("`reqdata.initialize_transaction`") },
                                        .{ "label", h.vstr("`reqdata.label`") },
                                        .{ "language", h.vstr("`reqdata.language`") },
                                        .{ "reference", h.vstr("`reqdata.reference`") },
                                        .{ "timeout", h.vstr("`reqdata.timeout`") },
                                        .{ "tokens", h.vstr("`reqdata.token`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("payment_iframe_id") },
                                            .{ "orig", h.vstr("iframeId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("payment_iframe_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payment-iframe") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("payment_iframe_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("instance") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                    h.vstr("{payment_iframe_id}"),
                                    h.vstr("instance"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "iframeId", h.vstr("payment_iframe_id") },
                                        .{ "iframeInstanceId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("iframeInstanceId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("payment_iframe_id") },
                                            .{ "orig", h.vstr("iframeId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                        h.vstr("payment_iframe_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "n3_d", h.jo(&.{
                .{ "fields", h.olist() },
                .{ "name", h.vstr("n3_d") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/3DS/{resourceId}/status") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("3DS") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("resource_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("status") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("3DS"),
                                    h.vstr("{resource_id}"),
                                    h.vstr("status"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "resourceId", h.vstr("resource_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("resource_id") },
                                            .{ "orig", h.vstr("resourceId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("tds_23d0e53de3c64e94887116da65abc8ce") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("status") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("resource_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "record", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("record") },
                .{ "op", h.jo(&.{
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscriptions") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("subscription_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("records") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("subscriptions"),
                                    h.vstr("{subscription_id}"),
                                    h.vstr("records"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "recordId", h.vstr("id") },
                                        .{ "subscriptionId", h.vstr("subscription_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("recordId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("subscription_id") },
                                            .{ "orig", h.vstr("subscriptionId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                        h.vstr("subscription_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                            h.vstr("$.main.kit.entity.subscription"),
                        }),
                    }) },
                }) },
            }) },
            .{ "subscription", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When this schedule was created") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "title", h.vstr("Enabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Whether this schedule is enabled or not") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The ID of the schedule") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("periodDate") },
                        .{ "title", h.vstr("Period Date") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The date that should be used to calculate when a schedule should run") },
                        .{ "format", h.vstr("date") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("periodId") },
                        .{ "title", h.vstr("Period Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("How often a specified action should happen.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("records") },
                        .{ "title", h.vstr("Records") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("responseFormat") },
                        .{ "title", h.vstr("Response Format") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The formats that an Account Updater schedule can be created with, and that the values can be returned in.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("templateRef") },
                        .{ "title", h.vstr("Template Ref") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The ShieldConex template reference") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("updatedAt") },
                        .{ "title", h.vstr("Updated At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When this record was last updated") },
                        .{ "format", h.vstr("date-time") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("subscription") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscriptions") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("subscriptions"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("subscriptionId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscriptions") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("subscriptions"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("subscriptionId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("account-updater") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscriptions") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("subscriptions"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "enabled", h.vstr("`reqdata.enabled`") },
                                        .{ "periodDate", h.vstr("`reqdata.period_date`") },
                                        .{ "periodId", h.vstr("`reqdata.period_id`") },
                                        .{ "responseFormat", h.vstr("`reqdata.response_format`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("subscriptionId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "three_d_secure_browser_authenticate", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("browser") },
                        .{ "title", h.vstr("Browser") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("card") },
                        .{ "title", h.vstr("Card") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("challenge") },
                        .{ "title", h.vstr("Challenge") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("customer") },
                        .{ "title", h.vstr("Customer") },
                        .{ "type", h.ja(&.{
                            h.vstr("`$ONE`"),
                            h.ja(&.{
                                h.vstr("`$OBJECT`"),
                                h.vstr("`$NULL`"),
                            }),
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("purchase") },
                        .{ "title", h.vstr("Purchase") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("serverTransactionID") },
                        .{ "title", h.vstr("Server Transaction Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("server transaction id") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("shipping") },
                        .{ "title", h.vstr("Shipping") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "title", h.vstr("Status") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("3DS Internal status") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("threeDSecureChallengeIndicator") },
                        .{ "title", h.vstr("Three D Secure Challenge Indicator") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("threeDSecureId") },
                        .{ "title", h.vstr("Three D Secure Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("3DSecure transaction id") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("trace") },
                        .{ "title", h.vstr("Trace") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                }) },
                .{ "name", h.vstr("three_d_secure_browser_authenticate") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("3DS") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("resource_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("browser-authenticate") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("3DS"),
                                    h.vstr("{resource_id}"),
                                    h.vstr("browser-authenticate"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "resourceId", h.vstr("resource_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "browser", h.vstr("`reqdata.browser`") },
                                        .{ "card", h.vstr("`reqdata.card`") },
                                        .{ "customer", h.vstr("`reqdata.customer`") },
                                        .{ "purchase", h.vstr("`reqdata.purchase`") },
                                        .{ "shipping", h.vstr("`reqdata.shipping`") },
                                        .{ "threeDSecureChallengeIndicator", h.vstr("`reqdata.three_d_secure_challenge_indicator`") },
                                        .{ "trace", h.vstr("`reqdata.trace`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("resource_id") },
                                            .{ "orig", h.vstr("resourceId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("tds_23d0e53de3c64e94887116da65abc8ce") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("resource_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "three_d_secure_browser_init", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("acsResultUrl") },
                        .{ "title", h.vstr("Acs Result Url") },
                        .{ "type", h.ja(&.{
                            h.vstr("`$ONE`"),
                            h.ja(&.{
                                h.vstr("`$STRING`"),
                                h.vstr("`$NULL`"),
                            }),
                        }) },
                        .{ "short", h.vstr("acs result checker url") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("acsUrl") },
                        .{ "title", h.vstr("Acs Url") },
                        .{ "type", h.ja(&.{
                            h.vstr("`$ONE`"),
                            h.ja(&.{
                                h.vstr("`$STRING`"),
                                h.vstr("`$NULL`"),
                            }),
                        }) },
                        .{ "short", h.vstr("acs url") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cvv") },
                        .{ "title", h.vstr("Cvv") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("number") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiry") },
                        .{ "title", h.vstr("Expiry") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The expiration date of the card") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("pan") },
                        .{ "title", h.vstr("Pan") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("number") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("paymentDetailsReference") },
                        .{ "title", h.vstr("Payment Details Reference") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("This is a reference to your payment details, separate to your Bluefin Payment token reference") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("serverTransactionID") },
                        .{ "title", h.vstr("Server Transaction Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("server transaction id") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "title", h.vstr("Status") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("3DS Internal status") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("threeDSecureData") },
                        .{ "title", h.vstr("Three D Secure Data") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Acs method base 64 encoded url and token") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("threeDSecureId") },
                        .{ "title", h.vstr("Three D Secure Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("3DSecure transaction id") },
                    }),
                }) },
                .{ "name", h.vstr("three_d_secure_browser_init") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/3DS/init-card-details") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("3DS") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("init-card-details") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("3DS"),
                                    h.vstr("init-card-details"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "cvv", h.vstr("`reqdata.cvv`") },
                                        .{ "expiry", h.vstr("`reqdata.expiry`") },
                                        .{ "pan", h.vstr("`reqdata.pan`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "transaction_detail", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("amounts") },
                        .{ "title", h.vstr("Amounts") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("auth") },
                        .{ "title", h.vstr("Auth") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("card") },
                        .{ "title", h.vstr("Card") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("Details about the card used for the transaction") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("customer") },
                        .{ "title", h.vstr("Customer") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("description") },
                        .{ "title", h.vstr("Description") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Transaction id.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("items") },
                        .{ "title", h.vstr("Items") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("level2") },
                        .{ "title", h.vstr("Level2") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("level3") },
                        .{ "title", h.vstr("Level3") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("overrides") },
                        .{ "title", h.vstr("Overrides") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("shippingAddress") },
                        .{ "title", h.vstr("Shipping Address") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "title", h.vstr("Status") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("timestamp") },
                        .{ "title", h.vstr("Timestamp") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("trace") },
                        .{ "title", h.vstr("Trace") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("transaction_detail") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payments/{transactionId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payments") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("transaction_id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payments"),
                                    h.vstr("{transaction_id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "transactionId", h.vstr("transaction_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("transaction_id") },
                                            .{ "orig", h.vstr("transactionId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(1861) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("transaction_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payments/{transactionId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payments") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("transaction_id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payments"),
                                    h.vstr("{transaction_id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "transactionId", h.vstr("transaction_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("transaction_id") },
                                            .{ "orig", h.vstr("transactionId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(1861) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("transaction_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "transaction_meta", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("customer") },
                        .{ "title", h.vstr("Customer") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("description") },
                        .{ "title", h.vstr("Description") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("items") },
                        .{ "title", h.vstr("Items") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("level2") },
                        .{ "title", h.vstr("Level2") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("level3") },
                        .{ "title", h.vstr("Level3") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("shippingAddress") },
                        .{ "title", h.vstr("Shipping Address") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("trace") },
                        .{ "title", h.vstr("Trace") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                }) },
                .{ "name", h.vstr("transaction_meta") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payments/init") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("payments") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("init") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payments"),
                                    h.vstr("init"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "webhook", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("event") },
                        .{ "title", h.vstr("Event") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("uuid") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("url") },
                        .{ "title", h.vstr("Url") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Where we should sent a notification about updates") },
                        .{ "format", h.vstr("url") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("webhook") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/webhooks") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("webhooks"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/webhooks") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("webhooks"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("120615523104") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/webhooks/{webhookID}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "webhookID", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("webhookID") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("wbh_d193148ac2624de7b43a191682a8822f") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/webhooks/{webhookID}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "webhookID", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("webhookID") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("wbh_d193148ac2624de7b43a191682a8822f") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/webhooks/{webhookID}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("api") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v4") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("accounts") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("account_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "webhookID", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("accountId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vnum(120615523104) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("webhookID") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "example", h.vstr("wbh_d193148ac2624de7b43a191682a8822f") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("unspecified") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("$.main.kit.entity.account"),
                        }),
                    }) },
                }) },
            }) },
        }) },
        .{ "servers", h.ja(&.{
            h.jo(&.{
                .{ "name", h.vstr("prod") },
                .{ "url", h.vstr("https://api.payconex.net/") },
                .{ "scheme", h.vstr("hmac") },
            }),
            h.jo(&.{
                .{ "name", h.vstr("cert") },
                .{ "url", h.vstr("https://api-cert.payconex.net") },
                .{ "scheme", h.vstr("basicAuth") },
            }),
        }) },
        .{ "credential", h.ja(&.{
            h.vstr("apikey"),
            h.vstr("secret"),
        }) },
        .{ "needs", h.ja(&.{
            h.vstr("apikey"),
            h.vstr("secret"),
        }) },
        .{ "schemes", h.ja(&.{
            h.jo(&.{
                .{ "name", h.vstr("hmac") },
                .{ "kind", h.vstr("hmac") },
                .{ "credential", h.ja(&.{
                    h.vstr("apikey"),
                    h.vstr("secret"),
                }) },
                .{ "needs", h.ja(&.{
                    h.vstr("apikey"),
                    h.vstr("secret"),
                }) },
                .{ "hmac", h.jo(&.{
                    .{ "body", h.jo(&.{
                        .{ "digest", h.vstr("sha256") },
                        .{ "output", h.vstr("hex") },
                    }) },
                    .{ "decode", h.vstr("utf8") },
                    .{ "digest", h.vstr("sha256") },
                    .{ "header", h.vstr("authorization") },
                    .{ "nonce", h.jo(&.{
                        .{ "bytes", h.vnum(32) },
                        .{ "output", h.vstr("hex") },
                    }) },
                    .{ "output", h.vstr("hex") },
                    .{ "path", h.vstr("path") },
                    .{ "sign", h.ja(&.{
                        h.vstr(""),
                        h.vstr("method"),
                        h.vstr(" "),
                        h.vstr("path"),
                        h.vstr("\n"),
                        h.vstr("nonce"),
                        h.vstr("\n"),
                        h.vstr("timestamp"),
                        h.vstr("\n\n"),
                        h.vstr("bodyhash"),
                        h.vstr(""),
                    }) },
                    .{ "time", h.vstr("unix") },
                    .{ "value", h.ja(&.{
                        h.vstr("Hmac id=\""),
                        h.vstr("id"),
                        h.vstr("\", nonce=\""),
                        h.vstr("nonce"),
                        h.vstr("\", timestamp=\""),
                        h.vstr("timestamp"),
                        h.vstr("\", response=\""),
                        h.vstr("signature"),
                        h.vstr("\""),
                    }) },
                }) },
            }),
            h.jo(&.{
                .{ "name", h.vstr("basicAuth") },
                .{ "kind", h.vstr("basic") },
                .{ "credential", h.ja(&.{
                    h.vstr("apikey"),
                    h.vstr("secret"),
                }) },
                .{ "needs", h.ja(&.{
                    h.vstr("apikey"),
                    h.vstr("secret"),
                }) },
                .{ "auth", h.jo(&.{
                    .{ "prefix", h.vstr("Basic") },
                    .{ "basic", h.vbool(true) },
                    .{ "in", h.vstr("header") },
                    .{ "name", h.vstr("Authorization") },
                }) },
            }),
        }) },
    });
}

// SHARED CONFIG (sdkgen rung L2).
//
// The SDK reads the config on every request and never writes to it, so one
// instance is shared by every client rather than rebuilt per client. Above the
// size threshold make_config re-parses the whole embedded JSON, so this is the
// difference between parsing the model once and once per client.
//
// Value nodes are arena-allocated and reference-stable, so the shared value is
// genuinely one structure, not a copy.
var shared_config_val: ?Value = null;

/// The process-wide config, built once on first use.
///
/// The returned Value SHARES its nodes: treat it as read-only. Callers that
/// need to mutate should use make_config, which always returns a fresh copy.
pub fn shared_config() Value {
    if (shared_config_val) |c| return c;
    const c = make_config();
    shared_config_val = c;
    return c;
}

pub fn make_feature(name: []const u8) Feature {
    if (std.mem.eql(u8, name, "audit")) return @import("../feature/audit.zig").AuditFeature.make();
    if (std.mem.eql(u8, name, "cache")) return @import("../feature/cache.zig").CacheFeature.make();
    if (std.mem.eql(u8, name, "clienttrack")) return @import("../feature/clienttrack.zig").ClienttrackFeature.make();
    if (std.mem.eql(u8, name, "cost")) return @import("../feature/cost.zig").CostFeature.make();
    if (std.mem.eql(u8, name, "debug")) return @import("../feature/debug.zig").DebugFeature.make();
    if (std.mem.eql(u8, name, "idempotency")) return @import("../feature/idempotency.zig").IdempotencyFeature.make();
    if (std.mem.eql(u8, name, "log")) return @import("../feature/log.zig").LogFeature.make();
    if (std.mem.eql(u8, name, "metrics")) return @import("../feature/metrics.zig").MetricsFeature.make();
    if (std.mem.eql(u8, name, "netsim")) return @import("../feature/netsim.zig").NetsimFeature.make();
    if (std.mem.eql(u8, name, "paging")) return @import("../feature/paging.zig").PagingFeature.make();
    if (std.mem.eql(u8, name, "proxy")) return @import("../feature/proxy.zig").ProxyFeature.make();
    if (std.mem.eql(u8, name, "ratelimit")) return @import("../feature/ratelimit.zig").RatelimitFeature.make();
    if (std.mem.eql(u8, name, "rbac")) return @import("../feature/rbac.zig").RbacFeature.make();
    if (std.mem.eql(u8, name, "retry")) return @import("../feature/retry.zig").RetryFeature.make();
    if (std.mem.eql(u8, name, "streaming")) return @import("../feature/streaming.zig").StreamingFeature.make();
    if (std.mem.eql(u8, name, "telemetry")) return @import("../feature/telemetry.zig").TelemetryFeature.make();
    if (std.mem.eql(u8, name, "test")) return @import("../feature/test.zig").TestFeature.make();
    if (std.mem.eql(u8, name, "timeout")) return @import("../feature/timeout.zig").TimeoutFeature.make();
    if (std.mem.eql(u8, name, "hmac")) return @import("../feature/hmac.zig").HmacFeature.make();
    return @import("../feature/base.zig").BaseFeature.make();
}
