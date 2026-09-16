// BluefinPayconex SDK - generated model configuration and feature
// factory. GENERATED from the API model - do not edit by hand.

namespace BluefinPayconexSdk;

public static class SdkConfig
{
    public static Dictionary<string, object?> MakeConfig()
    {
        return new Dictionary<string, object?>
        {
            ["main"] = new Dictionary<string, object?>
            {
                ["name"] = "BluefinPayconex",
                ["slug"] = "bluefin-payconex",
                ["version"] = "0.1.1",
                ["target"] = "csharp",
            },
            ["feature"] = new Dictionary<string, object?>
            {
                ["audit"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["actor"] = "anonymous",
                        ["max"] = 1000,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["now"] = "`$FUNCTION`",
                        ["sink"] = "`$FUNCTION`",
                    },
                    ["strict"] = false,
                    ["transport"] = "none",
                },
                ["clienttrack"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["clientVersion"] = "0.0.1",
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["clientName"] = "`$STRING`",
                        ["clientVersion"] = "`$STRING`",
                        ["headers"] = "`$MAP`",
                        ["idgen"] = "`$FUNCTION`",
                        ["sessionId"] = "`$STRING`",
                    },
                    ["strict"] = false,
                    ["transport"] = "none",
                },
                ["debug"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["max"] = 100,
                        ["redact"] = new List<object?>
                        {
                            "authorization",
                            "cookie",
                            "set-cookie",
                            "api-key",
                            "apikey",
                            "x-api-key",
                            "idempotency-key",
                        },
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["now"] = "`$FUNCTION`",
                        ["onEntry"] = "`$FUNCTION`",
                    },
                    ["strict"] = false,
                    ["transport"] = "none",
                },
                ["idempotency"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["header"] = "Idempotency-Key",
                        ["methods"] = new List<object?>
                        {
                            "POST",
                            "PUT",
                            "PATCH",
                            "DELETE",
                        },
                        ["ops"] = new List<object?>
                        {
                            "create",
                            "update",
                            "remove",
                        },
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["keygen"] = "`$FUNCTION`",
                    },
                    ["strict"] = false,
                    ["transport"] = "none",
                },
                ["log"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = true,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["level"] = "`$STRING`",
                        ["logger"] = "`$ANY`",
                    },
                    ["strict"] = false,
                    ["transport"] = "none",
                },
                ["metrics"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["now"] = "`$FUNCTION`",
                    },
                    ["strict"] = false,
                    ["transport"] = "none",
                },
                ["paging"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["afterVar"] = "after",
                        ["cursorParam"] = "cursor",
                        ["firstVar"] = "first",
                        ["limitParam"] = "limit",
                        ["pageParam"] = "page",
                        ["startPage"] = 1,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["limit"] = "`$NUMBER`",
                        ["ops"] = "`$LIST`",
                    },
                    ["strict"] = false,
                    ["transport"] = "none",
                },
                ["ratelimit"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["burst"] = 5,
                        ["rate"] = 5,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["now"] = "`$FUNCTION`",
                        ["sleep"] = "`$FUNCTION`",
                    },
                    ["strict"] = false,
                    ["transport"] = "wrap",
                },
                ["retry"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["factor"] = 2,
                        ["maxDelay"] = 2000,
                        ["minDelay"] = 50,
                        ["retries"] = 2,
                        ["statuses"] = new List<object?>
                        {
                            408,
                            425,
                            429,
                            500,
                            502,
                            503,
                            504,
                        },
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["jitter"] = "`$BOOLEAN`",
                        ["sleep"] = "`$FUNCTION`",
                    },
                    ["strict"] = false,
                    ["transport"] = "wrap",
                },
                ["telemetry"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["exporter"] = "`$FUNCTION`",
                        ["headers"] = "`$MAP`",
                        ["idgen"] = "`$FUNCTION`",
                        ["now"] = "`$FUNCTION`",
                    },
                    ["strict"] = false,
                    ["transport"] = "none",
                },
                ["test"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["entity"] = "`$MAP`",
                        ["net"] = "`$MAP`",
                    },
                    ["strict"] = false,
                    ["transport"] = "base",
                },
                ["timeout"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["ms"] = 30000,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["clearTimer"] = "`$FUNCTION`",
                        ["setTimer"] = "`$FUNCTION`",
                    },
                    ["strict"] = false,
                    ["transport"] = "wrap",
                },
            },
            ["options"] = new Dictionary<string, object?>
            {
                ["base"] = "https://api.payconex.net/",
                ["auth"] = new Dictionary<string, object?>
                {
                    ["prefix"] = "Basic",
                    ["basic"] = true,
                },
                ["headers"] = new Dictionary<string, object?>
                {
                    ["content-type"] = "application/json",
                },
                ["entity"] = new Dictionary<string, object?>
                {
                    ["account_updater"] = new Dictionary<string, object?>(),
                    ["account_updater_schedule"] = new Dictionary<string, object?>(),
                    ["account_updater_schedule_with_result"] = new Dictionary<string, object?>(),
                    ["account_updater_subscription_with_result"] = new Dictionary<string, object?>(),
                    ["account_updater_update"] = new Dictionary<string, object?>(),
                    ["api_key"] = new Dictionary<string, object?>(),
                    ["apple_pay_merchant_detail"] = new Dictionary<string, object?>(),
                    ["apple_pay_session"] = new Dictionary<string, object?>(),
                    ["dynamic_descriptor"] = new Dictionary<string, object?>(),
                    ["i_frame_create_instance"] = new Dictionary<string, object?>(),
                    ["i_frame_instance"] = new Dictionary<string, object?>(),
                    ["iframe"] = new Dictionary<string, object?>(),
                    ["init"] = new Dictionary<string, object?>(),
                    ["list_api_key_scopes_entry"] = new Dictionary<string, object?>(),
                    ["payment_iframe"] = new Dictionary<string, object?>(),
                    ["three_d_secure_auth"] = new Dictionary<string, object?>(),
                    ["three_d_secure_browser_init"] = new Dictionary<string, object?>(),
                    ["three_d_secure_status"] = new Dictionary<string, object?>(),
                    ["transaction_detail"] = new Dictionary<string, object?>(),
                    ["webhook"] = new Dictionary<string, object?>(),
                },
            },
            ["entity"] = new Dictionary<string, object?>
            {
                ["account_updater"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>(),
                    ["name"] = "account_updater",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "record_id",
                                                ["orig"] = "record_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "subscription_id",
                                                ["orig"] = "subscription_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["recordId"] = "record_id",
                                            ["subscriptionId"] = "subscription_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "subscriptions",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "subscription_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "records",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "record_id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "record_id",
                                            "subscription_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "subscriptions",
                                        "{subscription_id}",
                                        "records",
                                        "{record_id}",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "subscription_id",
                                                ["orig"] = "subscription_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "subscription_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "subscriptions",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "subscription_id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "subscription_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "subscriptions",
                                        "{subscription_id}",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                                "subscription",
                            },
                            new List<object?>
                            {
                                "account",
                                "subscription",
                                "record",
                            },
                        },
                    },
                },
                ["account_updater_schedule"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["short"] = "Whether the schedule is enabled or disabled",
                            ["type"] = "`$BOOLEAN`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "date",
                            ["name"] = "periodDate",
                            ["short"] = "The date that should be used for calculating when a token should be sent to card_sync",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "periodId",
                            ["req"] = true,
                            ["short"] = "How often a specified action should happen.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "responseFormat",
                            ["short"] = "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "tokens",
                            ["req"] = true,
                            ["type"] = "`$ARRAY`",
                            ["union"] = new Dictionary<string, object?>
                            {
                                ["branches"] = 2,
                                ["count"] = 1,
                                ["depth"] = 3,
                            },
                        },
                    },
                    ["name"] = "account_updater_schedule",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/account-updater/payconex/subscribe",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payconex",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "subscribe",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["enabled"] = "`reqdata.enabled`",
                                            ["periodDate"] = "`reqdata.period_date`",
                                            ["periodId"] = "`reqdata.period_id`",
                                            ["responseFormat"] = "`reqdata.response_format`",
                                            ["tokens"] = "`reqdata.token`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "payconex",
                                        "subscribe",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                        },
                    },
                },
                ["account_updater_schedule_with_result"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cards",
                            ["req"] = true,
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "date-time",
                            ["name"] = "createdAt",
                            ["req"] = true,
                            ["short"] = "When this record was created",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["list"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$BOOLEAN`",
                                },
                            },
                            ["short"] = "Whether the schedule is enabled or disabled",
                            ["type"] = "`$BOOLEAN`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiry",
                            ["short"] = "The card expiration of the record",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "uuid",
                            ["name"] = "id",
                            ["readOnly"] = true,
                            ["req"] = true,
                            ["short"] = "The ID of this record",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "mostRecentUpdate",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "date",
                            ["name"] = "periodDate",
                            ["short"] = "The date that should be used for calculating when a token should be sent to card_sync",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "periodId",
                            ["req"] = true,
                            ["short"] = "How often a specified action should happen.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "responseFormat",
                            ["short"] = "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "token",
                            ["req"] = true,
                            ["short"] = "The token that can be used to fetch the real PAN to be updated",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "tokens",
                            ["req"] = true,
                            ["type"] = "`$ARRAY`",
                            ["union"] = new Dictionary<string, object?>
                            {
                                ["branches"] = 2,
                                ["count"] = 1,
                                ["depth"] = 3,
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "type",
                            ["req"] = true,
                            ["short"] = "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "date-time",
                            ["name"] = "updatedAt",
                            ["req"] = true,
                            ["short"] = "When this record was updated",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "account_updater_schedule_with_result",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "pan",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "subscribe",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["cards"] = "`reqdata.card`",
                                            ["enabled"] = "`reqdata.enabled`",
                                            ["periodDate"] = "`reqdata.period_date`",
                                            ["periodId"] = "`reqdata.period_id`",
                                            ["responseFormat"] = "`reqdata.response_format`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "pan",
                                        "subscribe",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "shieldconex",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "subscribe",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["enabled"] = "`reqdata.enabled`",
                                            ["periodDate"] = "`reqdata.period_date`",
                                            ["periodId"] = "`reqdata.period_id`",
                                            ["responseFormat"] = "`reqdata.response_format`",
                                            ["tokens"] = "`reqdata.token`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "shieldconex",
                                        "subscribe",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                                ["kind"] = "param",
                                                ["name"] = "schedule_id",
                                                ["orig"] = "schedule_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["scheduleId"] = "schedule_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "schedules",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "schedule_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "results",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "schedule_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.records`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "schedules",
                                        "{schedule_id}",
                                        "results",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                            new List<object?>
                            {
                                "account",
                                "schedule",
                            },
                        },
                    },
                },
                ["account_updater_subscription_with_result"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["format"] = "date-time",
                            ["name"] = "createdAt",
                            ["short"] = "When this schedule was created",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["short"] = "Whether this schedule is enabled or not",
                            ["type"] = "`$BOOLEAN`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["short"] = "The ID of the schedule",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "date",
                            ["name"] = "periodDate",
                            ["short"] = "The date that should be used to calculate when a schedule should run",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "periodId",
                            ["short"] = "How often a specified action should happen.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "records",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "responseFormat",
                            ["short"] = "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "templateRef",
                            ["short"] = "The ShieldConex template reference",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "date-time",
                            ["name"] = "updatedAt",
                            ["short"] = "When this record was last updated",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "account_updater_subscription_with_result",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                                ["kind"] = "param",
                                                ["name"] = "subscription_id",
                                                ["orig"] = "subscription_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "subscription_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "subscriptions",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "subscription_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "pan",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "subscription_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "subscriptions",
                                        "{subscription_id}",
                                        "pan",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                                ["kind"] = "param",
                                                ["name"] = "subscription_id",
                                                ["orig"] = "subscription_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "subscription_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "subscriptions",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "subscription_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payconex",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "subscription_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "subscriptions",
                                        "{subscription_id}",
                                        "payconex",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                                ["kind"] = "param",
                                                ["name"] = "subscription_id",
                                                ["orig"] = "subscription_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "subscription_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "subscriptions",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "subscription_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "shieldconex",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "subscription_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "subscriptions",
                                        "{subscription_id}",
                                        "shieldconex",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                                ["kind"] = "param",
                                                ["name"] = "subscription_id",
                                                ["orig"] = "subscription_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "subscription_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "subscriptions",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "subscription_id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "subscription_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "subscriptions",
                                        "{subscription_id}",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                                ["kind"] = "param",
                                                ["name"] = "subscription_id",
                                                ["orig"] = "subscription_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "subscription_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "subscriptions",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "subscription_id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "subscription_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["enabled"] = "`reqdata.enabled`",
                                            ["periodDate"] = "`reqdata.period_date`",
                                            ["periodId"] = "`reqdata.period_id`",
                                            ["responseFormat"] = "`reqdata.response_format`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "subscriptions",
                                        "{subscription_id}",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                                "subscription",
                            },
                        },
                    },
                },
                ["account_updater_update"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "accountUpdaterScheduleRecordId",
                            ["short"] = "The Account Updater Schedule record associated with this update",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "format",
                            ["short"] = "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["short"] = "The ID of this specific update",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "newExpiry",
                            ["short"] = "The new expiry that was fetched from the Account Updater",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "newToken",
                            ["short"] = "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "oldExpiry",
                            ["short"] = "The old expiry from before the update happened",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "oldToken",
                            ["short"] = "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "recurringSchedules",
                            ["short"] = "The list of PayConex recurring schedules associated with this update",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["short"] = "The status that was returned for a specific update request from the AccountUpdater Service.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "updateId",
                            ["short"] = "The ID linking updates together",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "date-time",
                            ["name"] = "updatedAt",
                            ["short"] = "The time that the record was updated at",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "account_updater_update",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "update_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/updates/{updateId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["updateId"] = "id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "account-updater",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "updates",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "updates",
                                        "{id}",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                        },
                    },
                },
                ["api_key"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "accounts",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["short"] = "Indicates if the key is enabled.",
                            ["type"] = "`$BOOLEAN`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "date-time",
                            ["name"] = "expiresAt",
                            ["short"] = "Timestamp at which point this API Key will expire.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresIn",
                            ["short"] = "How long this key should live for.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["short"] = "The ID of this APIKey",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "label",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "A word or short phrase that describes an API Key.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "methods",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "scopes",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "secret",
                            ["short"] = "Secret Key.",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "api_key",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/api-keys",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api-keys",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["accounts"] = "`reqdata.account`",
                                            ["enabled"] = "`reqdata.enabled`",
                                            ["expiresAt"] = "`reqdata.expires_at`",
                                            ["expiresIn"] = "`reqdata.expires_in`",
                                            ["label"] = "`reqdata.label`",
                                            ["methods"] = "`reqdata.method`",
                                            ["scopes"] = "`reqdata.scope`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "api-keys",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 180000027666L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 25,
                                                ["kind"] = "query",
                                                ["name"] = "limit",
                                                ["orig"] = "limit",
                                                ["type"] = "`$INTEGER`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 5,
                                                ["kind"] = "query",
                                                ["name"] = "page",
                                                ["orig"] = "page",
                                                ["type"] = "`$INTEGER`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "words to search",
                                                ["kind"] = "query",
                                                ["name"] = "query",
                                                ["orig"] = "query",
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/api-keys",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api-keys",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "limit",
                                            "page",
                                            "query",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "api-keys",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 180000027666L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "api_d193148ac2624de7b43a191682a8822f",
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "resource_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["resourceId"] = "id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api-keys",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "api-keys",
                                        "{id}",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 180000027666L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "api_d193148ac2624de7b43a191682a8822f",
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "resource_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["resourceId"] = "id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api-keys",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "api-keys",
                                        "{id}",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 180000027666L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "api_d193148ac2624de7b43a191682a8822f",
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "resource_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["resourceId"] = "id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api-keys",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["accounts"] = "`reqdata.account`",
                                            ["enabled"] = "`reqdata.enabled`",
                                            ["expiresAt"] = "`reqdata.expires_at`",
                                            ["expiresIn"] = "`reqdata.expires_in`",
                                            ["label"] = "`reqdata.label`",
                                            ["methods"] = "`reqdata.method`",
                                            ["scopes"] = "`reqdata.scope`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "api-keys",
                                        "{id}",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                        },
                    },
                },
                ["apple_pay_merchant_detail"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "domains",
                            ["req"] = true,
                            ["short"] = "The list of domains registered with ApplePay",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "merchantUrl",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["req"] = true,
                            ["short"] = "The Merchant URL",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "partnerMerchantName",
                            ["short"] = "The display name of the merchant",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "payconexAccountId",
                            ["req"] = true,
                            ["short"] = "The Account ID of the account that made the request",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["name"] = "apple_pay_merchant_detail",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$INTEGER`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/applePay/enrollment",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "applePay",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "enrollment",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "applePay",
                                        "enrollment",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$INTEGER`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/applePay/enrollment",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "applePay",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "enrollment",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.domains`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "applePay",
                                        "enrollment",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                        },
                    },
                },
                ["apple_pay_session"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "displayName",
                            ["short"] = "The name that will be printed on the button",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "display_name",
                            ["short"] = "The name to be displayed on the payment sheet",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "domainName",
                            ["short"] = "The domain that requested the payment session",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "epochTimestamp",
                            ["short"] = "The timestamp for when the session was requested",
                            ["type"] = "`$INTEGER`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresAt",
                            ["short"] = "When the session expires",
                            ["type"] = "`$INTEGER`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "merchantIdentifier",
                            ["short"] = "The Base64 representation of the merhchant identifier",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "merchantSessionIdentifier",
                            ["short"] = "The identifier for the current session",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "nonce",
                            ["short"] = "A unique nonce",
                            ["type"] = "`$INTEGER`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "operationalAnalyticsIdentifier",
                            ["short"] = "Identifier for Apple Analytics",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "referrer",
                            ["req"] = true,
                            ["short"] = "The domain that the button will be loaded on",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "retries",
                            ["short"] = "The number of retries",
                            ["type"] = "`$INTEGER`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "signature",
                            ["short"] = "The signature returned by Apple",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["name"] = "apple_pay_session",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$INTEGER`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/applePay/session",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "applePay",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "session",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "applePay",
                                        "session",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                        },
                    },
                },
                ["dynamic_descriptor"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "city",
                            ["short"] = "City for the dynamic descriptor",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "descriptor",
                            ["short"] = "Descriptor content",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["readOnly"] = true,
                            ["short"] = "The Alphanumeric ID of the dynamic descriptor",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["short"] = "Name of the dynamic descriptor",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "state",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "dynamic_descriptor",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 180000027666L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/dynamic_descriptors",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "dynamic_descriptors",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "dynamic_descriptors",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 180000027666L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 25,
                                                ["kind"] = "query",
                                                ["name"] = "limit",
                                                ["orig"] = "limit",
                                                ["type"] = "`$INTEGER`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 5,
                                                ["kind"] = "query",
                                                ["name"] = "page",
                                                ["orig"] = "page",
                                                ["type"] = "`$INTEGER`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "words to search",
                                                ["kind"] = "query",
                                                ["name"] = "query",
                                                ["orig"] = "query",
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/dynamic_descriptors",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "dynamic_descriptors",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "limit",
                                            "page",
                                            "query",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "dynamic_descriptors",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 180000027666L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "ddesc_1669911404412ae74cd5eef8f463495d6b",
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "dynamic_descriptors",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "dynamic_descriptors",
                                        "{id}",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 180000027666L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "ddesc_1669911404412ae74cd5eef8f463495d6b",
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "dynamic_descriptors",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "dynamic_descriptors",
                                        "{id}",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 180000027666L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "ddesc_1669911404412ae74cd5eef8f463495d6b",
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "dynamic_descriptors",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "dynamic_descriptors",
                                        "{id}",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                        },
                    },
                },
                ["i_frame_create_instance"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "amount",
                            ["short"] = "The amount that the payment iFrame is for",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "currency",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "customer",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "initializeTransaction",
                            ["short"] = "Make a tranaction init in the background",
                            ["type"] = "`$BOOLEAN`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "label",
                            ["req"] = true,
                            ["short"] = "A word or short phrase that describes the iframe instance.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "language",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "reference",
                            ["short"] = "Merchant reference.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "timeout",
                            ["short"] = "timeout in seconds",
                            ["type"] = "`$NUMBER`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "tokens",
                            ["type"] = "`$ARRAY`",
                        },
                    },
                    ["name"] = "i_frame_create_instance",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
                                                ["kind"] = "param",
                                                ["name"] = "payment_iframe_id",
                                                ["orig"] = "iframe_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["iframeId"] = "payment_iframe_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payment-iframe",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "payment_iframe_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "instance",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "init",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "payment_iframe_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["amount"] = "`reqdata.amount`",
                                            ["currency"] = "`reqdata.currency`",
                                            ["customer"] = "`reqdata.customer`",
                                            ["initializeTransaction"] = "`reqdata.initialize_transaction`",
                                            ["label"] = "`reqdata.label`",
                                            ["language"] = "`reqdata.language`",
                                            ["reference"] = "`reqdata.reference`",
                                            ["timeout"] = "`reqdata.timeout`",
                                            ["tokens"] = "`reqdata.token`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                        "{payment_iframe_id}",
                                        "instance",
                                        "init",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                                "payment_iframe",
                            },
                        },
                    },
                },
                ["i_frame_instance"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "i_frame_instance",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "iframe_instance_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
                                                ["kind"] = "param",
                                                ["name"] = "payment_iframe_id",
                                                ["orig"] = "iframe_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["iframeId"] = "payment_iframe_id",
                                            ["iframeInstanceId"] = "id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payment-iframe",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "payment_iframe_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "instance",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                            "payment_iframe_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                        "{payment_iframe_id}",
                                        "instance",
                                        "{id}",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                                "payment_iframe",
                            },
                        },
                    },
                },
                ["iframe"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "achSettings",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "allowedParentDomains",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["list"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$ARRAY`",
                                },
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                            ["req"] = true,
                            ["short"] = "Only load the iframe if the parent page's domain matches one of the values.",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "allowedPaymentMethods",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["list"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$ARRAY`",
                                },
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                            ["req"] = true,
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cardSettings",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "clickToPaySettings",
                            ["short"] = "Settings for Click to Pay",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "currency",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "uuid",
                            ["name"] = "id",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "label",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["list"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["req"] = true,
                            ["short"] = "A word or short phrase that describes the iframe instance.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "language",
                            ["short"] = "The language to render the payment form in",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "timeout",
                            ["short"] = "timeout in seconds",
                            ["type"] = "`$NUMBER`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "iframe",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payment-iframe",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["achSettings"] = "`reqdata.ach_setting`",
                                            ["allowedParentDomains"] = "`reqdata.allowed_parent_domain`",
                                            ["allowedPaymentMethods"] = "`reqdata.allowed_payment_method`",
                                            ["cardSettings"] = "`reqdata.card_setting`",
                                            ["clickToPaySettings"] = "`reqdata.click_to_pay_setting`",
                                            ["currency"] = "`reqdata.currency`",
                                            ["label"] = "`reqdata.label`",
                                            ["language"] = "`reqdata.language`",
                                            ["timeout"] = "`reqdata.timeout`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payment-iframe",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "ifr_d193148ac2624de7b43a191682a8822f",
                                                ["kind"] = "param",
                                                ["name"] = "iframe_id",
                                                ["orig"] = "iframe_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["iframeId"] = "iframe_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payment-iframe",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "iframe_id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "iframe_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                        "{iframe_id}",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "ifr_d193148ac2624de7b43a191682a8822f",
                                                ["kind"] = "param",
                                                ["name"] = "iframe_id",
                                                ["orig"] = "iframe_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["iframeId"] = "iframe_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payment-iframe",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "iframe_id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "iframe_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["achSettings"] = "`reqdata.ach_setting`",
                                            ["allowedParentDomains"] = "`reqdata.allowed_parent_domain`",
                                            ["allowedPaymentMethods"] = "`reqdata.allowed_payment_method`",
                                            ["cardSettings"] = "`reqdata.card_setting`",
                                            ["clickToPaySettings"] = "`reqdata.click_to_pay_setting`",
                                            ["currency"] = "`reqdata.currency`",
                                            ["label"] = "`reqdata.label`",
                                            ["language"] = "`reqdata.language`",
                                            ["timeout"] = "`reqdata.timeout`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                        "{iframe_id}",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                            new List<object?>
                            {
                                "account",
                                "payment_iframe",
                            },
                        },
                    },
                },
                ["init"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "customer",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "description",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "items",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "level2",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "level3",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "shippingAddress",
                            ["req"] = true,
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "trace",
                            ["type"] = "`$OBJECT`",
                        },
                    },
                    ["name"] = "init",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payments/init",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payments",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "init",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payments",
                                        "init",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                        },
                    },
                },
                ["list_api_key_scopes_entry"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "category",
                            ["short"] = "Scoped category",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "description",
                            ["short"] = "A short description for the scope",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["short"] = "Indicates if the scope is enabled.",
                            ["type"] = "`$BOOLEAN`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "level",
                            ["short"] = "The scopes level.",
                            ["type"] = "`$INTEGER`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "scope",
                            ["short"] = "| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account…",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["name"] = "list_api_key_scopes_entry",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>(),
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/api-key-scopes",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api-key-scopes",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "api-key-scopes",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>(),
                    },
                },
                ["payment_iframe"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "payment_iframe",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "ifr_d193148ac2624de7b43a191682a8822f",
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "iframe_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["iframeId"] = "id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payment-iframe",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                        "{id}",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                        },
                    },
                },
                ["three_d_secure_auth"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "browser",
                            ["req"] = true,
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "card",
                            ["req"] = true,
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "customer",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "form",
                            ["type"] = "`$ANY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "purchase",
                            ["req"] = true,
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "responseCode",
                            ["short"] = "Response code",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "responseMessage",
                            ["short"] = "Response Message",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "shipping",
                            ["req"] = true,
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "threeDSecureChallengeIndicator",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "trace",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "transactionID",
                            ["short"] = "3D Secure Id",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["name"] = "three_d_secure_auth",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "tds_23d0e53de3c64e94887116da65abc8ce",
                                                ["kind"] = "param",
                                                ["name"] = "3_d_id",
                                                ["orig"] = "resource_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["resourceId"] = "3_d_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "3DS",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "3_d_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "browser-authenticate",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "3_d_id",
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["browser"] = "`reqdata.browser`",
                                            ["card"] = "`reqdata.card`",
                                            ["customer"] = "`reqdata.customer`",
                                            ["purchase"] = "`reqdata.purchase`",
                                            ["shipping"] = "`reqdata.shipping`",
                                            ["threeDSecureChallengeIndicator"] = "`reqdata.three_d_secure_challenge_indicator`",
                                            ["trace"] = "`reqdata.trace`",
                                        },
                                        ["res"] = "`body.challenge`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "3DS",
                                        "{3_d_id}",
                                        "browser-authenticate",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                                "3_d",
                            },
                        },
                    },
                },
                ["three_d_secure_browser_init"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "acsResultUrl",
                            ["short"] = "acs result checker url",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "acsUrl",
                            ["short"] = "acs url",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "number",
                            ["name"] = "cvv",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiry",
                            ["req"] = true,
                            ["short"] = "The expiration date of the card",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "number",
                            ["name"] = "pan",
                            ["req"] = true,
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "paymentDetailsReference",
                            ["short"] = "This is a reference to your payment details, separate to your Bluefin Payment token reference",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "serverTransactionID",
                            ["short"] = "server transaction id",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["short"] = "3DS Internal status",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "threeDSecureData",
                            ["short"] = "Acs method base 64 encoded url and token",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "threeDSecureId",
                            ["short"] = "3DSecure transaction id",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["name"] = "three_d_secure_browser_init",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/3DS/init-card-details",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "3DS",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "init-card-details",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["cvv"] = "`reqdata.cvv`",
                                            ["expiry"] = "`reqdata.expiry`",
                                            ["pan"] = "`reqdata.pan`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "3DS",
                                        "init-card-details",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                        },
                    },
                },
                ["three_d_secure_status"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "error",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "info",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "serverTransactionID",
                            ["short"] = "server transaction id",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["short"] = "3DS Internal status",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "threeDSecure",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "threeDSecureId",
                            ["short"] = "3DSecure transaction id",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["name"] = "three_d_secure_status",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "tds_23d0e53de3c64e94887116da65abc8ce",
                                                ["kind"] = "param",
                                                ["name"] = "3_d_id",
                                                ["orig"] = "resource_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/3DS/{resourceId}/status",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["resourceId"] = "3_d_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "3DS",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "3_d_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "status",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "3_d_id",
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "3DS",
                                        "{3_d_id}",
                                        "status",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                                "3_d",
                            },
                        },
                    },
                },
                ["transaction_detail"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "amounts",
                            ["req"] = true,
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "auth",
                            ["req"] = true,
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "card",
                            ["short"] = "Details about the card used for the transaction",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "customer",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "description",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["short"] = "Transaction id.",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "items",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "level2",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "level3",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "overrides",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "shippingAddress",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$OBJECT`",
                                },
                            },
                            ["req"] = true,
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["req"] = true,
                            ["short"] = "The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "date-time",
                            ["name"] = "timestamp",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "trace",
                            ["type"] = "`$OBJECT`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "transaction_detail",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 1861,
                                                ["kind"] = "param",
                                                ["name"] = "transaction_id",
                                                ["orig"] = "transaction_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payments/{transactionId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["transactionId"] = "transaction_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payments",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "transaction_id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "transaction_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payments",
                                        "{transaction_id}",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 1861,
                                                ["kind"] = "param",
                                                ["name"] = "transaction_id",
                                                ["orig"] = "transaction_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payments/{transactionId}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["transactionId"] = "transaction_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "payments",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "transaction_id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "transaction_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payments",
                                        "{transaction_id}",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                                "payment",
                            },
                        },
                    },
                },
                ["webhook"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "event",
                            ["req"] = true,
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "uuid",
                            ["name"] = "id",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["format"] = "url",
                            ["name"] = "url",
                            ["req"] = true,
                            ["short"] = "Where we should sent a notification about updates",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "webhook",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/webhooks",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "webhooks",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "120615523104",
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/webhooks",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "webhooks",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "wbh_d193148ac2624de7b43a191682a8822f",
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "webhook_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["webhookID"] = "id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "webhooks",
                                        "{id}",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "wbh_d193148ac2624de7b43a191682a8822f",
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "webhook_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["webhookID"] = "id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "webhooks",
                                        "{id}",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = 120615523104L,
                                                ["kind"] = "param",
                                                ["name"] = "account_id",
                                                ["orig"] = "account_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["example"] = "wbh_d193148ac2624de7b43a191682a8822f",
                                                ["kind"] = "param",
                                                ["name"] = "id",
                                                ["orig"] = "webhook_id",
                                                ["reqd"] = true,
                                                ["type"] = "`$STRING`",
                                            },
                                        },
                                    },
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["webhookID"] = "id",
                                        },
                                    },
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "api",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v4",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "accounts",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "account_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "webhooks",
                                        "{id}",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                "account",
                            },
                        },
                    },
                },
            },
        };
    }

    private static readonly Lazy<Dictionary<string, object?>> SharedConfigVal =
        new(MakeConfig);

    // The process-wide config, built once on first use.
    //
    // The returned dictionary is SHARED: treat it as read-only. Callers that
    // need to mutate should use MakeConfig, which always returns a fresh copy.
    public static Dictionary<string, object?> SharedConfig()
    {
        return SharedConfigVal.Value;
    }

    public static List<object?> FeaturePlugins(string name)
    {
        switch (name)
        {
            default:
                return new List<object?>();
        }
    }

    public static Feature.BaseFeature MakeFeature(string name)
    {
        switch (name)
        {
            case "audit":
                return new Feature.AuditFeature();
            case "clienttrack":
                return new Feature.ClienttrackFeature();
            case "debug":
                return new Feature.DebugFeature();
            case "idempotency":
                return new Feature.IdempotencyFeature();
            case "log":
                return new Feature.LogFeature();
            case "metrics":
                return new Feature.MetricsFeature();
            case "paging":
                return new Feature.PagingFeature();
            case "ratelimit":
                return new Feature.RatelimitFeature();
            case "retry":
                return new Feature.RetryFeature();
            case "telemetry":
                return new Feature.TelemetryFeature();
            case "test":
                return new Feature.TestFeature();
            case "timeout":
                return new Feature.TimeoutFeature();
            default:
                return new Feature.BaseFeature();
        }
    }
}
