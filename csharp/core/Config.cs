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
                    ["strict"] = true,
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
                    ["strict"] = true,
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
                        ["trace"] = false,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["now"] = "`$FUNCTION`",
                        ["onEntry"] = "`$FUNCTION`",
                    },
                    ["strict"] = true,
                    ["transport"] = "none",
                },
                ["hmac"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = true,
                    },
                    ["optspec"] = new Dictionary<string, object?>(),
                    ["strict"] = true,
                    ["transport"] = "sign",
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
                    ["strict"] = true,
                    ["transport"] = "none",
                },
                ["log"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["level"] = "`$STRING`",
                        ["logger"] = "`$ANY`",
                    },
                    ["strict"] = true,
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
                        ["sink"] = "`$FUNCTION`",
                    },
                    ["strict"] = true,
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
                        ["next"] = "auto",
                        ["pageParam"] = "page",
                        ["startPage"] = 1,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["limit"] = "`$NUMBER`",
                        ["ops"] = "`$LIST`",
                    },
                    ["strict"] = true,
                    ["transport"] = "none",
                },
                ["ratelimit"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["rate"] = 5,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["burst"] = "`$NUMBER`",
                        ["now"] = "`$FUNCTION`",
                        ["sleep"] = "`$FUNCTION`",
                    },
                    ["strict"] = true,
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
                    ["strict"] = true,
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
                    ["strict"] = true,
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
                        ["binary"] = "`$MAP`",
                        ["entity"] = "`$MAP`",
                        ["net"] = "`$MAP`",
                    },
                    ["strict"] = true,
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
                        ["now"] = "`$FUNCTION`",
                        ["setTimer"] = "`$FUNCTION`",
                    },
                    ["strict"] = true,
                    ["transport"] = "wrap",
                },
            },
            ["options"] = new Dictionary<string, object?>
            {
                ["base"] = "https://api.payconex.net/",
                ["auth"] = new Dictionary<string, object?>
                {
                    ["prefix"] = "Bearer",
                },
                ["headers"] = new Dictionary<string, object?>
                {
                    ["content-type"] = "application/json",
                },
                ["entity"] = new Dictionary<string, object?>
                {
                    ["account"] = new Dictionary<string, object?>(),
                    ["account_updater_schedule_with_result"] = new Dictionary<string, object?>(),
                    ["account_updater_subscription_with_result"] = new Dictionary<string, object?>(),
                    ["account_updater_update"] = new Dictionary<string, object?>(),
                    ["api_key"] = new Dictionary<string, object?>(),
                    ["api_key_scope"] = new Dictionary<string, object?>(),
                    ["apple_pay_merchant_detail"] = new Dictionary<string, object?>(),
                    ["apple_pay_session"] = new Dictionary<string, object?>(),
                    ["dynamic_descriptor"] = new Dictionary<string, object?>(),
                    ["iframe"] = new Dictionary<string, object?>(),
                    ["iframe_instance"] = new Dictionary<string, object?>(),
                    ["n3_d"] = new Dictionary<string, object?>(),
                    ["record"] = new Dictionary<string, object?>(),
                    ["subscription"] = new Dictionary<string, object?>(),
                    ["three_d_secure_browser_authenticate"] = new Dictionary<string, object?>(),
                    ["three_d_secure_browser_init"] = new Dictionary<string, object?>(),
                    ["transaction_detail"] = new Dictionary<string, object?>(),
                    ["transaction_meta"] = new Dictionary<string, object?>(),
                    ["webhook"] = new Dictionary<string, object?>(),
                },
            },
            ["entity"] = new Dictionary<string, object?>
            {
                ["account"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "account",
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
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
                                            ["var"] = "id",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{id}",
                                        "account-updater",
                                        "pan",
                                        "subscribe",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "id",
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
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "account_updater_pan_subscribe",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/account-updater/payconex/subscribe",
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
                                            ["var"] = "id",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{id}",
                                        "account-updater",
                                        "payconex",
                                        "subscribe",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "id",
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
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "account_updater_payconex_subscribe",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe",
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
                                            ["var"] = "id",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{id}",
                                        "account-updater",
                                        "shieldconex",
                                        "subscribe",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "id",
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
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "account_updater_shieldconex_subscribe",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                ["account_updater_schedule_with_result"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "When this record was created",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["title"] = "Enabled",
                            ["type"] = "`$BOOLEAN`",
                            ["req"] = true,
                            ["short"] = "Whether this record is enabled or not",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiry",
                            ["title"] = "Expiry",
                            ["type"] = "`$STRING`",
                            ["short"] = "The card expiration of the record",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The ID of this record",
                            ["readOnly"] = true,
                            ["format"] = "uuid",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "mostRecentUpdate",
                            ["title"] = "Most Recent Update",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "token",
                            ["title"] = "Token",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The token that can be used to fetch the real PAN to be updated",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "type",
                            ["title"] = "Type",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "updatedAt",
                            ["title"] = "Updated At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "When this record was updated",
                            ["format"] = "date-time",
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
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results",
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
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["scheduleId"] = "schedule_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.records`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "schedule_id",
                                                ["orig"] = "scheduleId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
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
                            ["name"] = "account_updater_pan_updates",
                            ["title"] = "Account Updater Pan Updates",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "Details about the subscription to create",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When this schedule was created",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["title"] = "Enabled",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Whether this schedule is enabled or not",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "The ID of the schedule",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "periodDate",
                            ["title"] = "Period Date",
                            ["type"] = "`$STRING`",
                            ["short"] = "The date that should be used to calculate when a schedule should run",
                            ["format"] = "date",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "periodId",
                            ["title"] = "Period Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "How often a specified action should happen.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "records",
                            ["title"] = "Records",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "responseFormat",
                            ["title"] = "Response Format",
                            ["type"] = "`$STRING`",
                            ["short"] = "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "templateRef",
                            ["title"] = "Template Ref",
                            ["type"] = "`$STRING`",
                            ["short"] = "The ShieldConex template reference",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "updatedAt",
                            ["title"] = "Updated At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When this record was last updated",
                            ["format"] = "date-time",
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan",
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
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "subscription_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata.account_updater_pan_updates`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "subscription_id",
                                                ["orig"] = "subscriptionId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "account_updater_pan_updates",
                                            "subscription_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex",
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
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "subscription_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata.account_updater_token_updates`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "subscription_id",
                                                ["orig"] = "subscriptionId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "payconex",
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "account_updater_token_updates",
                                            "subscription_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex",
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
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "subscription_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata.account_updater_shieldconex_updates`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "subscription_id",
                                                ["orig"] = "subscriptionId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "shieldconex",
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "account_updater_shieldconex_updates",
                                            "subscription_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
                                "$.main.kit.entity.subscription",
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
                            ["title"] = "Account Updater Schedule Record Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "The Account Updater Schedule record associated with this update",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "format",
                            ["title"] = "Format",
                            ["type"] = "`$STRING`",
                            ["short"] = "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "The ID of this specific update",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "newExpiry",
                            ["title"] = "New Expiry",
                            ["type"] = "`$STRING`",
                            ["short"] = "The new expiry that was fetched from the Account Updater",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "newToken",
                            ["title"] = "New Token",
                            ["type"] = "`$STRING`",
                            ["short"] = "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "oldExpiry",
                            ["title"] = "Old Expiry",
                            ["type"] = "`$STRING`",
                            ["short"] = "The old expiry from before the update happened",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "oldToken",
                            ["title"] = "Old Token",
                            ["type"] = "`$STRING`",
                            ["short"] = "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "recurringSchedules",
                            ["title"] = "Recurring Schedules",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "The list of PayConex recurring schedules associated with this update",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["title"] = "Status",
                            ["type"] = "`$STRING`",
                            ["short"] = "The status that was returned for a specific update request from the AccountUpdater Service.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "updateId",
                            ["title"] = "Update Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "The ID linking updates together",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "updatedAt",
                            ["title"] = "Updated At",
                            ["type"] = "`$STRING`",
                            ["short"] = "The time that the record was updated at",
                            ["format"] = "date-time",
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
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/updates/{updateId}",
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
                                            ["var"] = "update_id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "updates",
                                        "{update_id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["updateId"] = "update_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "update_id",
                                                ["orig"] = "updateId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "update_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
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
                            ["title"] = "Accounts",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["title"] = "Enabled",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Indicates if the key is enabled.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresAt",
                            ["title"] = "Expires At",
                            ["type"] = "`$STRING`",
                            ["short"] = "Timestamp at which point this API Key will expire.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresIn",
                            ["title"] = "Expires In",
                            ["type"] = "`$STRING`",
                            ["short"] = "How long this key should live for.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "The ID of this APIKey",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "label",
                            ["title"] = "Label",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "A word or short phrase that describes an API Key.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "methods",
                            ["title"] = "Methods",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "scopes",
                            ["title"] = "Scopes",
                            ["type"] = "`$ARRAY`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "secret",
                            ["title"] = "Secret",
                            ["type"] = "`$STRING`",
                            ["short"] = "Secret Key.",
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/api-keys",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "api-keys",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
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
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/api-keys",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "api-keys",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 180000027666L,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "limit",
                                                ["orig"] = "limit",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                                ["example"] = 25,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "page",
                                                ["orig"] = "page",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                                ["example"] = 5,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "query",
                                                ["orig"] = "query",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["example"] = "words to search",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "api-keys",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["resourceId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 180000027666L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "resourceId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "api_d193148ac2624de7b43a191682a8822f",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "api-keys",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["resourceId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 180000027666L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "resourceId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "api_d193148ac2624de7b43a191682a8822f",
                                            },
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
                                    ["credential"] = "unspecified",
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
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "api-keys",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["resourceId"] = "id",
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
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 180000027666L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "resourceId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "api_d193148ac2624de7b43a191682a8822f",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
                            },
                        },
                    },
                },
                ["api_key_scope"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "category",
                            ["title"] = "Category",
                            ["type"] = "`$STRING`",
                            ["short"] = "Scoped category",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "description",
                            ["title"] = "Description",
                            ["type"] = "`$STRING`",
                            ["short"] = "A short description for the scope",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["title"] = "Enabled",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Indicates if the scope is enabled.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "level",
                            ["title"] = "Level",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "The scopes level.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "scope",
                            ["title"] = "Scope",
                            ["type"] = "`$STRING`",
                            ["short"] = "| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an…",
                        },
                    },
                    ["name"] = "api_key_scope",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "api-key-scopes",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>(),
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                ["apple_pay_merchant_detail"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "domains",
                            ["title"] = "Domains",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["short"] = "The list of domains registered with ApplePay",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "merchantUrl",
                            ["title"] = "Merchant Url",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "The Merchant URL",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "partnerMerchantName",
                            ["title"] = "Partner Merchant Name",
                            ["type"] = "`$STRING`",
                            ["short"] = "The display name of the merchant",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "payconexAccountId",
                            ["title"] = "Payconex Account Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The Account ID of the account that made the request",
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/applePay/enrollment",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "applePay",
                                        "enrollment",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/applePay/enrollment",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "applePay",
                                        "enrollment",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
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
                            ["title"] = "Display Name",
                            ["type"] = "`$STRING`",
                            ["short"] = "The name that will be printed on the button",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "display_name",
                            ["title"] = "Display Name",
                            ["type"] = "`$STRING`",
                            ["short"] = "The name to be displayed on the payment sheet",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "domainName",
                            ["title"] = "Domain Name",
                            ["type"] = "`$STRING`",
                            ["short"] = "The domain that requested the payment session",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "epochTimestamp",
                            ["title"] = "Epoch Timestamp",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "The timestamp for when the session was requested",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresAt",
                            ["title"] = "Expires At",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "When the session expires",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "merchantIdentifier",
                            ["title"] = "Merchant Identifier",
                            ["type"] = "`$STRING`",
                            ["short"] = "The Base64 representation of the merhchant identifier",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "merchantSessionIdentifier",
                            ["title"] = "Merchant Session Identifier",
                            ["type"] = "`$STRING`",
                            ["short"] = "The identifier for the current session",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "nonce",
                            ["title"] = "Nonce",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "A unique nonce",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "operationalAnalyticsIdentifier",
                            ["title"] = "Operational Analytics Identifier",
                            ["type"] = "`$STRING`",
                            ["short"] = "Identifier for Apple Analytics",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "referrer",
                            ["title"] = "Referrer",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The domain that the button will be loaded on",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "retries",
                            ["title"] = "Retries",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "The number of retries",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "signature",
                            ["title"] = "Signature",
                            ["type"] = "`$STRING`",
                            ["short"] = "The signature returned by Apple",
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/applePay/session",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "applePay",
                                        "session",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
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
                            ["title"] = "City",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "City for the dynamic descriptor",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "descriptor",
                            ["title"] = "Descriptor",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "Descriptor content",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "The Alphanumeric ID of the dynamic descriptor",
                            ["readOnly"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "Name of the dynamic descriptor",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "state",
                            ["title"] = "State",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/dynamic_descriptors",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "dynamic_descriptors",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 180000027666L,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/dynamic_descriptors",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "dynamic_descriptors",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 180000027666L,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "limit",
                                                ["orig"] = "limit",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                                ["example"] = 25,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "page",
                                                ["orig"] = "page",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                                ["example"] = 5,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "query",
                                                ["orig"] = "query",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["example"] = "words to search",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "dynamic_descriptors",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 180000027666L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "ddesc_1669911404412ae74cd5eef8f463495d6b",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "dynamic_descriptors",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 180000027666L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "ddesc_1669911404412ae74cd5eef8f463495d6b",
                                            },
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
                                    ["credential"] = "unspecified",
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
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "dynamic_descriptors",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 180000027666L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "ddesc_1669911404412ae74cd5eef8f463495d6b",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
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
                            ["title"] = "Ach Settings",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "allowedParentDomains",
                            ["title"] = "Allowed Parent Domains",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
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
                            ["short"] = "Only load the iframe if the parent page's domain matches one of the values.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "allowedPaymentMethods",
                            ["title"] = "Allowed Payment Methods",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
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
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cardSettings",
                            ["title"] = "Card Settings",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "clickToPaySettings",
                            ["title"] = "Click To Pay Settings",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "Settings for Click to Pay",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "currency",
                            ["title"] = "Currency",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["format"] = "uuid",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "label",
                            ["title"] = "Label",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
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
                            ["short"] = "A word or short phrase that describes the iframe instance.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "language",
                            ["title"] = "Language",
                            ["type"] = "`$STRING`",
                            ["short"] = "The language to render the payment form in",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "timeout",
                            ["title"] = "Timeout",
                            ["type"] = "`$NUMBER`",
                            ["short"] = "timeout in seconds",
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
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
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                        "{iframe_id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["iframeId"] = "iframe_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "iframe_id",
                                                ["orig"] = "iframeId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "ifr_d193148ac2624de7b43a191682a8822f",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                        "{iframe_id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["iframeId"] = "iframe_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "iframe_id",
                                                ["orig"] = "iframeId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "ifr_d193148ac2624de7b43a191682a8822f",
                                            },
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
                                    ["credential"] = "unspecified",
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
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payment-iframe",
                                        "{iframe_id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["iframeId"] = "iframe_id",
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
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "iframe_id",
                                                ["orig"] = "iframeId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "ifr_d193148ac2624de7b43a191682a8822f",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
                            },
                            new List<object?>
                            {
                                "$.main.kit.entity.account",
                            },
                        },
                    },
                },
                ["iframe_instance"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "amount",
                            ["title"] = "Amount",
                            ["type"] = "`$STRING`",
                            ["short"] = "The amount that the payment iFrame is for",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "currency",
                            ["title"] = "Currency",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "customer",
                            ["title"] = "Customer",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "initializeTransaction",
                            ["title"] = "Initialize Transaction",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Make a tranaction init in the background",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "label",
                            ["title"] = "Label",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "A word or short phrase that describes the iframe instance.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "language",
                            ["title"] = "Language",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "reference",
                            ["title"] = "Reference",
                            ["type"] = "`$STRING`",
                            ["short"] = "Merchant reference.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "timeout",
                            ["title"] = "Timeout",
                            ["type"] = "`$NUMBER`",
                            ["short"] = "timeout in seconds",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "tokens",
                            ["title"] = "Tokens",
                            ["type"] = "`$ARRAY`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "iframe_instance",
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init",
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
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["iframeId"] = "payment_iframe_id",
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
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "payment_iframe_id",
                                                ["orig"] = "iframeId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}",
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
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["iframeId"] = "payment_iframe_id",
                                            ["iframeInstanceId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "iframeInstanceId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "payment_iframe_id",
                                                ["orig"] = "iframeId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
                            },
                        },
                    },
                },
                ["n3_d"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>(),
                    ["name"] = "n3_d",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/3DS/{resourceId}/status",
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
                                            ["var"] = "resource_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "status",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "3DS",
                                        "{resource_id}",
                                        "status",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["resourceId"] = "resource_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "resource_id",
                                                ["orig"] = "resourceId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "tds_23d0e53de3c64e94887116da65abc8ce",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "status",
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "resource_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
                            },
                        },
                    },
                },
                ["record"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "record",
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
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}",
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
                                            ["var"] = "id",
                                        },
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
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["recordId"] = "id",
                                            ["subscriptionId"] = "subscription_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "recordId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "subscription_id",
                                                ["orig"] = "subscriptionId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "id",
                                            "subscription_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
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
                                "$.main.kit.entity.account",
                                "$.main.kit.entity.subscription",
                            },
                        },
                    },
                },
                ["subscription"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When this schedule was created",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["title"] = "Enabled",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Whether this schedule is enabled or not",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "The ID of the schedule",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "periodDate",
                            ["title"] = "Period Date",
                            ["type"] = "`$STRING`",
                            ["short"] = "The date that should be used to calculate when a schedule should run",
                            ["format"] = "date",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "periodId",
                            ["title"] = "Period Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "How often a specified action should happen.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "records",
                            ["title"] = "Records",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "responseFormat",
                            ["title"] = "Response Format",
                            ["type"] = "`$STRING`",
                            ["short"] = "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "templateRef",
                            ["title"] = "Template Ref",
                            ["type"] = "`$STRING`",
                            ["short"] = "The ShieldConex template reference",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "updatedAt",
                            ["title"] = "Updated At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When this record was last updated",
                            ["format"] = "date-time",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "subscription",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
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
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "subscriptions",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "subscriptionId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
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
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "subscriptions",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "subscriptionId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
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
                                    ["credential"] = "unspecified",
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
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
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
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "account-updater",
                                        "subscriptions",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["account"] = "account_id",
                                            ["subscriptionId"] = "id",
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
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "account",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "subscriptionId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "css_42ffe2fd59e74d719970f1c966430323",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
                            },
                        },
                    },
                },
                ["three_d_secure_browser_authenticate"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "browser",
                            ["title"] = "Browser",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "card",
                            ["title"] = "Card",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "challenge",
                            ["title"] = "Challenge",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "customer",
                            ["title"] = "Customer",
                            ["type"] = new List<object?>
                            {
                                "`$ONE`",
                                new List<object?>
                                {
                                    "`$OBJECT`",
                                    "`$NULL`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "purchase",
                            ["title"] = "Purchase",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "serverTransactionID",
                            ["title"] = "Server Transaction Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "server transaction id",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "shipping",
                            ["title"] = "Shipping",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["title"] = "Status",
                            ["type"] = "`$STRING`",
                            ["short"] = "3DS Internal status",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "threeDSecureChallengeIndicator",
                            ["title"] = "Three D Secure Challenge Indicator",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "threeDSecureId",
                            ["title"] = "Three D Secure Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "3DSecure transaction id",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "trace",
                            ["title"] = "Trace",
                            ["type"] = "`$OBJECT`",
                        },
                    },
                    ["name"] = "three_d_secure_browser_authenticate",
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate",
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
                                            ["var"] = "resource_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "browser-authenticate",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "3DS",
                                        "{resource_id}",
                                        "browser-authenticate",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["resourceId"] = "resource_id",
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
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "resource_id",
                                                ["orig"] = "resourceId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "tds_23d0e53de3c64e94887116da65abc8ce",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                            "resource_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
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
                            ["title"] = "Acs Result Url",
                            ["type"] = new List<object?>
                            {
                                "`$ONE`",
                                new List<object?>
                                {
                                    "`$STRING`",
                                    "`$NULL`",
                                },
                            },
                            ["short"] = "acs result checker url",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "acsUrl",
                            ["title"] = "Acs Url",
                            ["type"] = new List<object?>
                            {
                                "`$ONE`",
                                new List<object?>
                                {
                                    "`$STRING`",
                                    "`$NULL`",
                                },
                            },
                            ["short"] = "acs url",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cvv",
                            ["title"] = "Cvv",
                            ["type"] = "`$STRING`",
                            ["format"] = "number",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiry",
                            ["title"] = "Expiry",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The expiration date of the card",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "pan",
                            ["title"] = "Pan",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "number",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "paymentDetailsReference",
                            ["title"] = "Payment Details Reference",
                            ["type"] = "`$STRING`",
                            ["short"] = "This is a reference to your payment details, separate to your Bluefin Payment token reference",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "serverTransactionID",
                            ["title"] = "Server Transaction Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "server transaction id",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["title"] = "Status",
                            ["type"] = "`$STRING`",
                            ["short"] = "3DS Internal status",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "threeDSecureData",
                            ["title"] = "Three D Secure Data",
                            ["type"] = "`$STRING`",
                            ["short"] = "Acs method base 64 encoded url and token",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "threeDSecureId",
                            ["title"] = "Three D Secure Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "3DSecure transaction id",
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/3DS/init-card-details",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "3DS",
                                        "init-card-details",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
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
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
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
                            ["title"] = "Amounts",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "auth",
                            ["title"] = "Auth",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "card",
                            ["title"] = "Card",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "Details about the card used for the transaction",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "customer",
                            ["title"] = "Customer",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "description",
                            ["title"] = "Description",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "Transaction id.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "items",
                            ["title"] = "Items",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "level2",
                            ["title"] = "Level2",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "level3",
                            ["title"] = "Level3",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "overrides",
                            ["title"] = "Overrides",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "shippingAddress",
                            ["title"] = "Shipping Address",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["title"] = "Status",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "timestamp",
                            ["title"] = "Timestamp",
                            ["type"] = "`$STRING`",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "trace",
                            ["title"] = "Trace",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payments/{transactionId}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payments",
                                        "{transaction_id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["transactionId"] = "transaction_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "transaction_id",
                                                ["orig"] = "transactionId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 1861,
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payments/{transactionId}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payments",
                                        "{transaction_id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["transactionId"] = "transaction_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "transaction_id",
                                                ["orig"] = "transactionId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 1861,
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
                            },
                        },
                    },
                },
                ["transaction_meta"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "customer",
                            ["title"] = "Customer",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "description",
                            ["title"] = "Description",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "items",
                            ["title"] = "Items",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "level2",
                            ["title"] = "Level2",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "level3",
                            ["title"] = "Level3",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "shippingAddress",
                            ["title"] = "Shipping Address",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "trace",
                            ["title"] = "Trace",
                            ["type"] = "`$OBJECT`",
                        },
                    },
                    ["name"] = "transaction_meta",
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/payments/init",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "payments",
                                        "init",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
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
                            ["title"] = "Event",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["format"] = "uuid",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "url",
                            ["title"] = "Url",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "Where we should sent a notification about updates",
                            ["format"] = "url",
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
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/api/v4/accounts/{accountId}/webhooks",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "webhooks",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/webhooks",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "webhooks",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "120615523104",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "account_id",
                                        },
                                    },
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "webhooks",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["webhookID"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "webhookID",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "wbh_d193148ac2624de7b43a191682a8822f",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "webhooks",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["webhookID"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "webhookID",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "wbh_d193148ac2624de7b43a191682a8822f",
                                            },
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
                                    ["credential"] = "unspecified",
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
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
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
                                    ["parts"] = new List<object?>
                                    {
                                        "api",
                                        "v4",
                                        "accounts",
                                        "{account_id}",
                                        "webhooks",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["accountId"] = "account_id",
                                            ["webhookID"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "account_id",
                                                ["orig"] = "accountId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = 120615523104L,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "webhookID",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                                ["example"] = "wbh_d193148ac2624de7b43a191682a8822f",
                                            },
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
                                    ["credential"] = "unspecified",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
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
                                "$.main.kit.entity.account",
                            },
                        },
                    },
                },
            },
            ["servers"] = new List<object?>
            {
                new Dictionary<string, object?>
                {
                    ["name"] = "prod",
                    ["url"] = "https://api.payconex.net/",
                    ["scheme"] = "hmac",
                },
                new Dictionary<string, object?>
                {
                    ["name"] = "cert",
                    ["url"] = "https://api-cert.payconex.net",
                    ["scheme"] = "basicAuth",
                },
            },
            ["credential"] = new List<object?>
            {
                "apikey",
                "secret",
            },
            ["needs"] = new List<object?>
            {
                "apikey",
                "secret",
            },
            ["schemes"] = new List<object?>
            {
                new Dictionary<string, object?>
                {
                    ["name"] = "hmac",
                    ["kind"] = "hmac",
                    ["credential"] = new List<object?>
                    {
                        "apikey",
                        "secret",
                    },
                    ["needs"] = new List<object?>
                    {
                        "apikey",
                        "secret",
                    },
                    ["hmac"] = new Dictionary<string, object?>
                    {
                        ["body"] = new Dictionary<string, object?>
                        {
                            ["digest"] = "sha256",
                            ["output"] = "hex",
                        },
                        ["decode"] = "utf8",
                        ["digest"] = "sha256",
                        ["header"] = "authorization",
                        ["nonce"] = new Dictionary<string, object?>
                        {
                            ["bytes"] = 32,
                            ["output"] = "hex",
                        },
                        ["output"] = "hex",
                        ["path"] = "path",
                        ["sign"] = new List<object?>
                        {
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
                            "",
                        },
                        ["time"] = "unix",
                        ["value"] = new List<object?>
                        {
                            "Hmac id=\"",
                            "id",
                            "\", nonce=\"",
                            "nonce",
                            "\", timestamp=\"",
                            "timestamp",
                            "\", response=\"",
                            "signature",
                            "\"",
                        },
                    },
                },
                new Dictionary<string, object?>
                {
                    ["name"] = "basicAuth",
                    ["kind"] = "basic",
                    ["credential"] = new List<object?>
                    {
                        "apikey",
                        "secret",
                    },
                    ["needs"] = new List<object?>
                    {
                        "apikey",
                        "secret",
                    },
                    ["auth"] = new Dictionary<string, object?>
                    {
                        ["prefix"] = "Basic",
                        ["basic"] = true,
                        ["in"] = "header",
                        ["name"] = "Authorization",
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
            case "hmac":
                return new Feature.HmacFeature();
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
