(* Generated API configuration (mirrors go core/config.go).
 *
 * make_config () — the embedded API model as a voxgig struct value.
 * make_feature name — the N-feature-safe factory the client uses. *)

open Voxgig_struct
open Sdk_types
open Sdk_helpers
open Sdk_features

let make_config () : value =
  (jo [
    ("main", (jo [
      ("name", (Str "BluefinPayconex")) ]));
    ("feature", (jo [
      ("test", (jo [
        ("options", (jo [
          ("active", (Bool false)) ])) ])) ]));
    ("options", (jo [
      ("base", (Str "https://api.payconex.net/"));
      ("headers", (jo [
        ("content-type", (Str "application/json")) ]));
      ("entity", (jo [
        ("account_updater", (empty_map ()));
        ("account_updater_schedule", (empty_map ()));
        ("account_updater_schedule_with_result", (empty_map ()));
        ("account_updater_subscription_with_result", (empty_map ()));
        ("account_updater_update", (empty_map ()));
        ("api_key", (empty_map ()));
        ("apple_pay_merchant_detail", (empty_map ()));
        ("apple_pay_session", (empty_map ()));
        ("dynamic_descriptor", (empty_map ()));
        ("i_frame_create_instance", (empty_map ()));
        ("i_frame_instance", (empty_map ()));
        ("iframe", (empty_map ()));
        ("init", (empty_map ()));
        ("list_api_key_scopes_entry", (empty_map ()));
        ("payment_iframe", (empty_map ()));
        ("three_d_secure_auth", (empty_map ()));
        ("three_d_secure_browser_init", (empty_map ()));
        ("three_d_secure_status", (empty_map ()));
        ("transaction_detail", (empty_map ()));
        ("webhook", (empty_map ())) ]));
      ("auth", (jo [
        ("prefix", (Str "Basic")) ])) ]));
    ("entity", (jo [
      ("account_updater", (jo [
        ("fields", (empty_list ()));
        ("name", (Str "account_updater"));
        ("op", (jo [
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "record_id"));
                      ("orig", (Str "record_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "subscription_id"));
                      ("orig", (Str "subscription_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}");
                  (Str "records");
                  (Str "{record_id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("recordId", (Str "record_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "record_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]);
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "subscription_id"));
                      ("orig", (Str "subscription_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account");
              (Str "subscription") ]);
            (ja [
              (Str "account");
              (Str "subscription");
              (Str "record") ]) ])) ])) ]));
      ("account_updater_schedule", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "enabled"));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("name", (Str "periodDate"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "periodId"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "responseFormat"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "tokens"));
            ("req", (Bool true));
            ("type", (Str "`$ARRAY`"));
            ("union", (jo [
              ("branches", (Num (2.)));
              ("count", (Num (1.)));
              ("depth", (Num (3.))) ])) ]) ]));
        ("name", (Str "account_updater_schedule"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/account-updater/payconex/subscribe"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "payconex");
                  (Str "subscribe") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("account_updater_schedule_with_result", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "cards"));
            ("req", (Bool true));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "createdAt"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("op", (jo [
              ("list", (jo [
                ("req", (Bool true));
                ("type", (Str "`$BOOLEAN`")) ])) ]));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("name", (Str "expiry"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "mostRecentUpdate"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "periodDate"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "periodId"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "responseFormat"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "token"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "tokens"));
            ("req", (Bool true));
            ("type", (Str "`$ARRAY`"));
            ("union", (jo [
              ("branches", (Num (2.)));
              ("count", (Num (1.)));
              ("depth", (Num (3.))) ])) ]);
          (jo [
            ("name", (Str "type"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "updatedAt"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "account_updater_schedule_with_result"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/account-updater/pan/subscribe"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "pan");
                  (Str "subscribe") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]);
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "shieldconex");
                  (Str "subscribe") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323"));
                      ("kind", (Str "param"));
                      ("name", (Str "schedule_id"));
                      ("orig", (Str "schedule_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "schedules");
                  (Str "{schedule_id}");
                  (Str "results") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("scheduleId", (Str "schedule_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "schedule_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]);
            (ja [
              (Str "account");
              (Str "schedule") ]) ])) ])) ]));
      ("account_updater_subscription_with_result", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "createdAt"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("name", (Str "id"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "periodDate"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "periodId"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "records"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "responseFormat"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "templateRef"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "updatedAt"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "account_updater_subscription_with_result"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323"));
                      ("kind", (Str "param"));
                      ("name", (Str "subscription_id"));
                      ("orig", (Str "subscription_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}");
                  (Str "pan") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]);
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323"));
                      ("kind", (Str "param"));
                      ("name", (Str "subscription_id"));
                      ("orig", (Str "subscription_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}");
                  (Str "payconex") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]);
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323"));
                      ("kind", (Str "param"));
                      ("name", (Str "subscription_id"));
                      ("orig", (Str "subscription_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}");
                  (Str "shieldconex") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323"));
                      ("kind", (Str "param"));
                      ("name", (Str "subscription_id"));
                      ("orig", (Str "subscription_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323"));
                      ("kind", (Str "param"));
                      ("name", (Str "subscription_id"));
                      ("orig", (Str "subscription_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account");
              (Str "subscription") ]) ])) ])) ]));
      ("account_updater_update", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "accountUpdaterScheduleRecordId"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "format"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "newExpiry"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "newToken"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "oldExpiry"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "oldToken"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "recurringSchedules"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "status"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "updateId"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "updatedAt"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "account_updater_update"));
        ("op", (jo [
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "update_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/updates/{updateId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "updates");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("updateId", (Str "id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("api_key", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "accounts"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("name", (Str "expiresAt"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "expiresIn"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "label"));
            ("op", (jo [
              ("create", (jo [
                ("req", (Bool true));
                ("type", (Str "`$STRING`")) ])) ]));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "methods"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "scopes"));
            ("op", (jo [
              ("create", (jo [
                ("req", (Bool true));
                ("type", (Str "`$ARRAY`")) ])) ]));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "secret"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "api_key"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/api-keys"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (180000027666.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ]));
                  ("query", (ja [
                    (jo [
                      ("example", (Num (25.)));
                      ("kind", (Str "query"));
                      ("name", (Str "limit"));
                      ("orig", (Str "limit"));
                      ("type", (Str "`$INTEGER`")) ]);
                    (jo [
                      ("example", (Num (5.)));
                      ("kind", (Str "query"));
                      ("name", (Str "page"));
                      ("orig", (Str "page"));
                      ("type", (Str "`$INTEGER`")) ]);
                    (jo [
                      ("example", (Str "words to search"));
                      ("kind", (Str "query"));
                      ("name", (Str "query"));
                      ("orig", (Str "query"));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/api-keys"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "limit");
                    (Str "page");
                    (Str "query") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (180000027666.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "api_d193148ac2624de7b43a191682a8822f"));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "resource_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/api-keys/{resourceId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (180000027666.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "api_d193148ac2624de7b43a191682a8822f"));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "resource_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{accountId}/api-keys/{resourceId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (180000027666.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "api_d193148ac2624de7b43a191682a8822f"));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "resource_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{accountId}/api-keys/{resourceId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("apple_pay_merchant_detail", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "domains"));
            ("req", (Bool true));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "merchantUrl"));
            ("op", (jo [
              ("create", (jo [
                ("type", (Str "`$STRING`")) ])) ]));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "partnerMerchantName"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "payconexAccountId"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "apple_pay_merchant_detail"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$INTEGER`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/applePay/enrollment"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "applePay");
                  (Str "enrollment") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$INTEGER`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/applePay/enrollment"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "applePay");
                  (Str "enrollment") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("apple_pay_session", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "displayName"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "display_name"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "domainName"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "epochTimestamp"));
            ("type", (Str "`$INTEGER`")) ]);
          (jo [
            ("name", (Str "expiresAt"));
            ("type", (Str "`$INTEGER`")) ]);
          (jo [
            ("name", (Str "merchantIdentifier"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "merchantSessionIdentifier"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "nonce"));
            ("type", (Str "`$INTEGER`")) ]);
          (jo [
            ("name", (Str "operationalAnalyticsIdentifier"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "referrer"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "retries"));
            ("type", (Str "`$INTEGER`")) ]);
          (jo [
            ("name", (Str "signature"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "apple_pay_session"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$INTEGER`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/applePay/session"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "applePay");
                  (Str "session") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("dynamic_descriptor", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "city"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "descriptor"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "name"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "state"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "dynamic_descriptor"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (180000027666.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/dynamic_descriptors"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (180000027666.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ]));
                  ("query", (ja [
                    (jo [
                      ("example", (Num (25.)));
                      ("kind", (Str "query"));
                      ("name", (Str "limit"));
                      ("orig", (Str "limit"));
                      ("type", (Str "`$INTEGER`")) ]);
                    (jo [
                      ("example", (Num (5.)));
                      ("kind", (Str "query"));
                      ("name", (Str "page"));
                      ("orig", (Str "page"));
                      ("type", (Str "`$INTEGER`")) ]);
                    (jo [
                      ("example", (Str "words to search"));
                      ("kind", (Str "query"));
                      ("name", (Str "query"));
                      ("orig", (Str "query"));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/dynamic_descriptors"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "limit");
                    (Str "page");
                    (Str "query") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (180000027666.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "ddesc_1669911404412ae74cd5eef8f463495d6b"));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (180000027666.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "ddesc_1669911404412ae74cd5eef8f463495d6b"));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (180000027666.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "ddesc_1669911404412ae74cd5eef8f463495d6b"));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("i_frame_create_instance", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "amount"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "currency"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "customer"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "initializeTransaction"));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("name", (Str "label"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "language"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "reference"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "timeout"));
            ("type", (Str "`$NUMBER`")) ]);
          (jo [
            ("name", (Str "tokens"));
            ("type", (Str "`$ARRAY`")) ]) ]));
        ("name", (Str "i_frame_create_instance"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9"));
                      ("kind", (Str "param"));
                      ("name", (Str "payment_iframe_id"));
                      ("orig", (Str "iframe_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe");
                  (Str "{payment_iframe_id}");
                  (Str "instance");
                  (Str "init") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("iframeId", (Str "payment_iframe_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "payment_iframe_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account");
              (Str "payment_iframe") ]) ])) ])) ]));
      ("i_frame_instance", (jo [
        ("fields", (empty_list ()));
        ("name", (Str "i_frame_instance"));
        ("op", (jo [
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9"));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "iframe_instance_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9"));
                      ("kind", (Str "param"));
                      ("name", (Str "payment_iframe_id"));
                      ("orig", (Str "iframe_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe");
                  (Str "{payment_iframe_id}");
                  (Str "instance");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("iframeId", (Str "payment_iframe_id"));
                    ("iframeInstanceId", (Str "id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id");
                    (Str "payment_iframe_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account");
              (Str "payment_iframe") ]) ])) ])) ]));
      ("iframe", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "achSettings"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "allowedParentDomains"));
            ("op", (jo [
              ("list", (jo [
                ("type", (Str "`$ARRAY`")) ]));
              ("update", (jo [
                ("type", (Str "`$ARRAY`")) ])) ]));
            ("req", (Bool true));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "allowedPaymentMethods"));
            ("op", (jo [
              ("list", (jo [
                ("type", (Str "`$ARRAY`")) ]));
              ("update", (jo [
                ("type", (Str "`$ARRAY`")) ])) ]));
            ("req", (Bool true));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "cardSettings"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "clickToPaySettings"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "currency"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "label"));
            ("op", (jo [
              ("list", (jo [
                ("type", (Str "`$STRING`")) ]));
              ("update", (jo [
                ("type", (Str "`$STRING`")) ])) ]));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "language"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "timeout"));
            ("type", (Str "`$NUMBER`")) ]) ]));
        ("name", (Str "iframe"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "ifr_d193148ac2624de7b43a191682a8822f"));
                      ("kind", (Str "param"));
                      ("name", (Str "iframe_id"));
                      ("orig", (Str "iframe_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe");
                  (Str "{iframe_id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("iframeId", (Str "iframe_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "iframe_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "ifr_d193148ac2624de7b43a191682a8822f"));
                      ("kind", (Str "param"));
                      ("name", (Str "iframe_id"));
                      ("orig", (Str "iframe_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe");
                  (Str "{iframe_id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("iframeId", (Str "iframe_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "iframe_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]);
            (ja [
              (Str "account");
              (Str "payment_iframe") ]) ])) ])) ]));
      ("init", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "customer"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "description"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "items"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "level2"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "level3"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "shippingAddress"));
            ("req", (Bool true));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "trace"));
            ("type", (Str "`$OBJECT`")) ]) ]));
        ("name", (Str "init"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payments/init"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payments");
                  (Str "init") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("list_api_key_scopes_entry", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "category"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "description"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("name", (Str "level"));
            ("type", (Str "`$INTEGER`")) ]);
          (jo [
            ("name", (Str "scope"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "list_api_key_scopes_entry"));
        ("op", (jo [
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("args", (empty_map ()));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/api-key-scopes"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "api-key-scopes") ]));
                ("select", (empty_map ()));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (empty_list ())) ])) ]));
      ("payment_iframe", (jo [
        ("fields", (empty_list ()));
        ("name", (Str "payment_iframe"));
        ("op", (jo [
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "ifr_d193148ac2624de7b43a191682a8822f"));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "iframe_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("iframeId", (Str "id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("three_d_secure_auth", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "browser"));
            ("req", (Bool true));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "card"));
            ("req", (Bool true));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "customer"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "form"));
            ("type", (Str "`$ANY`")) ]);
          (jo [
            ("name", (Str "purchase"));
            ("req", (Bool true));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "responseCode"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "responseMessage"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "shipping"));
            ("req", (Bool true));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "threeDSecureChallengeIndicator"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "trace"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "transactionID"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "three_d_secure_auth"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "tds_23d0e53de3c64e94887116da65abc8ce"));
                      ("kind", (Str "param"));
                      ("name", (Str "3_d_id"));
                      ("orig", (Str "resource_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "3DS");
                  (Str "{3_d_id}");
                  (Str "browser-authenticate") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "3_d_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "3_d_id");
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account");
              (Str "3_d") ]) ])) ])) ]));
      ("three_d_secure_browser_init", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "acsResultUrl"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "acsUrl"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "cvv"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "expiry"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "pan"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "paymentDetailsReference"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "serverTransactionID"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "status"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "threeDSecureData"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "threeDSecureId"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "three_d_secure_browser_init"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/3DS/init-card-details"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "3DS");
                  (Str "init-card-details") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("three_d_secure_status", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "error"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "info"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "serverTransactionID"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "status"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "threeDSecure"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "threeDSecureId"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "three_d_secure_status"));
        ("op", (jo [
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "tds_23d0e53de3c64e94887116da65abc8ce"));
                      ("kind", (Str "param"));
                      ("name", (Str "3_d_id"));
                      ("orig", (Str "resource_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/3DS/{resourceId}/status"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "3DS");
                  (Str "{3_d_id}");
                  (Str "status") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "3_d_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "3_d_id");
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account");
              (Str "3_d") ]) ])) ])) ]));
      ("transaction_detail", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "amounts"));
            ("req", (Bool true));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "auth"));
            ("req", (Bool true));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "card"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "customer"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "description"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "items"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "level2"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "level3"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "overrides"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "shippingAddress"));
            ("op", (jo [
              ("update", (jo [
                ("type", (Str "`$OBJECT`")) ])) ]));
            ("req", (Bool true));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "status"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "timestamp"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "trace"));
            ("type", (Str "`$OBJECT`")) ]) ]));
        ("name", (Str "transaction_detail"));
        ("op", (jo [
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Num (1861.)));
                      ("kind", (Str "param"));
                      ("name", (Str "transaction_id"));
                      ("orig", (Str "transaction_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payments/{transactionId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payments");
                  (Str "{transaction_id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("transactionId", (Str "transaction_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "transaction_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Num (1861.)));
                      ("kind", (Str "param"));
                      ("name", (Str "transaction_id"));
                      ("orig", (Str "transaction_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payments/{transactionId}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payments");
                  (Str "{transaction_id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("transactionId", (Str "transaction_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "transaction_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account");
              (Str "payment") ]) ])) ])) ]));
      ("webhook", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "event"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "url"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]) ]));
        ("name", (Str "webhook"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/webhooks"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Str "120615523104"));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/webhooks"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "wbh_d193148ac2624de7b43a191682a8822f"));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "webhook_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/webhooks/{webhookID}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("webhookID", (Str "id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "wbh_d193148ac2624de7b43a191682a8822f"));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "webhook_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{accountId}/webhooks/{webhookID}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("webhookID", (Str "id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("example", (Num (120615523104.)));
                      ("kind", (Str "param"));
                      ("name", (Str "account_id"));
                      ("orig", (Str "account_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]);
                    (jo [
                      ("example", (Str "wbh_d193148ac2624de7b43a191682a8822f"));
                      ("kind", (Str "param"));
                      ("name", (Str "id"));
                      ("orig", (Str "webhook_id"));
                      ("reqd", (Bool true));
                      ("type", (Str "`$STRING`")) ]) ])) ]));
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{accountId}/webhooks/{webhookID}"));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("webhookID", (Str "id")) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ])) ])) ])

let make_feature (name : string) : feature =
  match name with
  | "test" -> test_feature ()
  | _ -> base_feature ()
