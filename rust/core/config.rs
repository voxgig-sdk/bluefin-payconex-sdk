// Generated API configuration (mirrors go core/config.go).

use std::cell::RefCell;
use std::rc::Rc;

use crate::core::types::FeatureRef;
use crate::utility::voxgigstruct::Value;

pub fn make_config() -> Value {
    Value::map_of([
        ("main".to_string(), Value::map_of([
            ("name".to_string(), Value::str("BluefinPayconex")),
            ("slug".to_string(), Value::str("bluefin-payconex")),
            ("version".to_string(), Value::str("0.1.1")),
            ("target".to_string(), Value::str("rust")),
        ])),
        ("feature".to_string(), Value::map_of([
            ("audit".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                    ("actor".to_string(), Value::str("anonymous")),
                    ("max".to_string(), Value::Num(1000f64)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("now".to_string(), Value::str("`$FUNCTION`")),
                    ("sink".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("clienttrack".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                    ("clientVersion".to_string(), Value::str("0.0.1")),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("clientName".to_string(), Value::str("`$STRING`")),
                    ("clientVersion".to_string(), Value::str("`$STRING`")),
                    ("headers".to_string(), Value::str("`$MAP`")),
                    ("idgen".to_string(), Value::str("`$FUNCTION`")),
                    ("sessionId".to_string(), Value::str("`$STRING`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("debug".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                    ("max".to_string(), Value::Num(100f64)),
                    ("redact".to_string(), Value::list(vec![
                        Value::str("authorization"),
                        Value::str("cookie"),
                        Value::str("set-cookie"),
                        Value::str("api-key"),
                        Value::str("apikey"),
                        Value::str("x-api-key"),
                        Value::str("idempotency-key"),
                    ])),
                    ("trace".to_string(), Value::Bool(false)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("now".to_string(), Value::str("`$FUNCTION`")),
                    ("onEntry".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("hmac".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(true)),
                ])),
                ("optspec".to_string(), Value::empty_map()),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("sign")),
            ])),
            ("idempotency".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                    ("header".to_string(), Value::str("Idempotency-Key")),
                    ("methods".to_string(), Value::list(vec![
                        Value::str("POST"),
                        Value::str("PUT"),
                        Value::str("PATCH"),
                        Value::str("DELETE"),
                    ])),
                    ("ops".to_string(), Value::list(vec![
                        Value::str("create"),
                        Value::str("update"),
                        Value::str("remove"),
                    ])),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("keygen".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("log".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("level".to_string(), Value::str("`$STRING`")),
                    ("logger".to_string(), Value::str("`$ANY`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("metrics".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("now".to_string(), Value::str("`$FUNCTION`")),
                    ("sink".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("paging".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                    ("afterVar".to_string(), Value::str("after")),
                    ("cursorParam".to_string(), Value::str("cursor")),
                    ("firstVar".to_string(), Value::str("first")),
                    ("limitParam".to_string(), Value::str("limit")),
                    ("next".to_string(), Value::str("auto")),
                    ("pageParam".to_string(), Value::str("page")),
                    ("startPage".to_string(), Value::Num(1f64)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("limit".to_string(), Value::str("`$NUMBER`")),
                    ("ops".to_string(), Value::str("`$LIST`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("ratelimit".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                    ("rate".to_string(), Value::Num(5f64)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("burst".to_string(), Value::str("`$NUMBER`")),
                    ("now".to_string(), Value::str("`$FUNCTION`")),
                    ("sleep".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("wrap")),
            ])),
            ("retry".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                    ("factor".to_string(), Value::Num(2f64)),
                    ("maxDelay".to_string(), Value::Num(2000f64)),
                    ("minDelay".to_string(), Value::Num(50f64)),
                    ("retries".to_string(), Value::Num(2f64)),
                    ("statuses".to_string(), Value::list(vec![
                        Value::Num(408f64),
                        Value::Num(425f64),
                        Value::Num(429f64),
                        Value::Num(500f64),
                        Value::Num(502f64),
                        Value::Num(503f64),
                        Value::Num(504f64),
                    ])),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("jitter".to_string(), Value::str("`$BOOLEAN`")),
                    ("sleep".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("wrap")),
            ])),
            ("telemetry".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("exporter".to_string(), Value::str("`$FUNCTION`")),
                    ("headers".to_string(), Value::str("`$MAP`")),
                    ("idgen".to_string(), Value::str("`$FUNCTION`")),
                    ("now".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("test".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("binary".to_string(), Value::str("`$MAP`")),
                    ("entity".to_string(), Value::str("`$MAP`")),
                    ("net".to_string(), Value::str("`$MAP`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("base")),
            ])),
            ("timeout".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                    ("ms".to_string(), Value::Num(30000f64)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("clearTimer".to_string(), Value::str("`$FUNCTION`")),
                    ("now".to_string(), Value::str("`$FUNCTION`")),
                    ("setTimer".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(true)),
                ("transport".to_string(), Value::str("wrap")),
            ])),
        ])),
        ("options".to_string(), Value::map_of([
            ("base".to_string(), Value::str("https://api.payconex.net/")),
            ("auth".to_string(), Value::map_of([
                ("prefix".to_string(), Value::str("Bearer")),
            ])),
            ("headers".to_string(), Value::map_of([
                ("content-type".to_string(), Value::str("application/json")),
            ])),
            ("entity".to_string(), Value::map_of([
                ("account".to_string(), Value::empty_map()),
                ("account_updater_schedule_with_result".to_string(), Value::empty_map()),
                ("account_updater_subscription_with_result".to_string(), Value::empty_map()),
                ("account_updater_update".to_string(), Value::empty_map()),
                ("api_key".to_string(), Value::empty_map()),
                ("api_key_scope".to_string(), Value::empty_map()),
                ("apple_pay_merchant_detail".to_string(), Value::empty_map()),
                ("apple_pay_session".to_string(), Value::empty_map()),
                ("dynamic_descriptor".to_string(), Value::empty_map()),
                ("iframe".to_string(), Value::empty_map()),
                ("iframe_instance".to_string(), Value::empty_map()),
                ("n3_d".to_string(), Value::empty_map()),
                ("record".to_string(), Value::empty_map()),
                ("subscription".to_string(), Value::empty_map()),
                ("three_d_secure_browser_authenticate".to_string(), Value::empty_map()),
                ("three_d_secure_browser_init".to_string(), Value::empty_map()),
                ("transaction_detail".to_string(), Value::empty_map()),
                ("transaction_meta".to_string(), Value::empty_map()),
                ("webhook".to_string(), Value::empty_map()),
            ])),
        ])),
        ("entity".to_string(), Value::map_of([
            ("account".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("account")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/account-updater/pan/subscribe")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("pan")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscribe")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{id}"),
                                    Value::str("account-updater"),
                                    Value::str("pan"),
                                    Value::str("subscribe"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::map_of([
                                        ("cards".to_string(), Value::str("`reqdata.card`")),
                                        ("enabled".to_string(), Value::str("`reqdata.enabled`")),
                                        ("periodDate".to_string(), Value::str("`reqdata.period_date`")),
                                        ("periodId".to_string(), Value::str("`reqdata.period_id`")),
                                        ("responseFormat".to_string(), Value::str("`reqdata.response_format`")),
                                    ])),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("$action".to_string(), Value::str("account_updater_pan_subscribe")),
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/account-updater/payconex/subscribe")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payconex")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscribe")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{id}"),
                                    Value::str("account-updater"),
                                    Value::str("payconex"),
                                    Value::str("subscribe"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::map_of([
                                        ("enabled".to_string(), Value::str("`reqdata.enabled`")),
                                        ("periodDate".to_string(), Value::str("`reqdata.period_date`")),
                                        ("periodId".to_string(), Value::str("`reqdata.period_id`")),
                                        ("responseFormat".to_string(), Value::str("`reqdata.response_format`")),
                                        ("tokens".to_string(), Value::str("`reqdata.token`")),
                                    ])),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("$action".to_string(), Value::str("account_updater_payconex_subscribe")),
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("shieldconex")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscribe")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{id}"),
                                    Value::str("account-updater"),
                                    Value::str("shieldconex"),
                                    Value::str("subscribe"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::map_of([
                                        ("enabled".to_string(), Value::str("`reqdata.enabled`")),
                                        ("periodDate".to_string(), Value::str("`reqdata.period_date`")),
                                        ("periodId".to_string(), Value::str("`reqdata.period_id`")),
                                        ("responseFormat".to_string(), Value::str("`reqdata.response_format`")),
                                        ("tokens".to_string(), Value::str("`reqdata.token`")),
                                    ])),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("$action".to_string(), Value::str("account_updater_shieldconex_subscribe")),
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::empty_list()),
                ])),
            ])),
            ("account_updater_schedule_with_result".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("createdAt")),
                        ("title".to_string(), Value::str("Created At")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("When this record was created")),
                        ("format".to_string(), Value::str("date-time")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("title".to_string(), Value::str("Enabled")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("Whether this record is enabled or not")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiry")),
                        ("title".to_string(), Value::str("Expiry")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The card expiration of the record")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The ID of this record")),
                        ("readOnly".to_string(), Value::Bool(true)),
                        ("format".to_string(), Value::str("uuid")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("mostRecentUpdate")),
                        ("title".to_string(), Value::str("Most Recent Update")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("token")),
                        ("title".to_string(), Value::str("Token")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The token that can be used to fetch the real PAN to be updated")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("type")),
                        ("title".to_string(), Value::str("Type")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The formats that an Account Updater schedule can be created with, and that the values can be returned in.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("updatedAt")),
                        ("title".to_string(), Value::str("Updated At")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("When this record was updated")),
                        ("format".to_string(), Value::str("date-time")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("account_updater_schedule_with_result")),
                ("op".to_string(), Value::map_of([
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("schedules")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("schedule_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("results")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("schedules"),
                                    Value::str("{schedule_id}"),
                                    Value::str("results"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("scheduleId".to_string(), Value::str("schedule_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body.records`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("schedule_id")),
                                            ("orig".to_string(), Value::str("scheduleId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("schedule_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("account_updater_subscription_with_result".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("account_updater_pan_updates")),
                        ("title".to_string(), Value::str("Account Updater Pan Updates")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                        ("short".to_string(), Value::str("Details about the subscription to create")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("createdAt")),
                        ("title".to_string(), Value::str("Created At")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("When this schedule was created")),
                        ("format".to_string(), Value::str("date-time")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("title".to_string(), Value::str("Enabled")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                        ("short".to_string(), Value::str("Whether this schedule is enabled or not")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The ID of the schedule")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodDate")),
                        ("title".to_string(), Value::str("Period Date")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The date that should be used to calculate when a schedule should run")),
                        ("format".to_string(), Value::str("date")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodId")),
                        ("title".to_string(), Value::str("Period Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("How often a specified action should happen.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("records")),
                        ("title".to_string(), Value::str("Records")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("responseFormat")),
                        ("title".to_string(), Value::str("Response Format")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The formats that an Account Updater schedule can be created with, and that the values can be returned in.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("templateRef")),
                        ("title".to_string(), Value::str("Template Ref")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The ShieldConex template reference")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("updatedAt")),
                        ("title".to_string(), Value::str("Updated At")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("When this record was last updated")),
                        ("format".to_string(), Value::str("date-time")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("account_updater_subscription_with_result")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscriptions")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("subscription_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("pan")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{subscription_id}"),
                                    Value::str("pan"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata.account_updater_pan_updates`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("subscription_id")),
                                            ("orig".to_string(), Value::str("subscriptionId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("account_updater_pan_updates"),
                                        Value::str("subscription_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscriptions")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("subscription_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payconex")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{subscription_id}"),
                                    Value::str("payconex"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata.account_updater_token_updates`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("subscription_id")),
                                            ("orig".to_string(), Value::str("subscriptionId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("$action".to_string(), Value::str("payconex")),
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("account_updater_token_updates"),
                                        Value::str("subscription_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscriptions")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("subscription_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("shieldconex")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{subscription_id}"),
                                    Value::str("shieldconex"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata.account_updater_shieldconex_updates`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("subscription_id")),
                                            ("orig".to_string(), Value::str("subscriptionId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("$action".to_string(), Value::str("shieldconex")),
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("account_updater_shieldconex_updates"),
                                        Value::str("subscription_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                            Value::str("$.main.kit.entity.subscription"),
                        ]),
                    ])),
                ])),
            ])),
            ("account_updater_update".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("accountUpdaterScheduleRecordId")),
                        ("title".to_string(), Value::str("Account Updater Schedule Record Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The Account Updater Schedule record associated with this update")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("format")),
                        ("title".to_string(), Value::str("Format")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The formats that an Account Updater schedule can be created with, and that the values can be returned in.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The ID of this specific update")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("newExpiry")),
                        ("title".to_string(), Value::str("New Expiry")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The new expiry that was fetched from the Account Updater")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("newToken")),
                        ("title".to_string(), Value::str("New Token")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("oldExpiry")),
                        ("title".to_string(), Value::str("Old Expiry")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The old expiry from before the update happened")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("oldToken")),
                        ("title".to_string(), Value::str("Old Token")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("recurringSchedules")),
                        ("title".to_string(), Value::str("Recurring Schedules")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                        ("short".to_string(), Value::str("The list of PayConex recurring schedules associated with this update")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("status")),
                        ("title".to_string(), Value::str("Status")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The status that was returned for a specific update request from the AccountUpdater Service.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("updateId")),
                        ("title".to_string(), Value::str("Update Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The ID linking updates together")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("updatedAt")),
                        ("title".to_string(), Value::str("Updated At")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The time that the record was updated at")),
                        ("format".to_string(), Value::str("date-time")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("account_updater_update")),
                ("op".to_string(), Value::map_of([
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/updates/{updateId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("updates")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("update_id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("updates"),
                                    Value::str("{update_id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("updateId".to_string(), Value::str("update_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("update_id")),
                                            ("orig".to_string(), Value::str("updateId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("update_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("api_key".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("accounts")),
                        ("title".to_string(), Value::str("Accounts")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("title".to_string(), Value::str("Enabled")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                        ("short".to_string(), Value::str("Indicates if the key is enabled.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiresAt")),
                        ("title".to_string(), Value::str("Expires At")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("Timestamp at which point this API Key will expire.")),
                        ("format".to_string(), Value::str("date-time")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiresIn")),
                        ("title".to_string(), Value::str("Expires In")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("How long this key should live for.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The ID of this APIKey")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("label")),
                        ("title".to_string(), Value::str("Label")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("op".to_string(), Value::map_of([
                            ("create".to_string(), Value::map_of([
                                ("req".to_string(), Value::Bool(true)),
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                        ])),
                        ("short".to_string(), Value::str("A word or short phrase that describes an API Key.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("methods")),
                        ("title".to_string(), Value::str("Methods")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("scopes")),
                        ("title".to_string(), Value::str("Scopes")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                        ("op".to_string(), Value::map_of([
                            ("create".to_string(), Value::map_of([
                                ("req".to_string(), Value::Bool(true)),
                                ("type".to_string(), Value::str("`$ARRAY`")),
                            ])),
                        ])),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("secret")),
                        ("title".to_string(), Value::str("Secret")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("Secret Key.")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("api_key")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/api-keys")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api-keys")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("api-keys"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::map_of([
                                        ("accounts".to_string(), Value::str("`reqdata.account`")),
                                        ("enabled".to_string(), Value::str("`reqdata.enabled`")),
                                        ("expiresAt".to_string(), Value::str("`reqdata.expires_at`")),
                                        ("expiresIn".to_string(), Value::str("`reqdata.expires_in`")),
                                        ("label".to_string(), Value::str("`reqdata.label`")),
                                        ("methods".to_string(), Value::str("`reqdata.method`")),
                                        ("scopes".to_string(), Value::str("`reqdata.scope`")),
                                    ])),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/api-keys")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api-keys")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("api-keys"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                        ]),
                                    ])),
                                    ("query".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("limit")),
                                            ("orig".to_string(), Value::str("limit")),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                            ("kind".to_string(), Value::str("query")),
                                            ("example".to_string(), Value::Num(25f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("page")),
                                            ("orig".to_string(), Value::str("page")),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                            ("kind".to_string(), Value::str("query")),
                                            ("example".to_string(), Value::Num(5f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("query")),
                                            ("orig".to_string(), Value::str("query")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("query")),
                                            ("example".to_string(), Value::str("words to search")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/api-keys/{resourceId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api-keys")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("api-keys"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("resourceId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("api_d193148ac2624de7b43a191682a8822f")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("remove".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("remove")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/api-keys/{resourceId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api-keys")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("api-keys"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("resourceId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("api_d193148ac2624de7b43a191682a8822f")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/api-keys/{resourceId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api-keys")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("api-keys"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::map_of([
                                        ("accounts".to_string(), Value::str("`reqdata.account`")),
                                        ("enabled".to_string(), Value::str("`reqdata.enabled`")),
                                        ("expiresAt".to_string(), Value::str("`reqdata.expires_at`")),
                                        ("expiresIn".to_string(), Value::str("`reqdata.expires_in`")),
                                        ("label".to_string(), Value::str("`reqdata.label`")),
                                        ("methods".to_string(), Value::str("`reqdata.method`")),
                                        ("scopes".to_string(), Value::str("`reqdata.scope`")),
                                    ])),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("resourceId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("api_d193148ac2624de7b43a191682a8822f")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("api_key_scope".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("category")),
                        ("title".to_string(), Value::str("Category")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("Scoped category")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("description")),
                        ("title".to_string(), Value::str("Description")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("A short description for the scope")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("title".to_string(), Value::str("Enabled")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                        ("short".to_string(), Value::str("Indicates if the scope is enabled.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("level")),
                        ("title".to_string(), Value::str("Level")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                        ("short".to_string(), Value::str("The scopes level.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("scope")),
                        ("title".to_string(), Value::str("Scope")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an…")),
                    ]),
                ])),
                ("name".to_string(), Value::str("api_key_scope")),
                ("op".to_string(), Value::map_of([
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/api-key-scopes")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api-key-scopes")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("api-key-scopes"),
                                ])),
                                ("rename".to_string(), Value::empty_map()),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::empty_map()),
                                ("select".to_string(), Value::empty_map()),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::empty_list()),
                ])),
            ])),
            ("apple_pay_merchant_detail".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("domains")),
                        ("title".to_string(), Value::str("Domains")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The list of domains registered with ApplePay")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("merchantUrl")),
                        ("title".to_string(), Value::str("Merchant Url")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("op".to_string(), Value::map_of([
                            ("create".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                        ])),
                        ("short".to_string(), Value::str("The Merchant URL")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("partnerMerchantName")),
                        ("title".to_string(), Value::str("Partner Merchant Name")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The display name of the merchant")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("payconexAccountId")),
                        ("title".to_string(), Value::str("Payconex Account Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The Account ID of the account that made the request")),
                    ]),
                ])),
                ("name".to_string(), Value::str("apple_pay_merchant_detail")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/applePay/enrollment")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("applePay")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("enrollment")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("applePay"),
                                    Value::str("enrollment"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/applePay/enrollment")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("applePay")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("enrollment")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("applePay"),
                                    Value::str("enrollment"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("apple_pay_session".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("displayName")),
                        ("title".to_string(), Value::str("Display Name")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The name that will be printed on the button")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("display_name")),
                        ("title".to_string(), Value::str("Display Name")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The name to be displayed on the payment sheet")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("domainName")),
                        ("title".to_string(), Value::str("Domain Name")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The domain that requested the payment session")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("epochTimestamp")),
                        ("title".to_string(), Value::str("Epoch Timestamp")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                        ("short".to_string(), Value::str("The timestamp for when the session was requested")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiresAt")),
                        ("title".to_string(), Value::str("Expires At")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                        ("short".to_string(), Value::str("When the session expires")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("merchantIdentifier")),
                        ("title".to_string(), Value::str("Merchant Identifier")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The Base64 representation of the merhchant identifier")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("merchantSessionIdentifier")),
                        ("title".to_string(), Value::str("Merchant Session Identifier")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The identifier for the current session")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("nonce")),
                        ("title".to_string(), Value::str("Nonce")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                        ("short".to_string(), Value::str("A unique nonce")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("operationalAnalyticsIdentifier")),
                        ("title".to_string(), Value::str("Operational Analytics Identifier")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("Identifier for Apple Analytics")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("referrer")),
                        ("title".to_string(), Value::str("Referrer")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The domain that the button will be loaded on")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("retries")),
                        ("title".to_string(), Value::str("Retries")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                        ("short".to_string(), Value::str("The number of retries")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("signature")),
                        ("title".to_string(), Value::str("Signature")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The signature returned by Apple")),
                    ]),
                ])),
                ("name".to_string(), Value::str("apple_pay_session")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/applePay/session")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("applePay")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("session")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("applePay"),
                                    Value::str("session"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("dynamic_descriptor".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("city")),
                        ("title".to_string(), Value::str("City")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("op".to_string(), Value::map_of([
                            ("create".to_string(), Value::map_of([
                                ("req".to_string(), Value::Bool(true)),
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                        ])),
                        ("short".to_string(), Value::str("City for the dynamic descriptor")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("descriptor")),
                        ("title".to_string(), Value::str("Descriptor")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("op".to_string(), Value::map_of([
                            ("create".to_string(), Value::map_of([
                                ("req".to_string(), Value::Bool(true)),
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                        ])),
                        ("short".to_string(), Value::str("Descriptor content")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The Alphanumeric ID of the dynamic descriptor")),
                        ("readOnly".to_string(), Value::Bool(true)),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("name")),
                        ("title".to_string(), Value::str("Name")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("op".to_string(), Value::map_of([
                            ("create".to_string(), Value::map_of([
                                ("req".to_string(), Value::Bool(true)),
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                        ])),
                        ("short".to_string(), Value::str("Name of the dynamic descriptor")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("state")),
                        ("title".to_string(), Value::str("State")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("op".to_string(), Value::map_of([
                            ("create".to_string(), Value::map_of([
                                ("req".to_string(), Value::Bool(true)),
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                        ])),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("dynamic_descriptor")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/dynamic_descriptors")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("dynamic_descriptors")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("dynamic_descriptors"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/dynamic_descriptors")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("dynamic_descriptors")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("dynamic_descriptors"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                        ]),
                                    ])),
                                    ("query".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("limit")),
                                            ("orig".to_string(), Value::str("limit")),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                            ("kind".to_string(), Value::str("query")),
                                            ("example".to_string(), Value::Num(25f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("page")),
                                            ("orig".to_string(), Value::str("page")),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                            ("kind".to_string(), Value::str("query")),
                                            ("example".to_string(), Value::Num(5f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("query")),
                                            ("orig".to_string(), Value::str("query")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("query")),
                                            ("example".to_string(), Value::str("words to search")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("dynamic_descriptors")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("dynamic_descriptors"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("id")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("ddesc_1669911404412ae74cd5eef8f463495d6b")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("remove".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("remove")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("dynamic_descriptors")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("dynamic_descriptors"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("id")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("ddesc_1669911404412ae74cd5eef8f463495d6b")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("dynamic_descriptors")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("dynamic_descriptors"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("id")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("ddesc_1669911404412ae74cd5eef8f463495d6b")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("iframe".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("achSettings")),
                        ("title".to_string(), Value::str("Ach Settings")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("allowedParentDomains")),
                        ("title".to_string(), Value::str("Allowed Parent Domains")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("op".to_string(), Value::map_of([
                            ("list".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$ARRAY`")),
                            ])),
                            ("update".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$ARRAY`")),
                            ])),
                        ])),
                        ("short".to_string(), Value::str("Only load the iframe if the parent page's domain matches one of the values.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("allowedPaymentMethods")),
                        ("title".to_string(), Value::str("Allowed Payment Methods")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("op".to_string(), Value::map_of([
                            ("list".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$ARRAY`")),
                            ])),
                            ("update".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$ARRAY`")),
                            ])),
                        ])),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("cardSettings")),
                        ("title".to_string(), Value::str("Card Settings")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("clickToPaySettings")),
                        ("title".to_string(), Value::str("Click To Pay Settings")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                        ("short".to_string(), Value::str("Settings for Click to Pay")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("currency")),
                        ("title".to_string(), Value::str("Currency")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("format".to_string(), Value::str("uuid")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("label")),
                        ("title".to_string(), Value::str("Label")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("op".to_string(), Value::map_of([
                            ("list".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                            ("update".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                        ])),
                        ("short".to_string(), Value::str("A word or short phrase that describes the iframe instance.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("language")),
                        ("title".to_string(), Value::str("Language")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The language to render the payment form in")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("timeout")),
                        ("title".to_string(), Value::str("Timeout")),
                        ("type".to_string(), Value::str("`$NUMBER`")),
                        ("short".to_string(), Value::str("timeout in seconds")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("iframe")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payment-iframe")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::map_of([
                                        ("achSettings".to_string(), Value::str("`reqdata.ach_setting`")),
                                        ("allowedParentDomains".to_string(), Value::str("`reqdata.allowed_parent_domain`")),
                                        ("allowedPaymentMethods".to_string(), Value::str("`reqdata.allowed_payment_method`")),
                                        ("cardSettings".to_string(), Value::str("`reqdata.card_setting`")),
                                        ("clickToPaySettings".to_string(), Value::str("`reqdata.click_to_pay_setting`")),
                                        ("currency".to_string(), Value::str("`reqdata.currency`")),
                                        ("label".to_string(), Value::str("`reqdata.label`")),
                                        ("language".to_string(), Value::str("`reqdata.language`")),
                                        ("timeout".to_string(), Value::str("`reqdata.timeout`")),
                                    ])),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payment-iframe")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payment-iframe")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("iframe_id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                    Value::str("{iframe_id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("iframeId".to_string(), Value::str("iframe_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("iframe_id")),
                                            ("orig".to_string(), Value::str("iframeId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("ifr_d193148ac2624de7b43a191682a8822f")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("iframe_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("remove".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("remove")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payment-iframe")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("iframe_id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                    Value::str("{iframe_id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("iframeId".to_string(), Value::str("iframe_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("iframe_id")),
                                            ("orig".to_string(), Value::str("iframeId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("ifr_d193148ac2624de7b43a191682a8822f")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("iframe_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payment-iframe")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("iframe_id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                    Value::str("{iframe_id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("iframeId".to_string(), Value::str("iframe_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::map_of([
                                        ("achSettings".to_string(), Value::str("`reqdata.ach_setting`")),
                                        ("allowedParentDomains".to_string(), Value::str("`reqdata.allowed_parent_domain`")),
                                        ("allowedPaymentMethods".to_string(), Value::str("`reqdata.allowed_payment_method`")),
                                        ("cardSettings".to_string(), Value::str("`reqdata.card_setting`")),
                                        ("clickToPaySettings".to_string(), Value::str("`reqdata.click_to_pay_setting`")),
                                        ("currency".to_string(), Value::str("`reqdata.currency`")),
                                        ("label".to_string(), Value::str("`reqdata.label`")),
                                        ("language".to_string(), Value::str("`reqdata.language`")),
                                        ("timeout".to_string(), Value::str("`reqdata.timeout`")),
                                    ])),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("iframe_id")),
                                            ("orig".to_string(), Value::str("iframeId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("ifr_d193148ac2624de7b43a191682a8822f")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("iframe_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("iframe_instance".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("amount")),
                        ("title".to_string(), Value::str("Amount")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The amount that the payment iFrame is for")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("currency")),
                        ("title".to_string(), Value::str("Currency")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("customer")),
                        ("title".to_string(), Value::str("Customer")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("initializeTransaction")),
                        ("title".to_string(), Value::str("Initialize Transaction")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                        ("short".to_string(), Value::str("Make a tranaction init in the background")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("label")),
                        ("title".to_string(), Value::str("Label")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("A word or short phrase that describes the iframe instance.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("language")),
                        ("title".to_string(), Value::str("Language")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("reference")),
                        ("title".to_string(), Value::str("Reference")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("Merchant reference.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("timeout")),
                        ("title".to_string(), Value::str("Timeout")),
                        ("type".to_string(), Value::str("`$NUMBER`")),
                        ("short".to_string(), Value::str("timeout in seconds")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("tokens")),
                        ("title".to_string(), Value::str("Tokens")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("iframe_instance")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payment-iframe")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("payment_iframe_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("instance")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("init")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                    Value::str("{payment_iframe_id}"),
                                    Value::str("instance"),
                                    Value::str("init"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("iframeId".to_string(), Value::str("payment_iframe_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::map_of([
                                        ("amount".to_string(), Value::str("`reqdata.amount`")),
                                        ("currency".to_string(), Value::str("`reqdata.currency`")),
                                        ("customer".to_string(), Value::str("`reqdata.customer`")),
                                        ("initializeTransaction".to_string(), Value::str("`reqdata.initialize_transaction`")),
                                        ("label".to_string(), Value::str("`reqdata.label`")),
                                        ("language".to_string(), Value::str("`reqdata.language`")),
                                        ("reference".to_string(), Value::str("`reqdata.reference`")),
                                        ("timeout".to_string(), Value::str("`reqdata.timeout`")),
                                        ("tokens".to_string(), Value::str("`reqdata.token`")),
                                    ])),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("payment_iframe_id")),
                                            ("orig".to_string(), Value::str("iframeId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("payment_iframe_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payment-iframe")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("payment_iframe_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("instance")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                    Value::str("{payment_iframe_id}"),
                                    Value::str("instance"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("iframeId".to_string(), Value::str("payment_iframe_id")),
                                        ("iframeInstanceId".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("iframeInstanceId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9")),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("payment_iframe_id")),
                                            ("orig".to_string(), Value::str("iframeId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                        Value::str("payment_iframe_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("n3_d".to_string(), Value::map_of([
                ("fields".to_string(), Value::empty_list()),
                ("name".to_string(), Value::str("n3_d")),
                ("op".to_string(), Value::map_of([
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/3DS/{resourceId}/status")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("3DS")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("resource_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("status")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("3DS"),
                                    Value::str("{resource_id}"),
                                    Value::str("status"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("resource_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("resource_id")),
                                            ("orig".to_string(), Value::str("resourceId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("tds_23d0e53de3c64e94887116da65abc8ce")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("$action".to_string(), Value::str("status")),
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("resource_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("record".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("record")),
                ("op".to_string(), Value::map_of([
                    ("remove".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("remove")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscriptions")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("subscription_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("records")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{subscription_id}"),
                                    Value::str("records"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("recordId".to_string(), Value::str("id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("recordId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("subscription_id")),
                                            ("orig".to_string(), Value::str("subscriptionId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                        Value::str("subscription_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                            Value::str("$.main.kit.entity.subscription"),
                        ]),
                    ])),
                ])),
            ])),
            ("subscription".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("createdAt")),
                        ("title".to_string(), Value::str("Created At")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("When this schedule was created")),
                        ("format".to_string(), Value::str("date-time")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("title".to_string(), Value::str("Enabled")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                        ("short".to_string(), Value::str("Whether this schedule is enabled or not")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The ID of the schedule")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodDate")),
                        ("title".to_string(), Value::str("Period Date")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The date that should be used to calculate when a schedule should run")),
                        ("format".to_string(), Value::str("date")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodId")),
                        ("title".to_string(), Value::str("Period Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("How often a specified action should happen.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("records")),
                        ("title".to_string(), Value::str("Records")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("responseFormat")),
                        ("title".to_string(), Value::str("Response Format")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The formats that an Account Updater schedule can be created with, and that the values can be returned in.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("templateRef")),
                        ("title".to_string(), Value::str("Template Ref")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("The ShieldConex template reference")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("updatedAt")),
                        ("title".to_string(), Value::str("Updated At")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("When this record was last updated")),
                        ("format".to_string(), Value::str("date-time")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("subscription")),
                ("op".to_string(), Value::map_of([
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscriptions")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("subscriptionId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("remove".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("remove")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscriptions")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("subscriptionId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("account-updater")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscriptions")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::map_of([
                                        ("enabled".to_string(), Value::str("`reqdata.enabled`")),
                                        ("periodDate".to_string(), Value::str("`reqdata.period_date`")),
                                        ("periodId".to_string(), Value::str("`reqdata.period_id`")),
                                        ("responseFormat".to_string(), Value::str("`reqdata.response_format`")),
                                    ])),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("subscriptionId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("three_d_secure_browser_authenticate".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("browser")),
                        ("title".to_string(), Value::str("Browser")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("card")),
                        ("title".to_string(), Value::str("Card")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("challenge")),
                        ("title".to_string(), Value::str("Challenge")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("customer")),
                        ("title".to_string(), Value::str("Customer")),
                        ("type".to_string(), Value::list(vec![
                            Value::str("`$ONE`"),
                            Value::list(vec![
                                Value::str("`$OBJECT`"),
                                Value::str("`$NULL`"),
                            ]),
                        ])),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("purchase")),
                        ("title".to_string(), Value::str("Purchase")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("serverTransactionID")),
                        ("title".to_string(), Value::str("Server Transaction Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("server transaction id")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("shipping")),
                        ("title".to_string(), Value::str("Shipping")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("status")),
                        ("title".to_string(), Value::str("Status")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("3DS Internal status")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecureChallengeIndicator")),
                        ("title".to_string(), Value::str("Three D Secure Challenge Indicator")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecureId")),
                        ("title".to_string(), Value::str("Three D Secure Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("3DSecure transaction id")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("trace")),
                        ("title".to_string(), Value::str("Trace")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                ])),
                ("name".to_string(), Value::str("three_d_secure_browser_authenticate")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("3DS")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("resource_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("browser-authenticate")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("3DS"),
                                    Value::str("{resource_id}"),
                                    Value::str("browser-authenticate"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("resource_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::map_of([
                                        ("browser".to_string(), Value::str("`reqdata.browser`")),
                                        ("card".to_string(), Value::str("`reqdata.card`")),
                                        ("customer".to_string(), Value::str("`reqdata.customer`")),
                                        ("purchase".to_string(), Value::str("`reqdata.purchase`")),
                                        ("shipping".to_string(), Value::str("`reqdata.shipping`")),
                                        ("threeDSecureChallengeIndicator".to_string(), Value::str("`reqdata.three_d_secure_challenge_indicator`")),
                                        ("trace".to_string(), Value::str("`reqdata.trace`")),
                                    ])),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("resource_id")),
                                            ("orig".to_string(), Value::str("resourceId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("tds_23d0e53de3c64e94887116da65abc8ce")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("resource_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("three_d_secure_browser_init".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("acsResultUrl")),
                        ("title".to_string(), Value::str("Acs Result Url")),
                        ("type".to_string(), Value::list(vec![
                            Value::str("`$ONE`"),
                            Value::list(vec![
                                Value::str("`$STRING`"),
                                Value::str("`$NULL`"),
                            ]),
                        ])),
                        ("short".to_string(), Value::str("acs result checker url")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("acsUrl")),
                        ("title".to_string(), Value::str("Acs Url")),
                        ("type".to_string(), Value::list(vec![
                            Value::str("`$ONE`"),
                            Value::list(vec![
                                Value::str("`$STRING`"),
                                Value::str("`$NULL`"),
                            ]),
                        ])),
                        ("short".to_string(), Value::str("acs url")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("cvv")),
                        ("title".to_string(), Value::str("Cvv")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("format".to_string(), Value::str("number")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiry")),
                        ("title".to_string(), Value::str("Expiry")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The expiration date of the card")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("pan")),
                        ("title".to_string(), Value::str("Pan")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("format".to_string(), Value::str("number")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("paymentDetailsReference")),
                        ("title".to_string(), Value::str("Payment Details Reference")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("This is a reference to your payment details, separate to your Bluefin Payment token reference")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("serverTransactionID")),
                        ("title".to_string(), Value::str("Server Transaction Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("server transaction id")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("status")),
                        ("title".to_string(), Value::str("Status")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("3DS Internal status")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecureData")),
                        ("title".to_string(), Value::str("Three D Secure Data")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("Acs method base 64 encoded url and token")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecureId")),
                        ("title".to_string(), Value::str("Three D Secure Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("3DSecure transaction id")),
                    ]),
                ])),
                ("name".to_string(), Value::str("three_d_secure_browser_init")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/3DS/init-card-details")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("3DS")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("init-card-details")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("3DS"),
                                    Value::str("init-card-details"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::map_of([
                                        ("cvv".to_string(), Value::str("`reqdata.cvv`")),
                                        ("expiry".to_string(), Value::str("`reqdata.expiry`")),
                                        ("pan".to_string(), Value::str("`reqdata.pan`")),
                                    ])),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("transaction_detail".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("amounts")),
                        ("title".to_string(), Value::str("Amounts")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("auth")),
                        ("title".to_string(), Value::str("Auth")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("card")),
                        ("title".to_string(), Value::str("Card")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                        ("short".to_string(), Value::str("Details about the card used for the transaction")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("customer")),
                        ("title".to_string(), Value::str("Customer")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("description")),
                        ("title".to_string(), Value::str("Description")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("short".to_string(), Value::str("Transaction id.")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("items")),
                        ("title".to_string(), Value::str("Items")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("level2")),
                        ("title".to_string(), Value::str("Level2")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("level3")),
                        ("title".to_string(), Value::str("Level3")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("overrides")),
                        ("title".to_string(), Value::str("Overrides")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("shippingAddress")),
                        ("title".to_string(), Value::str("Shipping Address")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("status")),
                        ("title".to_string(), Value::str("Status")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("timestamp")),
                        ("title".to_string(), Value::str("Timestamp")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("format".to_string(), Value::str("date-time")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("trace")),
                        ("title".to_string(), Value::str("Trace")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("transaction_detail")),
                ("op".to_string(), Value::map_of([
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payments/{transactionId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payments")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("transaction_id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payments"),
                                    Value::str("{transaction_id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("transactionId".to_string(), Value::str("transaction_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("transaction_id")),
                                            ("orig".to_string(), Value::str("transactionId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(1861f64)),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("transaction_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payments/{transactionId}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payments")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("transaction_id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payments"),
                                    Value::str("{transaction_id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("transactionId".to_string(), Value::str("transaction_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("transaction_id")),
                                            ("orig".to_string(), Value::str("transactionId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(1861f64)),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("transaction_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("transaction_meta".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("customer")),
                        ("title".to_string(), Value::str("Customer")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("description")),
                        ("title".to_string(), Value::str("Description")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("items")),
                        ("title".to_string(), Value::str("Items")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("level2")),
                        ("title".to_string(), Value::str("Level2")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("level3")),
                        ("title".to_string(), Value::str("Level3")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("shippingAddress")),
                        ("title".to_string(), Value::str("Shipping Address")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("trace")),
                        ("title".to_string(), Value::str("Trace")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                ])),
                ("name".to_string(), Value::str("transaction_meta")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payments/init")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("payments")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("init")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payments"),
                                    Value::str("init"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
            ("webhook".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("event")),
                        ("title".to_string(), Value::str("Event")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("title".to_string(), Value::str("Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("format".to_string(), Value::str("uuid")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("url")),
                        ("title".to_string(), Value::str("Url")),
                        ("type".to_string(), Value::str("`$STRING`")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("Where we should sent a notification about updates")),
                        ("format".to_string(), Value::str("url")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("webhook")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/webhooks")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("webhooks")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("webhooks"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/webhooks")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("webhooks")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("webhooks"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("120615523104")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/webhooks/{webhookID}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("webhooks")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("webhooks"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("webhookID".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("webhookID")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("wbh_d193148ac2624de7b43a191682a8822f")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("remove".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("remove")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/webhooks/{webhookID}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("webhooks")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("webhooks"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("webhookID".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("webhookID")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("wbh_d193148ac2624de7b43a191682a8822f")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/webhooks/{webhookID}")),
                                ("segments".to_string(), Value::list(vec![
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("api")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("v4")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("accounts")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("account_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("webhooks")),
                                    ]),
                                    Value::map_of([
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("webhooks"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("webhookID".to_string(), Value::str("id")),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("accountId")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                        ]),
                                        Value::map_of([
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("webhookID")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("example".to_string(), Value::str("wbh_d193148ac2624de7b43a191682a8822f")),
                                        ]),
                                    ])),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("credential".to_string(), Value::str("unspecified")),
                                ("response".to_string(), Value::map_of([
                                    ("kind".to_string(), Value::str("json")),
                                    ("media".to_string(), Value::str("application/json")),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("$.main.kit.entity.account"),
                        ]),
                    ])),
                ])),
            ])),
        ])),
        ("servers".to_string(), Value::list(vec![
            Value::map_of([
                ("name".to_string(), Value::str("prod")),
                ("url".to_string(), Value::str("https://api.payconex.net/")),
                ("scheme".to_string(), Value::str("hmac")),
            ]),
            Value::map_of([
                ("name".to_string(), Value::str("cert")),
                ("url".to_string(), Value::str("https://api-cert.payconex.net")),
                ("scheme".to_string(), Value::str("basicAuth")),
            ]),
        ])),
        ("credential".to_string(), Value::list(vec![
            Value::str("apikey"),
            Value::str("secret"),
        ])),
        ("needs".to_string(), Value::list(vec![
            Value::str("apikey"),
            Value::str("secret"),
        ])),
        ("schemes".to_string(), Value::list(vec![
            Value::map_of([
                ("name".to_string(), Value::str("hmac")),
                ("kind".to_string(), Value::str("hmac")),
                ("credential".to_string(), Value::list(vec![
                    Value::str("apikey"),
                    Value::str("secret"),
                ])),
                ("needs".to_string(), Value::list(vec![
                    Value::str("apikey"),
                    Value::str("secret"),
                ])),
                ("hmac".to_string(), Value::map_of([
                    ("body".to_string(), Value::map_of([
                        ("digest".to_string(), Value::str("sha256")),
                        ("output".to_string(), Value::str("hex")),
                    ])),
                    ("decode".to_string(), Value::str("utf8")),
                    ("digest".to_string(), Value::str("sha256")),
                    ("header".to_string(), Value::str("authorization")),
                    ("nonce".to_string(), Value::map_of([
                        ("bytes".to_string(), Value::Num(32f64)),
                        ("output".to_string(), Value::str("hex")),
                    ])),
                    ("output".to_string(), Value::str("hex")),
                    ("path".to_string(), Value::str("path")),
                    ("sign".to_string(), Value::list(vec![
                        Value::str(""),
                        Value::str("method"),
                        Value::str(" "),
                        Value::str("path"),
                        Value::str("\n"),
                        Value::str("nonce"),
                        Value::str("\n"),
                        Value::str("timestamp"),
                        Value::str("\n\n"),
                        Value::str("bodyhash"),
                        Value::str(""),
                    ])),
                    ("time".to_string(), Value::str("unix")),
                    ("value".to_string(), Value::list(vec![
                        Value::str("Hmac id=\""),
                        Value::str("id"),
                        Value::str("\", nonce=\""),
                        Value::str("nonce"),
                        Value::str("\", timestamp=\""),
                        Value::str("timestamp"),
                        Value::str("\", response=\""),
                        Value::str("signature"),
                        Value::str("\""),
                    ])),
                ])),
            ]),
            Value::map_of([
                ("name".to_string(), Value::str("basicAuth")),
                ("kind".to_string(), Value::str("basic")),
                ("credential".to_string(), Value::list(vec![
                    Value::str("apikey"),
                    Value::str("secret"),
                ])),
                ("needs".to_string(), Value::list(vec![
                    Value::str("apikey"),
                    Value::str("secret"),
                ])),
                ("auth".to_string(), Value::map_of([
                    ("prefix".to_string(), Value::str("Basic")),
                    ("basic".to_string(), Value::Bool(true)),
                    ("in".to_string(), Value::str("header")),
                    ("name".to_string(), Value::str("Authorization")),
                ])),
            ]),
        ])),
    ])
}

// SHARED CONFIG (sdkgen rung L2).
//
// The SDK reads the config on every request and never writes to it, so one
// instance is shared by every client rather than rebuilt per client. Above the
// size threshold make_config re-parses the whole embedded JSON, so this is the
// difference between parsing the model once and once per client.
//
// THREAD-LOCAL, not a global: Value is Rc/RefCell-backed and so is neither
// Send nor Sync. One config per thread is the widest scope that is sound here,
// and the clone is an Rc bump, not a deep copy.
thread_local! {
    static SHARED_CONFIG: Value = make_config();
}

/// The per-thread config, built once on first use.
///
/// The returned Value SHARES its nodes: treat it as read-only. Callers that
/// need to mutate should use make_config, which always returns a fresh copy.
pub fn shared_config() -> Value {
    SHARED_CONFIG.with(|c| c.clone())
}

pub fn make_feature(name: &str) -> FeatureRef {
    match name {
        "audit" => Rc::new(RefCell::new(crate::feature::audit::AuditFeature::new())),
        "clienttrack" => Rc::new(RefCell::new(crate::feature::clienttrack::ClienttrackFeature::new())),
        "debug" => Rc::new(RefCell::new(crate::feature::debug::DebugFeature::new())),
        "hmac" => Rc::new(RefCell::new(crate::feature::hmac::HmacFeature::new())),
        "idempotency" => Rc::new(RefCell::new(crate::feature::idempotency::IdempotencyFeature::new())),
        "log" => Rc::new(RefCell::new(crate::feature::log::LogFeature::new())),
        "metrics" => Rc::new(RefCell::new(crate::feature::metrics::MetricsFeature::new())),
        "paging" => Rc::new(RefCell::new(crate::feature::paging::PagingFeature::new())),
        "ratelimit" => Rc::new(RefCell::new(crate::feature::ratelimit::RatelimitFeature::new())),
        "retry" => Rc::new(RefCell::new(crate::feature::retry::RetryFeature::new())),
        "telemetry" => Rc::new(RefCell::new(crate::feature::telemetry::TelemetryFeature::new())),
        "test" => Rc::new(RefCell::new(crate::feature::test::TestFeature::new())),
        "timeout" => Rc::new(RefCell::new(crate::feature::timeout::TimeoutFeature::new())),
        _ => Rc::new(RefCell::new(crate::feature::base::BaseFeature::new())),
    }
}
