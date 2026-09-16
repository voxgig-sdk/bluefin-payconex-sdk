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
                ("strict".to_string(), Value::Bool(false)),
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
                ("strict".to_string(), Value::Bool(false)),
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
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("now".to_string(), Value::str("`$FUNCTION`")),
                    ("onEntry".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(false)),
                ("transport".to_string(), Value::str("none")),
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
                ("strict".to_string(), Value::Bool(false)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("log".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(true)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("level".to_string(), Value::str("`$STRING`")),
                    ("logger".to_string(), Value::str("`$ANY`")),
                ])),
                ("strict".to_string(), Value::Bool(false)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("metrics".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("now".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(false)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("paging".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                    ("afterVar".to_string(), Value::str("after")),
                    ("cursorParam".to_string(), Value::str("cursor")),
                    ("firstVar".to_string(), Value::str("first")),
                    ("limitParam".to_string(), Value::str("limit")),
                    ("pageParam".to_string(), Value::str("page")),
                    ("startPage".to_string(), Value::Num(1f64)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("limit".to_string(), Value::str("`$NUMBER`")),
                    ("ops".to_string(), Value::str("`$LIST`")),
                ])),
                ("strict".to_string(), Value::Bool(false)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("ratelimit".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                    ("burst".to_string(), Value::Num(5f64)),
                    ("rate".to_string(), Value::Num(5f64)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("now".to_string(), Value::str("`$FUNCTION`")),
                    ("sleep".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(false)),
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
                ("strict".to_string(), Value::Bool(false)),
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
                ("strict".to_string(), Value::Bool(false)),
                ("transport".to_string(), Value::str("none")),
            ])),
            ("test".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("entity".to_string(), Value::str("`$MAP`")),
                    ("net".to_string(), Value::str("`$MAP`")),
                ])),
                ("strict".to_string(), Value::Bool(false)),
                ("transport".to_string(), Value::str("base")),
            ])),
            ("timeout".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                    ("ms".to_string(), Value::Num(30000f64)),
                ])),
                ("optspec".to_string(), Value::map_of([
                    ("clearTimer".to_string(), Value::str("`$FUNCTION`")),
                    ("setTimer".to_string(), Value::str("`$FUNCTION`")),
                ])),
                ("strict".to_string(), Value::Bool(false)),
                ("transport".to_string(), Value::str("wrap")),
            ])),
        ])),
        ("options".to_string(), Value::map_of([
            ("base".to_string(), Value::str("https://api.payconex.net/")),
            ("auth".to_string(), Value::map_of([
                ("prefix".to_string(), Value::str("Basic")),
                ("basic".to_string(), Value::Bool(true)),
            ])),
            ("headers".to_string(), Value::map_of([
                ("content-type".to_string(), Value::str("application/json")),
            ])),
            ("entity".to_string(), Value::map_of([
                ("account_updater".to_string(), Value::empty_map()),
                ("account_updater_schedule".to_string(), Value::empty_map()),
                ("account_updater_schedule_with_result".to_string(), Value::empty_map()),
                ("account_updater_subscription_with_result".to_string(), Value::empty_map()),
                ("account_updater_update".to_string(), Value::empty_map()),
                ("api_key".to_string(), Value::empty_map()),
                ("apple_pay_merchant_detail".to_string(), Value::empty_map()),
                ("apple_pay_session".to_string(), Value::empty_map()),
                ("dynamic_descriptor".to_string(), Value::empty_map()),
                ("i_frame_create_instance".to_string(), Value::empty_map()),
                ("i_frame_instance".to_string(), Value::empty_map()),
                ("iframe".to_string(), Value::empty_map()),
                ("init".to_string(), Value::empty_map()),
                ("list_api_key_scopes_entry".to_string(), Value::empty_map()),
                ("payment_iframe".to_string(), Value::empty_map()),
                ("three_d_secure_auth".to_string(), Value::empty_map()),
                ("three_d_secure_browser_init".to_string(), Value::empty_map()),
                ("three_d_secure_status".to_string(), Value::empty_map()),
                ("transaction_detail".to_string(), Value::empty_map()),
                ("webhook".to_string(), Value::empty_map()),
            ])),
        ])),
        ("entity".to_string(), Value::map_of([
            ("account_updater".to_string(), Value::map_of([
                ("fields".to_string(), Value::empty_list()),
                ("name".to_string(), Value::str("account_updater")),
                ("op".to_string(), Value::map_of([
                    ("remove".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("remove")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("record_id")),
                                            ("orig".to_string(), Value::str("record_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("subscription_id")),
                                            ("orig".to_string(), Value::str("subscription_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("recordId".to_string(), Value::str("record_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
                                ])),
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
                                        ("var".to_string(), Value::str("record_id")),
                                    ]),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("record_id"),
                                        Value::str("subscription_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                                    Value::str("{record_id}"),
                                ])),
                            ]),
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("subscription_id")),
                                            ("orig".to_string(), Value::str("subscription_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
                                ])),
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
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("subscription_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{subscription_id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                            Value::str("subscription"),
                        ]),
                        Value::list(vec![
                            Value::str("account"),
                            Value::str("subscription"),
                            Value::str("record"),
                        ]),
                    ])),
                ])),
            ])),
            ("account_updater_schedule".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("short".to_string(), Value::str("Whether the schedule is enabled or disabled")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("date")),
                        ("name".to_string(), Value::str("periodDate")),
                        ("short".to_string(), Value::str("The date that should be used for calculating when a token should be sent to card_sync")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodId")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("How often a specified action should happen.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("responseFormat")),
                        ("short".to_string(), Value::str("The formats that an Account Updater schedule can be created with, and that the values can be returned in.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("tokens")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                        ("union".to_string(), Value::map_of([
                            ("branches".to_string(), Value::Num(2f64)),
                            ("count".to_string(), Value::Num(1f64)),
                            ("depth".to_string(), Value::Num(3f64)),
                        ])),
                    ]),
                ])),
                ("name".to_string(), Value::str("account_updater_schedule")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/account-updater/payconex/subscribe")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                        ("lit".to_string(), Value::str("payconex")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscribe")),
                                    ]),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("payconex"),
                                    Value::str("subscribe"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                    ])),
                ])),
            ])),
            ("account_updater_schedule_with_result".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("cards")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("date-time")),
                        ("name".to_string(), Value::str("createdAt")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("When this record was created")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("op".to_string(), Value::map_of([
                            ("list".to_string(), Value::map_of([
                                ("req".to_string(), Value::Bool(true)),
                                ("type".to_string(), Value::str("`$BOOLEAN`")),
                            ])),
                        ])),
                        ("short".to_string(), Value::str("Whether the schedule is enabled or disabled")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiry")),
                        ("short".to_string(), Value::str("The card expiration of the record")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("uuid")),
                        ("name".to_string(), Value::str("id")),
                        ("readOnly".to_string(), Value::Bool(true)),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The ID of this record")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("mostRecentUpdate")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("date")),
                        ("name".to_string(), Value::str("periodDate")),
                        ("short".to_string(), Value::str("The date that should be used for calculating when a token should be sent to card_sync")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodId")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("How often a specified action should happen.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("responseFormat")),
                        ("short".to_string(), Value::str("The formats that an Account Updater schedule can be created with, and that the values can be returned in.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("token")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The token that can be used to fetch the real PAN to be updated")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("tokens")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                        ("union".to_string(), Value::map_of([
                            ("branches".to_string(), Value::Num(2f64)),
                            ("count".to_string(), Value::Num(1f64)),
                            ("depth".to_string(), Value::Num(3f64)),
                        ])),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("type")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The formats that an Account Updater schedule can be created with, and that the values can be returned in.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("date-time")),
                        ("name".to_string(), Value::str("updatedAt")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("When this record was updated")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("account_updater_schedule_with_result")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/account-updater/pan/subscribe")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                        ("lit".to_string(), Value::str("pan")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscribe")),
                                    ]),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("pan"),
                                    Value::str("subscribe"),
                                ])),
                            ]),
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                        ("lit".to_string(), Value::str("shieldconex")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("subscribe")),
                                    ]),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("shieldconex"),
                                    Value::str("subscribe"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("schedule_id")),
                                            ("orig".to_string(), Value::str("schedule_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("scheduleId".to_string(), Value::str("schedule_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("schedule_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body.records`")),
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
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                        Value::list(vec![
                            Value::str("account"),
                            Value::str("schedule"),
                        ]),
                    ])),
                ])),
            ])),
            ("account_updater_subscription_with_result".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("format".to_string(), Value::str("date-time")),
                        ("name".to_string(), Value::str("createdAt")),
                        ("short".to_string(), Value::str("When this schedule was created")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("short".to_string(), Value::str("Whether this schedule is enabled or not")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("short".to_string(), Value::str("The ID of the schedule")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("date")),
                        ("name".to_string(), Value::str("periodDate")),
                        ("short".to_string(), Value::str("The date that should be used to calculate when a schedule should run")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodId")),
                        ("short".to_string(), Value::str("How often a specified action should happen.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("records")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("responseFormat")),
                        ("short".to_string(), Value::str("The formats that an Account Updater schedule can be created with, and that the values can be returned in.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("templateRef")),
                        ("short".to_string(), Value::str("The ShieldConex template reference")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("date-time")),
                        ("name".to_string(), Value::str("updatedAt")),
                        ("short".to_string(), Value::str("When this record was last updated")),
                        ("type".to_string(), Value::str("`$STRING`")),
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
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("subscription_id")),
                                            ("orig".to_string(), Value::str("subscription_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("subscription_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                            ]),
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("subscription_id")),
                                            ("orig".to_string(), Value::str("subscription_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("subscription_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                            ]),
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("subscription_id")),
                                            ("orig".to_string(), Value::str("subscription_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("subscription_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                            ]),
                        ])),
                    ])),
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("subscription_id")),
                                            ("orig".to_string(), Value::str("subscription_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
                                ])),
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
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("subscription_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{subscription_id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("css_42ffe2fd59e74d719970f1c966430323")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("subscription_id")),
                                            ("orig".to_string(), Value::str("subscription_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
                                ])),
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
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("subscription_id"),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{subscription_id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                            Value::str("subscription"),
                        ]),
                    ])),
                ])),
            ])),
            ("account_updater_update".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("accountUpdaterScheduleRecordId")),
                        ("short".to_string(), Value::str("The Account Updater Schedule record associated with this update")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("format")),
                        ("short".to_string(), Value::str("The formats that an Account Updater schedule can be created with, and that the values can be returned in.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("short".to_string(), Value::str("The ID of this specific update")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("newExpiry")),
                        ("short".to_string(), Value::str("The new expiry that was fetched from the Account Updater")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("newToken")),
                        ("short".to_string(), Value::str("The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("oldExpiry")),
                        ("short".to_string(), Value::str("The old expiry from before the update happened")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("oldToken")),
                        ("short".to_string(), Value::str("The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("recurringSchedules")),
                        ("short".to_string(), Value::str("The list of PayConex recurring schedules associated with this update")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("status")),
                        ("short".to_string(), Value::str("The status that was returned for a specific update request from the AccountUpdater Service.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("updateId")),
                        ("short".to_string(), Value::str("The ID linking updates together")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("date-time")),
                        ("name".to_string(), Value::str("updatedAt")),
                        ("short".to_string(), Value::str("The time that the record was updated at")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("account_updater_update")),
                ("op".to_string(), Value::map_of([
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("update_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{account}/account-updater/updates/{updateId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("updateId".to_string(), Value::str("id")),
                                    ])),
                                ])),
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
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("updates"),
                                    Value::str("{id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                    ])),
                ])),
            ])),
            ("api_key".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("accounts")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("short".to_string(), Value::str("Indicates if the key is enabled.")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("date-time")),
                        ("name".to_string(), Value::str("expiresAt")),
                        ("short".to_string(), Value::str("Timestamp at which point this API Key will expire.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiresIn")),
                        ("short".to_string(), Value::str("How long this key should live for.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("short".to_string(), Value::str("The ID of this APIKey")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("label")),
                        ("op".to_string(), Value::map_of([
                            ("create".to_string(), Value::map_of([
                                ("req".to_string(), Value::Bool(true)),
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                        ])),
                        ("short".to_string(), Value::str("A word or short phrase that describes an API Key.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("methods")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("scopes")),
                        ("op".to_string(), Value::map_of([
                            ("create".to_string(), Value::map_of([
                                ("req".to_string(), Value::Bool(true)),
                                ("type".to_string(), Value::str("`$ARRAY`")),
                            ])),
                        ])),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("secret")),
                        ("short".to_string(), Value::str("Secret Key.")),
                        ("type".to_string(), Value::str("`$STRING`")),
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
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/api-keys")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("api-keys"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                    ("query".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(25f64)),
                                            ("kind".to_string(), Value::str("query")),
                                            ("name".to_string(), Value::str("limit")),
                                            ("orig".to_string(), Value::str("limit")),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(5f64)),
                                            ("kind".to_string(), Value::str("query")),
                                            ("name".to_string(), Value::str("page")),
                                            ("orig".to_string(), Value::str("page")),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("words to search")),
                                            ("kind".to_string(), Value::str("query")),
                                            ("name".to_string(), Value::str("query")),
                                            ("orig".to_string(), Value::str("query")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/api-keys")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("limit"),
                                        Value::str("page"),
                                        Value::str("query"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("api-keys"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("api_d193148ac2624de7b43a191682a8822f")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("resource_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/api-keys/{resourceId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("api-keys"),
                                    Value::str("{id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("remove".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("remove")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("api_d193148ac2624de7b43a191682a8822f")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("resource_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/api-keys/{resourceId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("api-keys"),
                                    Value::str("{id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("api_d193148ac2624de7b43a191682a8822f")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("resource_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/api-keys/{resourceId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("api-keys"),
                                    Value::str("{id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                    ])),
                ])),
            ])),
            ("apple_pay_merchant_detail".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("domains")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The list of domains registered with ApplePay")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("merchantUrl")),
                        ("op".to_string(), Value::map_of([
                            ("create".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                        ])),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The Merchant URL")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("partnerMerchantName")),
                        ("short".to_string(), Value::str("The display name of the merchant")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("payconexAccountId")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The Account ID of the account that made the request")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("name".to_string(), Value::str("apple_pay_merchant_detail")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/applePay/enrollment")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("applePay"),
                                    Value::str("enrollment"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/applePay/enrollment")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body.domains`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("applePay"),
                                    Value::str("enrollment"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                    ])),
                ])),
            ])),
            ("apple_pay_session".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("displayName")),
                        ("short".to_string(), Value::str("The name that will be printed on the button")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("display_name")),
                        ("short".to_string(), Value::str("The name to be displayed on the payment sheet")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("domainName")),
                        ("short".to_string(), Value::str("The domain that requested the payment session")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("epochTimestamp")),
                        ("short".to_string(), Value::str("The timestamp for when the session was requested")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiresAt")),
                        ("short".to_string(), Value::str("When the session expires")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("merchantIdentifier")),
                        ("short".to_string(), Value::str("The Base64 representation of the merhchant identifier")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("merchantSessionIdentifier")),
                        ("short".to_string(), Value::str("The identifier for the current session")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("nonce")),
                        ("short".to_string(), Value::str("A unique nonce")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("operationalAnalyticsIdentifier")),
                        ("short".to_string(), Value::str("Identifier for Apple Analytics")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("referrer")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The domain that the button will be loaded on")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("retries")),
                        ("short".to_string(), Value::str("The number of retries")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("signature")),
                        ("short".to_string(), Value::str("The signature returned by Apple")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("name".to_string(), Value::str("apple_pay_session")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/applePay/session")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("applePay"),
                                    Value::str("session"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                    ])),
                ])),
            ])),
            ("dynamic_descriptor".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("city")),
                        ("short".to_string(), Value::str("City for the dynamic descriptor")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("descriptor")),
                        ("short".to_string(), Value::str("Descriptor content")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("readOnly".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The Alphanumeric ID of the dynamic descriptor")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("name")),
                        ("short".to_string(), Value::str("Name of the dynamic descriptor")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("state")),
                        ("type".to_string(), Value::str("`$STRING`")),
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
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/dynamic_descriptors")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("dynamic_descriptors"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                    ("query".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(25f64)),
                                            ("kind".to_string(), Value::str("query")),
                                            ("name".to_string(), Value::str("limit")),
                                            ("orig".to_string(), Value::str("limit")),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(5f64)),
                                            ("kind".to_string(), Value::str("query")),
                                            ("name".to_string(), Value::str("page")),
                                            ("orig".to_string(), Value::str("page")),
                                            ("type".to_string(), Value::str("`$INTEGER`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("words to search")),
                                            ("kind".to_string(), Value::str("query")),
                                            ("name".to_string(), Value::str("query")),
                                            ("orig".to_string(), Value::str("query")),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/dynamic_descriptors")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("limit"),
                                        Value::str("page"),
                                        Value::str("query"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("dynamic_descriptors"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("ddesc_1669911404412ae74cd5eef8f463495d6b")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("dynamic_descriptors"),
                                    Value::str("{id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("remove".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("remove")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("ddesc_1669911404412ae74cd5eef8f463495d6b")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("dynamic_descriptors"),
                                    Value::str("{id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(180000027666f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("ddesc_1669911404412ae74cd5eef8f463495d6b")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/dynamic_descriptors/{id}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("dynamic_descriptors"),
                                    Value::str("{id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                    ])),
                ])),
            ])),
            ("i_frame_create_instance".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("amount")),
                        ("short".to_string(), Value::str("The amount that the payment iFrame is for")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("currency")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("customer")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("initializeTransaction")),
                        ("short".to_string(), Value::str("Make a tranaction init in the background")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("label")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("A word or short phrase that describes the iframe instance.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("language")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("reference")),
                        ("short".to_string(), Value::str("Merchant reference.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("timeout")),
                        ("short".to_string(), Value::str("timeout in seconds")),
                        ("type".to_string(), Value::str("`$NUMBER`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("tokens")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                ])),
                ("name".to_string(), Value::str("i_frame_create_instance")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("payment_iframe_id")),
                                            ("orig".to_string(), Value::str("iframe_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("iframeId".to_string(), Value::str("payment_iframe_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("payment_iframe_id"),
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
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                            Value::str("payment_iframe"),
                        ]),
                    ])),
                ])),
            ])),
            ("i_frame_instance".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("i_frame_instance")),
                ("op".to_string(), Value::map_of([
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("iframe_instance_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("payment_iframe_id")),
                                            ("orig".to_string(), Value::str("iframe_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("iframeId".to_string(), Value::str("payment_iframe_id")),
                                        ("iframeInstanceId".to_string(), Value::str("id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                        Value::str("payment_iframe_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                            Value::str("payment_iframe"),
                        ]),
                    ])),
                ])),
            ])),
            ("iframe".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("achSettings")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("allowedParentDomains")),
                        ("op".to_string(), Value::map_of([
                            ("list".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$ARRAY`")),
                            ])),
                            ("update".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$ARRAY`")),
                            ])),
                        ])),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("Only load the iframe if the parent page's domain matches one of the values.")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("allowedPaymentMethods")),
                        ("op".to_string(), Value::map_of([
                            ("list".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$ARRAY`")),
                            ])),
                            ("update".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$ARRAY`")),
                            ])),
                        ])),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("cardSettings")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("clickToPaySettings")),
                        ("short".to_string(), Value::str("Settings for Click to Pay")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("currency")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("uuid")),
                        ("name".to_string(), Value::str("id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("label")),
                        ("op".to_string(), Value::map_of([
                            ("list".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                            ("update".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$STRING`")),
                            ])),
                        ])),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("A word or short phrase that describes the iframe instance.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("language")),
                        ("short".to_string(), Value::str("The language to render the payment form in")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("timeout")),
                        ("short".to_string(), Value::str("timeout in seconds")),
                        ("type".to_string(), Value::str("`$NUMBER`")),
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
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("ifr_d193148ac2624de7b43a191682a8822f")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("iframe_id")),
                                            ("orig".to_string(), Value::str("iframe_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("iframeId".to_string(), Value::str("iframe_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("iframe_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                    Value::str("{iframe_id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("ifr_d193148ac2624de7b43a191682a8822f")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("iframe_id")),
                                            ("orig".to_string(), Value::str("iframe_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("iframeId".to_string(), Value::str("iframe_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("iframe_id"),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                    Value::str("{iframe_id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                        Value::list(vec![
                            Value::str("account"),
                            Value::str("payment_iframe"),
                        ]),
                    ])),
                ])),
            ])),
            ("init".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("customer")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("description")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("items")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("level2")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("level3")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("shippingAddress")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("trace")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                ])),
                ("name".to_string(), Value::str("init")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payments/init")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payments"),
                                    Value::str("init"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                    ])),
                ])),
            ])),
            ("list_api_key_scopes_entry".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("category")),
                        ("short".to_string(), Value::str("Scoped category")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("description")),
                        ("short".to_string(), Value::str("A short description for the scope")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("short".to_string(), Value::str("Indicates if the scope is enabled.")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("level")),
                        ("short".to_string(), Value::str("The scopes level.")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("scope")),
                        ("short".to_string(), Value::str("| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account…")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("name".to_string(), Value::str("list_api_key_scopes_entry")),
                ("op".to_string(), Value::map_of([
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::empty_map()),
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
                                ("select".to_string(), Value::empty_map()),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("api-key-scopes"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::empty_list()),
                ])),
            ])),
            ("payment_iframe".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("id".to_string(), Value::map_of([
                    ("field".to_string(), Value::str("id")),
                    ("name".to_string(), Value::str("id")),
                ])),
                ("name".to_string(), Value::str("payment_iframe")),
                ("op".to_string(), Value::map_of([
                    ("remove".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("remove")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("ifr_d193148ac2624de7b43a191682a8822f")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("iframe_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payment-iframe/{iframeId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("iframeId".to_string(), Value::str("id")),
                                    ])),
                                ])),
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
                                        ("var".to_string(), Value::str("id")),
                                    ]),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                    Value::str("{id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                    ])),
                ])),
            ])),
            ("three_d_secure_auth".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("browser")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("card")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("customer")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("form")),
                        ("type".to_string(), Value::str("`$ANY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("purchase")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("responseCode")),
                        ("short".to_string(), Value::str("Response code")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("responseMessage")),
                        ("short".to_string(), Value::str("Response Message")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("shipping")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecureChallengeIndicator")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("trace")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("transactionID")),
                        ("short".to_string(), Value::str("3D Secure Id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("name".to_string(), Value::str("three_d_secure_auth")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("tds_23d0e53de3c64e94887116da65abc8ce")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("3_d_id")),
                                            ("orig".to_string(), Value::str("resource_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("3_d_id")),
                                    ])),
                                ])),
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
                                        ("var".to_string(), Value::str("3_d_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("browser-authenticate")),
                                    ]),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("3_d_id"),
                                        Value::str("account_id"),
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
                                    ("res".to_string(), Value::str("`body.challenge`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("3DS"),
                                    Value::str("{3_d_id}"),
                                    Value::str("browser-authenticate"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                            Value::str("3_d"),
                        ]),
                    ])),
                ])),
            ])),
            ("three_d_secure_browser_init".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("acsResultUrl")),
                        ("short".to_string(), Value::str("acs result checker url")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("acsUrl")),
                        ("short".to_string(), Value::str("acs url")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("number")),
                        ("name".to_string(), Value::str("cvv")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiry")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The expiration date of the card")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("number")),
                        ("name".to_string(), Value::str("pan")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("paymentDetailsReference")),
                        ("short".to_string(), Value::str("This is a reference to your payment details, separate to your Bluefin Payment token reference")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("serverTransactionID")),
                        ("short".to_string(), Value::str("server transaction id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("status")),
                        ("short".to_string(), Value::str("3DS Internal status")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecureData")),
                        ("short".to_string(), Value::str("Acs method base 64 encoded url and token")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecureId")),
                        ("short".to_string(), Value::str("3DSecure transaction id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("name".to_string(), Value::str("three_d_secure_browser_init")),
                ("op".to_string(), Value::map_of([
                    ("create".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("create")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/3DS/init-card-details")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("3DS"),
                                    Value::str("init-card-details"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                    ])),
                ])),
            ])),
            ("three_d_secure_status".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("error")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("info")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("serverTransactionID")),
                        ("short".to_string(), Value::str("server transaction id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("status")),
                        ("short".to_string(), Value::str("3DS Internal status")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecure")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecureId")),
                        ("short".to_string(), Value::str("3DSecure transaction id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                ])),
                ("name".to_string(), Value::str("three_d_secure_status")),
                ("op".to_string(), Value::map_of([
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("tds_23d0e53de3c64e94887116da65abc8ce")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("3_d_id")),
                                            ("orig".to_string(), Value::str("resource_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/3DS/{resourceId}/status")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("3_d_id")),
                                    ])),
                                ])),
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
                                        ("var".to_string(), Value::str("3_d_id")),
                                    ]),
                                    Value::map_of([
                                        ("lit".to_string(), Value::str("status")),
                                    ]),
                                ])),
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("3_d_id"),
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("3DS"),
                                    Value::str("{3_d_id}"),
                                    Value::str("status"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                            Value::str("3_d"),
                        ]),
                    ])),
                ])),
            ])),
            ("transaction_detail".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("amounts")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("auth")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("card")),
                        ("short".to_string(), Value::str("Details about the card used for the transaction")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("customer")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("description")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("short".to_string(), Value::str("Transaction id.")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("items")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("level2")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("level3")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("overrides")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("shippingAddress")),
                        ("op".to_string(), Value::map_of([
                            ("update".to_string(), Value::map_of([
                                ("type".to_string(), Value::str("`$OBJECT`")),
                            ])),
                        ])),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("status")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("date-time")),
                        ("name".to_string(), Value::str("timestamp")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("trace")),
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
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(1861f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("transaction_id")),
                                            ("orig".to_string(), Value::str("transaction_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payments/{transactionId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("transactionId".to_string(), Value::str("transaction_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("transaction_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payments"),
                                    Value::str("{transaction_id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(1861f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("transaction_id")),
                                            ("orig".to_string(), Value::str("transaction_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/payments/{transactionId}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("transactionId".to_string(), Value::str("transaction_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("transaction_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payments"),
                                    Value::str("{transaction_id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                            Value::str("payment"),
                        ]),
                    ])),
                ])),
            ])),
            ("webhook".to_string(), Value::map_of([
                ("fields".to_string(), Value::list(vec![
                    Value::map_of([
                        ("name".to_string(), Value::str("event")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("uuid")),
                        ("name".to_string(), Value::str("id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("format".to_string(), Value::str("url")),
                        ("name".to_string(), Value::str("url")),
                        ("req".to_string(), Value::Bool(true)),
                        ("short".to_string(), Value::str("Where we should sent a notification about updates")),
                        ("type".to_string(), Value::str("`$STRING`")),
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
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("POST")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/webhooks")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("webhooks"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("list".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("list")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::str("120615523104")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/webhooks")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("webhooks"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("load".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("load")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("wbh_d193148ac2624de7b43a191682a8822f")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("webhook_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("GET")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/webhooks/{webhookID}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("webhookID".to_string(), Value::str("id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("webhooks"),
                                    Value::str("{id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("remove".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("remove")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("wbh_d193148ac2624de7b43a191682a8822f")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("webhook_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("DELETE")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/webhooks/{webhookID}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("webhookID".to_string(), Value::str("id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("webhooks"),
                                    Value::str("{id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                    ("update".to_string(), Value::map_of([
                        ("input".to_string(), Value::str("data")),
                        ("name".to_string(), Value::str("update")),
                        ("points".to_string(), Value::list(vec![
                            Value::map_of([
                                ("args".to_string(), Value::map_of([
                                    ("params".to_string(), Value::list(vec![
                                        Value::map_of([
                                            ("example".to_string(), Value::Num(120615523104f64)),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("account_id")),
                                            ("orig".to_string(), Value::str("account_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                        Value::map_of([
                                            ("example".to_string(), Value::str("wbh_d193148ac2624de7b43a191682a8822f")),
                                            ("kind".to_string(), Value::str("param")),
                                            ("name".to_string(), Value::str("id")),
                                            ("orig".to_string(), Value::str("webhook_id")),
                                            ("reqd".to_string(), Value::Bool(true)),
                                            ("type".to_string(), Value::str("`$STRING`")),
                                        ]),
                                    ])),
                                ])),
                                ("kind".to_string(), Value::str("http")),
                                ("method".to_string(), Value::str("PATCH")),
                                ("orig".to_string(), Value::str("/api/v4/accounts/{accountId}/webhooks/{webhookID}")),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("webhookID".to_string(), Value::str("id")),
                                    ])),
                                ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
                                ])),
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("webhooks"),
                                    Value::str("{id}"),
                                ])),
                            ]),
                        ])),
                    ])),
                ])),
                ("relations".to_string(), Value::map_of([
                    ("ancestors".to_string(), Value::list(vec![
                        Value::list(vec![
                            Value::str("account"),
                        ]),
                    ])),
                ])),
            ])),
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
