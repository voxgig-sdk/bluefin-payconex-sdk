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
                .{ "strict", h.vbool(false) },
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
                .{ "strict", h.vbool(false) },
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
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "now", h.vstr("`$FUNCTION`") },
                    .{ "onEntry", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(false) },
                .{ "transport", h.vstr("none") },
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
                .{ "strict", h.vbool(false) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "log", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(true) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "level", h.vstr("`$STRING`") },
                    .{ "logger", h.vstr("`$ANY`") },
                }) },
                .{ "strict", h.vbool(false) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "metrics", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "now", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(false) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "paging", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "afterVar", h.vstr("after") },
                    .{ "cursorParam", h.vstr("cursor") },
                    .{ "firstVar", h.vstr("first") },
                    .{ "limitParam", h.vstr("limit") },
                    .{ "pageParam", h.vstr("page") },
                    .{ "startPage", h.vnum(1) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "limit", h.vstr("`$NUMBER`") },
                    .{ "ops", h.vstr("`$LIST`") },
                }) },
                .{ "strict", h.vbool(false) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "ratelimit", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "burst", h.vnum(5) },
                    .{ "rate", h.vnum(5) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "now", h.vstr("`$FUNCTION`") },
                    .{ "sleep", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(false) },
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
                .{ "strict", h.vbool(false) },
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
                .{ "strict", h.vbool(false) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "test", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "entity", h.vstr("`$MAP`") },
                    .{ "net", h.vstr("`$MAP`") },
                }) },
                .{ "strict", h.vbool(false) },
                .{ "transport", h.vstr("base") },
            }) },
            .{ "timeout", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "ms", h.vnum(30000) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "clearTimer", h.vstr("`$FUNCTION`") },
                    .{ "setTimer", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(false) },
                .{ "transport", h.vstr("wrap") },
            }) },
        }) },
        .{ "options", h.jo(&.{
            .{ "base", h.vstr("https://api.payconex.net/") },
            .{ "auth", h.jo(&.{
                .{ "prefix", h.vstr("Basic") },
                .{ "basic", h.vbool(true) },
            }) },
            .{ "headers", h.jo(&.{
                .{ "content-type", h.vstr("application/json") },
            }) },
            .{ "entity", h.jo(&.{
                .{ "account_updater", h.omap() },
                .{ "account_updater_schedule", h.omap() },
                .{ "account_updater_schedule_with_result", h.omap() },
                .{ "account_updater_subscription_with_result", h.omap() },
                .{ "account_updater_update", h.omap() },
                .{ "api_key", h.omap() },
                .{ "apple_pay_merchant_detail", h.omap() },
                .{ "apple_pay_session", h.omap() },
                .{ "dynamic_descriptor", h.omap() },
                .{ "i_frame_create_instance", h.omap() },
                .{ "i_frame_instance", h.omap() },
                .{ "iframe", h.omap() },
                .{ "init", h.omap() },
                .{ "list_api_key_scopes_entry", h.omap() },
                .{ "payment_iframe", h.omap() },
                .{ "three_d_secure_auth", h.omap() },
                .{ "three_d_secure_browser_init", h.omap() },
                .{ "three_d_secure_status", h.omap() },
                .{ "transaction_detail", h.omap() },
                .{ "webhook", h.omap() },
            }) },
        }) },
        .{ "entity", h.jo(&.{
            .{ "account_updater", h.jo(&.{
                .{ "fields", h.olist() },
                .{ "name", h.vstr("account_updater") },
                .{ "op", h.jo(&.{
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("record_id") },
                                            .{ "orig", h.vstr("record_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("subscription_id") },
                                            .{ "orig", h.vstr("subscription_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "recordId", h.vstr("record_id") },
                                        .{ "subscriptionId", h.vstr("subscription_id") },
                                    }) },
                                }) },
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
                                        .{ "var", h.vstr("record_id") },
                                    }),
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("record_id"),
                                        h.vstr("subscription_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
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
                                    h.vstr("{record_id}"),
                                }) },
                            }),
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("subscription_id") },
                                            .{ "orig", h.vstr("subscription_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("subscription_id") },
                                    }) },
                                }) },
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
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("subscription_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("subscriptions"),
                                    h.vstr("{subscription_id}"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                            h.vstr("subscription"),
                        }),
                        h.ja(&.{
                            h.vstr("account"),
                            h.vstr("subscription"),
                            h.vstr("record"),
                        }),
                    }) },
                }) },
            }) },
            .{ "account_updater_schedule", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "short", h.vstr("Whether the schedule is enabled or disabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("date") },
                        .{ "name", h.vstr("periodDate") },
                        .{ "short", h.vstr("The date that should be used for calculating when a token should be sent to card_sync") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("periodId") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("How often a specified action should happen.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("responseFormat") },
                        .{ "short", h.vstr("The formats that an Account Updater schedule can be created with, and that the values can be returned in.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("tokens") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "union", h.jo(&.{
                            .{ "branches", h.vnum(2) },
                            .{ "count", h.vnum(1) },
                            .{ "depth", h.vnum(3) },
                        }) },
                    }),
                }) },
                .{ "name", h.vstr("account_updater_schedule") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/account-updater/payconex/subscribe") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                        .{ "lit", h.vstr("payconex") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscribe") },
                                    }),
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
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
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("payconex"),
                                    h.vstr("subscribe"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "account_updater_schedule_with_result", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("cards") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("date-time") },
                        .{ "name", h.vstr("createdAt") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("When this record was created") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "op", h.jo(&.{
                            .{ "list", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$BOOLEAN`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Whether the schedule is enabled or disabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiry") },
                        .{ "short", h.vstr("The card expiration of the record") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("uuid") },
                        .{ "name", h.vstr("id") },
                        .{ "readOnly", h.vbool(true) },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The ID of this record") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("mostRecentUpdate") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("date") },
                        .{ "name", h.vstr("periodDate") },
                        .{ "short", h.vstr("The date that should be used for calculating when a token should be sent to card_sync") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("periodId") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("How often a specified action should happen.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("responseFormat") },
                        .{ "short", h.vstr("The formats that an Account Updater schedule can be created with, and that the values can be returned in.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("token") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The token that can be used to fetch the real PAN to be updated") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("tokens") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "union", h.jo(&.{
                            .{ "branches", h.vnum(2) },
                            .{ "count", h.vnum(1) },
                            .{ "depth", h.vnum(3) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("type") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The formats that an Account Updater schedule can be created with, and that the values can be returned in.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("date-time") },
                        .{ "name", h.vstr("updatedAt") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("When this record was updated") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("account_updater_schedule_with_result") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/account-updater/pan/subscribe") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                        .{ "lit", h.vstr("pan") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscribe") },
                                    }),
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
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
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("pan"),
                                    h.vstr("subscribe"),
                                }) },
                            }),
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                        .{ "lit", h.vstr("shieldconex") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("subscribe") },
                                    }),
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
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
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("shieldconex"),
                                    h.vstr("subscribe"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("schedule_id") },
                                            .{ "orig", h.vstr("schedule_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "scheduleId", h.vstr("schedule_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("schedule_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.records`") },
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
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                        h.ja(&.{
                            h.vstr("account"),
                            h.vstr("schedule"),
                        }),
                    }) },
                }) },
            }) },
            .{ "account_updater_subscription_with_result", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "format", h.vstr("date-time") },
                        .{ "name", h.vstr("createdAt") },
                        .{ "short", h.vstr("When this schedule was created") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "short", h.vstr("Whether this schedule is enabled or not") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "short", h.vstr("The ID of the schedule") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("date") },
                        .{ "name", h.vstr("periodDate") },
                        .{ "short", h.vstr("The date that should be used to calculate when a schedule should run") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("periodId") },
                        .{ "short", h.vstr("How often a specified action should happen.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("records") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("responseFormat") },
                        .{ "short", h.vstr("The formats that an Account Updater schedule can be created with, and that the values can be returned in.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("templateRef") },
                        .{ "short", h.vstr("The ShieldConex template reference") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("date-time") },
                        .{ "name", h.vstr("updatedAt") },
                        .{ "short", h.vstr("When this record was last updated") },
                        .{ "type", h.vstr("`$STRING`") },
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
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("subscription_id") },
                                            .{ "orig", h.vstr("subscription_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("subscription_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("subscription_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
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
                            }),
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("subscription_id") },
                                            .{ "orig", h.vstr("subscription_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("subscription_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("subscription_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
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
                            }),
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("subscription_id") },
                                            .{ "orig", h.vstr("subscription_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("subscription_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("subscription_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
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
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("subscription_id") },
                                            .{ "orig", h.vstr("subscription_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("subscription_id") },
                                    }) },
                                }) },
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
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("subscription_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("subscriptions"),
                                    h.vstr("{subscription_id}"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("css_42ffe2fd59e74d719970f1c966430323") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("subscription_id") },
                                            .{ "orig", h.vstr("subscription_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "subscriptionId", h.vstr("subscription_id") },
                                    }) },
                                }) },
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
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("subscription_id"),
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
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("subscriptions"),
                                    h.vstr("{subscription_id}"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                            h.vstr("subscription"),
                        }),
                    }) },
                }) },
            }) },
            .{ "account_updater_update", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("accountUpdaterScheduleRecordId") },
                        .{ "short", h.vstr("The Account Updater Schedule record associated with this update") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("format") },
                        .{ "short", h.vstr("The formats that an Account Updater schedule can be created with, and that the values can be returned in.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "short", h.vstr("The ID of this specific update") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("newExpiry") },
                        .{ "short", h.vstr("The new expiry that was fetched from the Account Updater") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("newToken") },
                        .{ "short", h.vstr("The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("oldExpiry") },
                        .{ "short", h.vstr("The old expiry from before the update happened") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("oldToken") },
                        .{ "short", h.vstr("The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("recurringSchedules") },
                        .{ "short", h.vstr("The list of PayConex recurring schedules associated with this update") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "short", h.vstr("The status that was returned for a specific update request from the AccountUpdater Service.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("updateId") },
                        .{ "short", h.vstr("The ID linking updates together") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("date-time") },
                        .{ "name", h.vstr("updatedAt") },
                        .{ "short", h.vstr("The time that the record was updated at") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("account_updater_update") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("update_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{account}/account-updater/updates/{updateId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "account", h.vstr("account_id") },
                                        .{ "updateId", h.vstr("id") },
                                    }) },
                                }) },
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
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("account-updater"),
                                    h.vstr("updates"),
                                    h.vstr("{id}"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "api_key", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("accounts") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "short", h.vstr("Indicates if the key is enabled.") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("date-time") },
                        .{ "name", h.vstr("expiresAt") },
                        .{ "short", h.vstr("Timestamp at which point this API Key will expire.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiresIn") },
                        .{ "short", h.vstr("How long this key should live for.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "short", h.vstr("The ID of this APIKey") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("label") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("A word or short phrase that describes an API Key.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("methods") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("scopes") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("secret") },
                        .{ "short", h.vstr("Secret Key.") },
                        .{ "type", h.vstr("`$STRING`") },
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
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/api-keys") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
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
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("api-keys"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(180000027666) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(25) },
                                            .{ "kind", h.vstr("query") },
                                            .{ "name", h.vstr("limit") },
                                            .{ "orig", h.vstr("limit") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vnum(5) },
                                            .{ "kind", h.vstr("query") },
                                            .{ "name", h.vstr("page") },
                                            .{ "orig", h.vstr("page") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("words to search") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "name", h.vstr("query") },
                                            .{ "orig", h.vstr("query") },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/api-keys") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("limit"),
                                        h.vstr("page"),
                                        h.vstr("query"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("api-keys"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(180000027666) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("api_d193148ac2624de7b43a191682a8822f") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("resource_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/api-keys/{resourceId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "resourceId", h.vstr("id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("api-keys"),
                                    h.vstr("{id}"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(180000027666) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("api_d193148ac2624de7b43a191682a8822f") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("resource_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/api-keys/{resourceId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "resourceId", h.vstr("id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("api-keys"),
                                    h.vstr("{id}"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(180000027666) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("api_d193148ac2624de7b43a191682a8822f") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("resource_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/api-keys/{resourceId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "resourceId", h.vstr("id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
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
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("api-keys"),
                                    h.vstr("{id}"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "apple_pay_merchant_detail", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("domains") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The list of domains registered with ApplePay") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("merchantUrl") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The Merchant URL") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("partnerMerchantName") },
                        .{ "short", h.vstr("The display name of the merchant") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("payconexAccountId") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The Account ID of the account that made the request") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "name", h.vstr("apple_pay_merchant_detail") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/applePay/enrollment") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("applePay"),
                                    h.vstr("enrollment"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/applePay/enrollment") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.domains`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("applePay"),
                                    h.vstr("enrollment"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "apple_pay_session", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("displayName") },
                        .{ "short", h.vstr("The name that will be printed on the button") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("display_name") },
                        .{ "short", h.vstr("The name to be displayed on the payment sheet") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("domainName") },
                        .{ "short", h.vstr("The domain that requested the payment session") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("epochTimestamp") },
                        .{ "short", h.vstr("The timestamp for when the session was requested") },
                        .{ "type", h.vstr("`$INTEGER`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiresAt") },
                        .{ "short", h.vstr("When the session expires") },
                        .{ "type", h.vstr("`$INTEGER`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("merchantIdentifier") },
                        .{ "short", h.vstr("The Base64 representation of the merhchant identifier") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("merchantSessionIdentifier") },
                        .{ "short", h.vstr("The identifier for the current session") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("nonce") },
                        .{ "short", h.vstr("A unique nonce") },
                        .{ "type", h.vstr("`$INTEGER`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("operationalAnalyticsIdentifier") },
                        .{ "short", h.vstr("Identifier for Apple Analytics") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("referrer") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The domain that the button will be loaded on") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("retries") },
                        .{ "short", h.vstr("The number of retries") },
                        .{ "type", h.vstr("`$INTEGER`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("signature") },
                        .{ "short", h.vstr("The signature returned by Apple") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "name", h.vstr("apple_pay_session") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/applePay/session") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("applePay"),
                                    h.vstr("session"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "dynamic_descriptor", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("city") },
                        .{ "short", h.vstr("City for the dynamic descriptor") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("descriptor") },
                        .{ "short", h.vstr("Descriptor content") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "readOnly", h.vbool(true) },
                        .{ "short", h.vstr("The Alphanumeric ID of the dynamic descriptor") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "short", h.vstr("Name of the dynamic descriptor") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("state") },
                        .{ "type", h.vstr("`$STRING`") },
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
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(180000027666) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/dynamic_descriptors") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("dynamic_descriptors"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(180000027666) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(25) },
                                            .{ "kind", h.vstr("query") },
                                            .{ "name", h.vstr("limit") },
                                            .{ "orig", h.vstr("limit") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vnum(5) },
                                            .{ "kind", h.vstr("query") },
                                            .{ "name", h.vstr("page") },
                                            .{ "orig", h.vstr("page") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("words to search") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "name", h.vstr("query") },
                                            .{ "orig", h.vstr("query") },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/dynamic_descriptors") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("limit"),
                                        h.vstr("page"),
                                        h.vstr("query"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("dynamic_descriptors"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(180000027666) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("ddesc_1669911404412ae74cd5eef8f463495d6b") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("dynamic_descriptors"),
                                    h.vstr("{id}"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(180000027666) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("ddesc_1669911404412ae74cd5eef8f463495d6b") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("dynamic_descriptors"),
                                    h.vstr("{id}"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(180000027666) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("ddesc_1669911404412ae74cd5eef8f463495d6b") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("dynamic_descriptors"),
                                    h.vstr("{id}"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "i_frame_create_instance", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("amount") },
                        .{ "short", h.vstr("The amount that the payment iFrame is for") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("currency") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("customer") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("initializeTransaction") },
                        .{ "short", h.vstr("Make a tranaction init in the background") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("label") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("A word or short phrase that describes the iframe instance.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("language") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("reference") },
                        .{ "short", h.vstr("Merchant reference.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("timeout") },
                        .{ "short", h.vstr("timeout in seconds") },
                        .{ "type", h.vstr("`$NUMBER`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("tokens") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                }) },
                .{ "name", h.vstr("i_frame_create_instance") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("payment_iframe_id") },
                                            .{ "orig", h.vstr("iframe_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "iframeId", h.vstr("payment_iframe_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("payment_iframe_id"),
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
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                            h.vstr("payment_iframe"),
                        }),
                    }) },
                }) },
            }) },
            .{ "i_frame_instance", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("i_frame_instance") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("iframe_instance_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("payment_iframe_id") },
                                            .{ "orig", h.vstr("iframe_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "iframeId", h.vstr("payment_iframe_id") },
                                        .{ "iframeInstanceId", h.vstr("id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                        h.vstr("payment_iframe_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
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
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                            h.vstr("payment_iframe"),
                        }),
                    }) },
                }) },
            }) },
            .{ "iframe", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("achSettings") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("allowedParentDomains") },
                        .{ "op", h.jo(&.{
                            .{ "list", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Only load the iframe if the parent page's domain matches one of the values.") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("allowedPaymentMethods") },
                        .{ "op", h.jo(&.{
                            .{ "list", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cardSettings") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("clickToPaySettings") },
                        .{ "short", h.vstr("Settings for Click to Pay") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("currency") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("uuid") },
                        .{ "name", h.vstr("id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("label") },
                        .{ "op", h.jo(&.{
                            .{ "list", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("A word or short phrase that describes the iframe instance.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("language") },
                        .{ "short", h.vstr("The language to render the payment form in") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("timeout") },
                        .{ "short", h.vstr("timeout in seconds") },
                        .{ "type", h.vstr("`$NUMBER`") },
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
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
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
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("ifr_d193148ac2624de7b43a191682a8822f") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("iframe_id") },
                                            .{ "orig", h.vstr("iframe_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "iframeId", h.vstr("iframe_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("iframe_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                    h.vstr("{iframe_id}"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("ifr_d193148ac2624de7b43a191682a8822f") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("iframe_id") },
                                            .{ "orig", h.vstr("iframe_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "iframeId", h.vstr("iframe_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("iframe_id"),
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
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                    h.vstr("{iframe_id}"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                        h.ja(&.{
                            h.vstr("account"),
                            h.vstr("payment_iframe"),
                        }),
                    }) },
                }) },
            }) },
            .{ "init", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("customer") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("description") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("items") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("level2") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("level3") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("shippingAddress") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("trace") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                }) },
                .{ "name", h.vstr("init") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payments/init") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payments"),
                                    h.vstr("init"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "list_api_key_scopes_entry", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("category") },
                        .{ "short", h.vstr("Scoped category") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("description") },
                        .{ "short", h.vstr("A short description for the scope") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "short", h.vstr("Indicates if the scope is enabled.") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("level") },
                        .{ "short", h.vstr("The scopes level.") },
                        .{ "type", h.vstr("`$INTEGER`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("scope") },
                        .{ "short", h.vstr("| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account…") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "name", h.vstr("list_api_key_scopes_entry") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.omap() },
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
                                .{ "select", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("api-key-scopes"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.olist() },
                }) },
            }) },
            .{ "payment_iframe", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("payment_iframe") },
                .{ "op", h.jo(&.{
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("ifr_d193148ac2624de7b43a191682a8822f") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("iframe_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "iframeId", h.vstr("id") },
                                    }) },
                                }) },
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
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payment-iframe"),
                                    h.vstr("{id}"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "three_d_secure_auth", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("browser") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("card") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("customer") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("form") },
                        .{ "type", h.vstr("`$ANY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("purchase") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("responseCode") },
                        .{ "short", h.vstr("Response code") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("responseMessage") },
                        .{ "short", h.vstr("Response Message") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("shipping") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("threeDSecureChallengeIndicator") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("trace") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("transactionID") },
                        .{ "short", h.vstr("3D Secure Id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "name", h.vstr("three_d_secure_auth") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("tds_23d0e53de3c64e94887116da65abc8ce") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("3_d_id") },
                                            .{ "orig", h.vstr("resource_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "resourceId", h.vstr("3_d_id") },
                                    }) },
                                }) },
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
                                        .{ "var", h.vstr("3_d_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("browser-authenticate") },
                                    }),
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("3_d_id"),
                                        h.vstr("account_id"),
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
                                    .{ "res", h.vstr("`body.challenge`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("3DS"),
                                    h.vstr("{3_d_id}"),
                                    h.vstr("browser-authenticate"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                            h.vstr("3_d"),
                        }),
                    }) },
                }) },
            }) },
            .{ "three_d_secure_browser_init", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("acsResultUrl") },
                        .{ "short", h.vstr("acs result checker url") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("acsUrl") },
                        .{ "short", h.vstr("acs url") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("number") },
                        .{ "name", h.vstr("cvv") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiry") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The expiration date of the card") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("number") },
                        .{ "name", h.vstr("pan") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("paymentDetailsReference") },
                        .{ "short", h.vstr("This is a reference to your payment details, separate to your Bluefin Payment token reference") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("serverTransactionID") },
                        .{ "short", h.vstr("server transaction id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "short", h.vstr("3DS Internal status") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("threeDSecureData") },
                        .{ "short", h.vstr("Acs method base 64 encoded url and token") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("threeDSecureId") },
                        .{ "short", h.vstr("3DSecure transaction id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "name", h.vstr("three_d_secure_browser_init") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/3DS/init-card-details") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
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
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("3DS"),
                                    h.vstr("init-card-details"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                    }) },
                }) },
            }) },
            .{ "three_d_secure_status", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("error") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("info") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("serverTransactionID") },
                        .{ "short", h.vstr("server transaction id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "short", h.vstr("3DS Internal status") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("threeDSecure") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("threeDSecureId") },
                        .{ "short", h.vstr("3DSecure transaction id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "name", h.vstr("three_d_secure_status") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("tds_23d0e53de3c64e94887116da65abc8ce") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("3_d_id") },
                                            .{ "orig", h.vstr("resource_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/3DS/{resourceId}/status") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "resourceId", h.vstr("3_d_id") },
                                    }) },
                                }) },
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
                                        .{ "var", h.vstr("3_d_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("status") },
                                    }),
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("3_d_id"),
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("3DS"),
                                    h.vstr("{3_d_id}"),
                                    h.vstr("status"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                            h.vstr("3_d"),
                        }),
                    }) },
                }) },
            }) },
            .{ "transaction_detail", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("amounts") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("auth") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("card") },
                        .{ "short", h.vstr("Details about the card used for the transaction") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("customer") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("description") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "short", h.vstr("Transaction id.") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("items") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("level2") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("level3") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("overrides") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("shippingAddress") },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$OBJECT`") },
                            }) },
                        }) },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("date-time") },
                        .{ "name", h.vstr("timestamp") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("trace") },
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
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vnum(1861) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("transaction_id") },
                                            .{ "orig", h.vstr("transaction_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payments/{transactionId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "transactionId", h.vstr("transaction_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("transaction_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payments"),
                                    h.vstr("{transaction_id}"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vnum(1861) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("transaction_id") },
                                            .{ "orig", h.vstr("transaction_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/payments/{transactionId}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "transactionId", h.vstr("transaction_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("transaction_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("payments"),
                                    h.vstr("{transaction_id}"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                            h.vstr("payment"),
                        }),
                    }) },
                }) },
            }) },
            .{ "webhook", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("event") },
                        .{ "req", h.vbool(true) },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("uuid") },
                        .{ "name", h.vstr("id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "format", h.vstr("url") },
                        .{ "name", h.vstr("url") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Where we should sent a notification about updates") },
                        .{ "type", h.vstr("`$STRING`") },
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
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/webhooks") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("webhooks"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vstr("120615523104") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/webhooks") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("webhooks"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("wbh_d193148ac2624de7b43a191682a8822f") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("webhook_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/webhooks/{webhookID}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "webhookID", h.vstr("id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{id}"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("wbh_d193148ac2624de7b43a191682a8822f") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("webhook_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/webhooks/{webhookID}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "webhookID", h.vstr("id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{id}"),
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "example", h.vnum(120615523104) },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("account_id") },
                                            .{ "orig", h.vstr("account_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                        h.jo(&.{
                                            .{ "example", h.vstr("wbh_d193148ac2624de7b43a191682a8822f") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("webhook_id") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "type", h.vstr("`$STRING`") },
                                        }),
                                    }) },
                                }) },
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/api/v4/accounts/{accountId}/webhooks/{webhookID}") },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "accountId", h.vstr("account_id") },
                                        .{ "webhookID", h.vstr("id") },
                                    }) },
                                }) },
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
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("account_id"),
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("api"),
                                    h.vstr("v4"),
                                    h.vstr("accounts"),
                                    h.vstr("{account_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{id}"),
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.vstr("account"),
                        }),
                    }) },
                }) },
            }) },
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
    return @import("../feature/base.zig").BaseFeature.make();
}
