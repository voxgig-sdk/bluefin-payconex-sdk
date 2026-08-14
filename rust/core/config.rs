// Generated API configuration (mirrors go core/config.go).

use std::cell::RefCell;
use std::rc::Rc;

use crate::core::types::FeatureRef;
use crate::utility::voxgigstruct::Value;

pub fn make_config() -> Value {
    Value::map_of([
        ("main".to_string(), Value::map_of([
            ("name".to_string(), Value::str("BluefinPayconex")),
        ])),
        ("feature".to_string(), Value::map_of([
            ("test".to_string(), Value::map_of([
                ("options".to_string(), Value::map_of([
                    ("active".to_string(), Value::Bool(false)),
                ])),
            ])),
        ])),
        ("options".to_string(), Value::map_of([
            ("base".to_string(), Value::str("https://api.payconex.net/")),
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
            ("auth".to_string(), Value::map_of([
                ("prefix".to_string(), Value::str("Basic")),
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
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("recordId".to_string(), Value::str("record_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{subscription_id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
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
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodDate")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodId")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("responseFormat")),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("payconex"),
                                    Value::str("subscribe"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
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
                        ("name".to_string(), Value::str("createdAt")),
                        ("req".to_string(), Value::Bool(true)),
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
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiry")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("mostRecentUpdate")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodDate")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodId")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("responseFormat")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("token")),
                        ("req".to_string(), Value::Bool(true)),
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("updatedAt")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("pan"),
                                    Value::str("subscribe"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("shieldconex"),
                                    Value::str("subscribe"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                    ])),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("schedule_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                        ("name".to_string(), Value::str("createdAt")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodDate")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("periodId")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("records")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("responseFormat")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("templateRef")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("updatedAt")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{subscription_id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("subscriptions"),
                                    Value::str("{subscription_id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("subscriptionId".to_string(), Value::str("subscription_id")),
                                    ])),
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("format")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("newExpiry")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("newToken")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("oldExpiry")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("oldToken")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("recurringSchedules")),
                        ("type".to_string(), Value::str("`$ARRAY`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("status")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("updateId")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("updatedAt")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("account-updater"),
                                    Value::str("updates"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("account".to_string(), Value::str("account_id")),
                                        ("updateId".to_string(), Value::str("id")),
                                    ])),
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
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiresAt")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiresIn")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("partnerMerchantName")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("payconexAccountId")),
                        ("req".to_string(), Value::Bool(true)),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("display_name")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("domainName")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("epochTimestamp")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiresAt")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("merchantIdentifier")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("merchantSessionIdentifier")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("nonce")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("operationalAnalyticsIdentifier")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("referrer")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("retries")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("signature")),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("descriptor")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("name")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("state")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("label")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("language")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("reference")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("timeout")),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                        Value::str("payment_iframe_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                ("fields".to_string(), Value::empty_list()),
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
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("currency")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("language")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("timeout")),
                        ("type".to_string(), Value::str("`$NUMBER`")),
                    ]),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("description")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("enabled")),
                        ("type".to_string(), Value::str("`$BOOLEAN`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("level")),
                        ("type".to_string(), Value::str("`$INTEGER`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("scope")),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("api-key-scopes"),
                                ])),
                                ("select".to_string(), Value::empty_map()),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                ("fields".to_string(), Value::empty_list()),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("payment-iframe"),
                                    Value::str("{id}"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("iframeId".to_string(), Value::str("id")),
                                    ])),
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("responseMessage")),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("3DS"),
                                    Value::str("{3_d_id}"),
                                    Value::str("browser-authenticate"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("3_d_id")),
                                    ])),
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("acsUrl")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("cvv")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("expiry")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("pan")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("paymentDetailsReference")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("serverTransactionID")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("status")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecureData")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecureId")),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("status")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecure")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("threeDSecureId")),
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
                                ("parts".to_string(), Value::list(vec![
                                    Value::str("api"),
                                    Value::str("v4"),
                                    Value::str("accounts"),
                                    Value::str("{account_id}"),
                                    Value::str("3DS"),
                                    Value::str("{3_d_id}"),
                                    Value::str("status"),
                                ])),
                                ("rename".to_string(), Value::map_of([
                                    ("param".to_string(), Value::map_of([
                                        ("accountId".to_string(), Value::str("account_id")),
                                        ("resourceId".to_string(), Value::str("3_d_id")),
                                    ])),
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
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("timestamp")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("trace")),
                        ("type".to_string(), Value::str("`$OBJECT`")),
                    ]),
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
                        ("name".to_string(), Value::str("id")),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
                    Value::map_of([
                        ("name".to_string(), Value::str("url")),
                        ("req".to_string(), Value::Bool(true)),
                        ("type".to_string(), Value::str("`$STRING`")),
                    ]),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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
                                ("select".to_string(), Value::map_of([
                                    ("exist".to_string(), Value::list(vec![
                                        Value::str("account_id"),
                                    ])),
                                ])),
                                ("transform".to_string(), Value::map_of([
                                    ("req".to_string(), Value::str("`reqdata`")),
                                    ("res".to_string(), Value::str("`body`")),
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

pub fn make_feature(name: &str) -> FeatureRef {
    match name {
        "test" => Rc::new(RefCell::new(crate::feature::test::TestFeature::new())),
        _ => Rc::new(RefCell::new(crate::feature::base::BaseFeature::new())),
    }
}
