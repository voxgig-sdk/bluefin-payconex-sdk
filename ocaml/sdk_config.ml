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
      ("name", (Str "BluefinPayconex"));
      ("slug", (Str "bluefin-payconex"));
      ("version", (Str "0.1.1"));
      ("target", (Str "ocaml")) ]));
    ("feature", (jo [
      ("audit", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("actor", (Str "anonymous"));
          ("max", (Num (1000.))) ]));
        ("optspec", (jo [
          ("now", (Str "`$FUNCTION`"));
          ("sink", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "none")) ]));
      ("clienttrack", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("clientVersion", (Str "0.0.1")) ]));
        ("optspec", (jo [
          ("clientName", (Str "`$STRING`"));
          ("clientVersion", (Str "`$STRING`"));
          ("headers", (Str "`$MAP`"));
          ("idgen", (Str "`$FUNCTION`"));
          ("sessionId", (Str "`$STRING`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "none")) ]));
      ("debug", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("max", (Num (100.)));
          ("redact", (ja [
            (Str "authorization");
            (Str "cookie");
            (Str "set-cookie");
            (Str "api-key");
            (Str "apikey");
            (Str "x-api-key");
            (Str "idempotency-key") ])) ]));
        ("optspec", (jo [
          ("now", (Str "`$FUNCTION`"));
          ("onEntry", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "none")) ]));
      ("idempotency", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("header", (Str "Idempotency-Key"));
          ("methods", (ja [
            (Str "POST");
            (Str "PUT");
            (Str "PATCH");
            (Str "DELETE") ]));
          ("ops", (ja [
            (Str "create");
            (Str "update");
            (Str "remove") ])) ]));
        ("optspec", (jo [
          ("keygen", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "none")) ]));
      ("log", (jo [
        ("options", (jo [
          ("active", (Bool true)) ]));
        ("optspec", (jo [
          ("level", (Str "`$STRING`"));
          ("logger", (Str "`$ANY`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "none")) ]));
      ("metrics", (jo [
        ("options", (jo [
          ("active", (Bool false)) ]));
        ("optspec", (jo [
          ("now", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "none")) ]));
      ("paging", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("afterVar", (Str "after"));
          ("cursorParam", (Str "cursor"));
          ("firstVar", (Str "first"));
          ("limitParam", (Str "limit"));
          ("pageParam", (Str "page"));
          ("startPage", (Num (1.))) ]));
        ("optspec", (jo [
          ("limit", (Str "`$NUMBER`"));
          ("ops", (Str "`$LIST`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "none")) ]));
      ("ratelimit", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("burst", (Num (5.)));
          ("rate", (Num (5.))) ]));
        ("optspec", (jo [
          ("now", (Str "`$FUNCTION`"));
          ("sleep", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "wrap")) ]));
      ("retry", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("factor", (Num (2.)));
          ("maxDelay", (Num (2000.)));
          ("minDelay", (Num (50.)));
          ("retries", (Num (2.)));
          ("statuses", (ja [
            (Num (408.));
            (Num (425.));
            (Num (429.));
            (Num (500.));
            (Num (502.));
            (Num (503.));
            (Num (504.)) ])) ]));
        ("optspec", (jo [
          ("jitter", (Str "`$BOOLEAN`"));
          ("sleep", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "wrap")) ]));
      ("telemetry", (jo [
        ("options", (jo [
          ("active", (Bool false)) ]));
        ("optspec", (jo [
          ("exporter", (Str "`$FUNCTION`"));
          ("headers", (Str "`$MAP`"));
          ("idgen", (Str "`$FUNCTION`"));
          ("now", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "none")) ]));
      ("test", (jo [
        ("options", (jo [
          ("active", (Bool false)) ]));
        ("optspec", (jo [
          ("entity", (Str "`$MAP`"));
          ("net", (Str "`$MAP`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "base")) ]));
      ("timeout", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("ms", (Num (30000.))) ]));
        ("optspec", (jo [
          ("clearTimer", (Str "`$FUNCTION`"));
          ("setTimer", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool false));
        ("transport", (Str "wrap")) ])) ]));
    ("options", (jo [
      ("base", (Str "https://api.payconex.net/"));
      ("auth", (jo [
        ("prefix", (Str "Basic"));
        ("basic", (Bool true)) ]));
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
        ("webhook", (empty_map ())) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("recordId", (Str "record_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "subscriptions")) ]);
                  (jo [
                    ("var", (Str "subscription_id")) ]);
                  (jo [
                    ("lit", (Str "records")) ]);
                  (jo [
                    ("var", (Str "record_id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "record_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}");
                  (Str "records");
                  (Str "{record_id}") ])) ]);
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
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "subscriptions")) ]);
                  (jo [
                    ("var", (Str "subscription_id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}") ])) ]) ])) ])) ]));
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
            ("short", (Str "Whether the schedule is enabled or disabled"));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("format", (Str "date"));
            ("name", (Str "periodDate"));
            ("short", (Str "The date that should be used for calculating when a token should be sent to card_sync"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "periodId"));
            ("req", (Bool true));
            ("short", (Str "How often a specified action should happen."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "responseFormat"));
            ("short", (Str "The formats that an Account Updater schedule can be created with, and that the values can be returned in."));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "payconex")) ]);
                  (jo [
                    ("lit", (Str "subscribe")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("enabled", (Str "`reqdata.enabled`"));
                    ("periodDate", (Str "`reqdata.period_date`"));
                    ("periodId", (Str "`reqdata.period_id`"));
                    ("responseFormat", (Str "`reqdata.response_format`"));
                    ("tokens", (Str "`reqdata.token`")) ]));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "payconex");
                  (Str "subscribe") ])) ]) ])) ])) ]));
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
            ("format", (Str "date-time"));
            ("name", (Str "createdAt"));
            ("req", (Bool true));
            ("short", (Str "When this record was created"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("op", (jo [
              ("list", (jo [
                ("req", (Bool true));
                ("type", (Str "`$BOOLEAN`")) ])) ]));
            ("short", (Str "Whether the schedule is enabled or disabled"));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("name", (Str "expiry"));
            ("short", (Str "The card expiration of the record"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("format", (Str "uuid"));
            ("name", (Str "id"));
            ("readOnly", (Bool true));
            ("req", (Bool true));
            ("short", (Str "The ID of this record"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "mostRecentUpdate"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("format", (Str "date"));
            ("name", (Str "periodDate"));
            ("short", (Str "The date that should be used for calculating when a token should be sent to card_sync"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "periodId"));
            ("req", (Bool true));
            ("short", (Str "How often a specified action should happen."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "responseFormat"));
            ("short", (Str "The formats that an Account Updater schedule can be created with, and that the values can be returned in."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "token"));
            ("req", (Bool true));
            ("short", (Str "The token that can be used to fetch the real PAN to be updated"));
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
            ("short", (Str "The formats that an Account Updater schedule can be created with, and that the values can be returned in."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("format", (Str "date-time"));
            ("name", (Str "updatedAt"));
            ("req", (Bool true));
            ("short", (Str "When this record was updated"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "pan")) ]);
                  (jo [
                    ("lit", (Str "subscribe")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("cards", (Str "`reqdata.card`"));
                    ("enabled", (Str "`reqdata.enabled`"));
                    ("periodDate", (Str "`reqdata.period_date`"));
                    ("periodId", (Str "`reqdata.period_id`"));
                    ("responseFormat", (Str "`reqdata.response_format`")) ]));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "pan");
                  (Str "subscribe") ])) ]);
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "shieldconex")) ]);
                  (jo [
                    ("lit", (Str "subscribe")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("enabled", (Str "`reqdata.enabled`"));
                    ("periodDate", (Str "`reqdata.period_date`"));
                    ("periodId", (Str "`reqdata.period_id`"));
                    ("responseFormat", (Str "`reqdata.response_format`"));
                    ("tokens", (Str "`reqdata.token`")) ]));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "shieldconex");
                  (Str "subscribe") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("scheduleId", (Str "schedule_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "schedules")) ]);
                  (jo [
                    ("var", (Str "schedule_id")) ]);
                  (jo [
                    ("lit", (Str "results")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "schedule_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body.records`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "schedules");
                  (Str "{schedule_id}");
                  (Str "results") ])) ]) ])) ])) ]));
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
            ("format", (Str "date-time"));
            ("name", (Str "createdAt"));
            ("short", (Str "When this schedule was created"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("short", (Str "Whether this schedule is enabled or not"));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("name", (Str "id"));
            ("short", (Str "The ID of the schedule"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("format", (Str "date"));
            ("name", (Str "periodDate"));
            ("short", (Str "The date that should be used to calculate when a schedule should run"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "periodId"));
            ("short", (Str "How often a specified action should happen."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "records"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "responseFormat"));
            ("short", (Str "The formats that an Account Updater schedule can be created with, and that the values can be returned in."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "templateRef"));
            ("short", (Str "The ShieldConex template reference"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("format", (Str "date-time"));
            ("name", (Str "updatedAt"));
            ("short", (Str "When this record was last updated"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "subscriptions")) ]);
                  (jo [
                    ("var", (Str "subscription_id")) ]);
                  (jo [
                    ("lit", (Str "pan")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}");
                  (Str "pan") ])) ]);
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
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "subscriptions")) ]);
                  (jo [
                    ("var", (Str "subscription_id")) ]);
                  (jo [
                    ("lit", (Str "payconex")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}");
                  (Str "payconex") ])) ]);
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
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "subscriptions")) ]);
                  (jo [
                    ("var", (Str "subscription_id")) ]);
                  (jo [
                    ("lit", (Str "shieldconex")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}");
                  (Str "shieldconex") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "subscriptions")) ]);
                  (jo [
                    ("var", (Str "subscription_id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "subscriptions")) ]);
                  (jo [
                    ("var", (Str "subscription_id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "subscription_id") ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("enabled", (Str "`reqdata.enabled`"));
                    ("periodDate", (Str "`reqdata.period_date`"));
                    ("periodId", (Str "`reqdata.period_id`"));
                    ("responseFormat", (Str "`reqdata.response_format`")) ]));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}") ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account");
              (Str "subscription") ]) ])) ])) ]));
      ("account_updater_update", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "accountUpdaterScheduleRecordId"));
            ("short", (Str "The Account Updater Schedule record associated with this update"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "format"));
            ("short", (Str "The formats that an Account Updater schedule can be created with, and that the values can be returned in."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("short", (Str "The ID of this specific update"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "newExpiry"));
            ("short", (Str "The new expiry that was fetched from the Account Updater"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "newToken"));
            ("short", (Str "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "oldExpiry"));
            ("short", (Str "The old expiry from before the update happened"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "oldToken"));
            ("short", (Str "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "recurringSchedules"));
            ("short", (Str "The list of PayConex recurring schedules associated with this update"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "status"));
            ("short", (Str "The status that was returned for a specific update request from the AccountUpdater Service."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "updateId"));
            ("short", (Str "The ID linking updates together"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("format", (Str "date-time"));
            ("name", (Str "updatedAt"));
            ("short", (Str "The time that the record was updated at"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("updateId", (Str "id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "updates")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "updates");
                  (Str "{id}") ])) ]) ])) ])) ]));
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
            ("short", (Str "Indicates if the key is enabled."));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("format", (Str "date-time"));
            ("name", (Str "expiresAt"));
            ("short", (Str "Timestamp at which point this API Key will expire."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "expiresIn"));
            ("short", (Str "How long this key should live for."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("short", (Str "The ID of this APIKey"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "label"));
            ("op", (jo [
              ("create", (jo [
                ("req", (Bool true));
                ("type", (Str "`$STRING`")) ])) ]));
            ("short", (Str "A word or short phrase that describes an API Key."));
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
            ("short", (Str "Secret Key."));
            ("type", (Str "`$STRING`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "api-keys")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("accounts", (Str "`reqdata.account`"));
                    ("enabled", (Str "`reqdata.enabled`"));
                    ("expiresAt", (Str "`reqdata.expires_at`"));
                    ("expiresIn", (Str "`reqdata.expires_in`"));
                    ("label", (Str "`reqdata.label`"));
                    ("methods", (Str "`reqdata.method`"));
                    ("scopes", (Str "`reqdata.scope`")) ]));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "api-keys")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "limit");
                    (Str "page");
                    (Str "query") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "api-keys")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys");
                  (Str "{id}") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "api-keys")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys");
                  (Str "{id}") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "api-keys")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("accounts", (Str "`reqdata.account`"));
                    ("enabled", (Str "`reqdata.enabled`"));
                    ("expiresAt", (Str "`reqdata.expires_at`"));
                    ("expiresIn", (Str "`reqdata.expires_in`"));
                    ("label", (Str "`reqdata.label`"));
                    ("methods", (Str "`reqdata.method`"));
                    ("scopes", (Str "`reqdata.scope`")) ]));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys");
                  (Str "{id}") ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("apple_pay_merchant_detail", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "domains"));
            ("req", (Bool true));
            ("short", (Str "The list of domains registered with ApplePay"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "merchantUrl"));
            ("op", (jo [
              ("create", (jo [
                ("type", (Str "`$STRING`")) ])) ]));
            ("req", (Bool true));
            ("short", (Str "The Merchant URL"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "partnerMerchantName"));
            ("short", (Str "The display name of the merchant"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "payconexAccountId"));
            ("req", (Bool true));
            ("short", (Str "The Account ID of the account that made the request"));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "applePay")) ]);
                  (jo [
                    ("lit", (Str "enrollment")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "applePay");
                  (Str "enrollment") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "applePay")) ]);
                  (jo [
                    ("lit", (Str "enrollment")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body.domains`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "applePay");
                  (Str "enrollment") ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("apple_pay_session", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "displayName"));
            ("short", (Str "The name that will be printed on the button"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "display_name"));
            ("short", (Str "The name to be displayed on the payment sheet"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "domainName"));
            ("short", (Str "The domain that requested the payment session"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "epochTimestamp"));
            ("short", (Str "The timestamp for when the session was requested"));
            ("type", (Str "`$INTEGER`")) ]);
          (jo [
            ("name", (Str "expiresAt"));
            ("short", (Str "When the session expires"));
            ("type", (Str "`$INTEGER`")) ]);
          (jo [
            ("name", (Str "merchantIdentifier"));
            ("short", (Str "The Base64 representation of the merhchant identifier"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "merchantSessionIdentifier"));
            ("short", (Str "The identifier for the current session"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "nonce"));
            ("short", (Str "A unique nonce"));
            ("type", (Str "`$INTEGER`")) ]);
          (jo [
            ("name", (Str "operationalAnalyticsIdentifier"));
            ("short", (Str "Identifier for Apple Analytics"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "referrer"));
            ("req", (Bool true));
            ("short", (Str "The domain that the button will be loaded on"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "retries"));
            ("short", (Str "The number of retries"));
            ("type", (Str "`$INTEGER`")) ]);
          (jo [
            ("name", (Str "signature"));
            ("short", (Str "The signature returned by Apple"));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "applePay")) ]);
                  (jo [
                    ("lit", (Str "session")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "applePay");
                  (Str "session") ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("dynamic_descriptor", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "city"));
            ("short", (Str "City for the dynamic descriptor"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "descriptor"));
            ("short", (Str "Descriptor content"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("readOnly", (Bool true));
            ("short", (Str "The Alphanumeric ID of the dynamic descriptor"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "name"));
            ("short", (Str "Name of the dynamic descriptor"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "state"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "dynamic_descriptors")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "dynamic_descriptors")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "limit");
                    (Str "page");
                    (Str "query") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "dynamic_descriptors")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors");
                  (Str "{id}") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "dynamic_descriptors")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors");
                  (Str "{id}") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "dynamic_descriptors")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors");
                  (Str "{id}") ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("i_frame_create_instance", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "amount"));
            ("short", (Str "The amount that the payment iFrame is for"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "currency"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "customer"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "initializeTransaction"));
            ("short", (Str "Make a tranaction init in the background"));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("name", (Str "label"));
            ("req", (Bool true));
            ("short", (Str "A word or short phrase that describes the iframe instance."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "language"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "reference"));
            ("short", (Str "Merchant reference."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "timeout"));
            ("short", (Str "timeout in seconds"));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("iframeId", (Str "payment_iframe_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "payment-iframe")) ]);
                  (jo [
                    ("var", (Str "payment_iframe_id")) ]);
                  (jo [
                    ("lit", (Str "instance")) ]);
                  (jo [
                    ("lit", (Str "init")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "payment_iframe_id") ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("amount", (Str "`reqdata.amount`"));
                    ("currency", (Str "`reqdata.currency`"));
                    ("customer", (Str "`reqdata.customer`"));
                    ("initializeTransaction", (Str "`reqdata.initialize_transaction`"));
                    ("label", (Str "`reqdata.label`"));
                    ("language", (Str "`reqdata.language`"));
                    ("reference", (Str "`reqdata.reference`"));
                    ("timeout", (Str "`reqdata.timeout`"));
                    ("tokens", (Str "`reqdata.token`")) ]));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe");
                  (Str "{payment_iframe_id}");
                  (Str "instance");
                  (Str "init") ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account");
              (Str "payment_iframe") ]) ])) ])) ]));
      ("i_frame_instance", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "id"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("iframeId", (Str "payment_iframe_id"));
                    ("iframeInstanceId", (Str "id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "payment-iframe")) ]);
                  (jo [
                    ("var", (Str "payment_iframe_id")) ]);
                  (jo [
                    ("lit", (Str "instance")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id");
                    (Str "payment_iframe_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe");
                  (Str "{payment_iframe_id}");
                  (Str "instance");
                  (Str "{id}") ])) ]) ])) ])) ]));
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
            ("short", (Str "Only load the iframe if the parent page's domain matches one of the values."));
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
            ("short", (Str "Settings for Click to Pay"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "currency"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("format", (Str "uuid"));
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
            ("short", (Str "A word or short phrase that describes the iframe instance."));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "language"));
            ("short", (Str "The language to render the payment form in"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "timeout"));
            ("short", (Str "timeout in seconds"));
            ("type", (Str "`$NUMBER`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "payment-iframe")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("achSettings", (Str "`reqdata.ach_setting`"));
                    ("allowedParentDomains", (Str "`reqdata.allowed_parent_domain`"));
                    ("allowedPaymentMethods", (Str "`reqdata.allowed_payment_method`"));
                    ("cardSettings", (Str "`reqdata.card_setting`"));
                    ("clickToPaySettings", (Str "`reqdata.click_to_pay_setting`"));
                    ("currency", (Str "`reqdata.currency`"));
                    ("label", (Str "`reqdata.label`"));
                    ("language", (Str "`reqdata.language`"));
                    ("timeout", (Str "`reqdata.timeout`")) ]));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "payment-iframe")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("iframeId", (Str "iframe_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "payment-iframe")) ]);
                  (jo [
                    ("var", (Str "iframe_id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "iframe_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe");
                  (Str "{iframe_id}") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("iframeId", (Str "iframe_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "payment-iframe")) ]);
                  (jo [
                    ("var", (Str "iframe_id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "iframe_id") ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("achSettings", (Str "`reqdata.ach_setting`"));
                    ("allowedParentDomains", (Str "`reqdata.allowed_parent_domain`"));
                    ("allowedPaymentMethods", (Str "`reqdata.allowed_payment_method`"));
                    ("cardSettings", (Str "`reqdata.card_setting`"));
                    ("clickToPaySettings", (Str "`reqdata.click_to_pay_setting`"));
                    ("currency", (Str "`reqdata.currency`"));
                    ("label", (Str "`reqdata.label`"));
                    ("language", (Str "`reqdata.language`"));
                    ("timeout", (Str "`reqdata.timeout`")) ]));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe");
                  (Str "{iframe_id}") ])) ]) ])) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "payments")) ]);
                  (jo [
                    ("lit", (Str "init")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payments");
                  (Str "init") ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ]));
      ("list_api_key_scopes_entry", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "category"));
            ("short", (Str "Scoped category"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "description"));
            ("short", (Str "A short description for the scope"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("short", (Str "Indicates if the scope is enabled."));
            ("type", (Str "`$BOOLEAN`")) ]);
          (jo [
            ("name", (Str "level"));
            ("short", (Str "The scopes level."));
            ("type", (Str "`$INTEGER`")) ]);
          (jo [
            ("name", (Str "scope"));
            ("short", (Str "| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account…"));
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
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "api-key-scopes")) ]) ]));
                ("select", (empty_map ()));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "api-key-scopes") ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (empty_list ())) ])) ]));
      ("payment_iframe", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "id"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("iframeId", (Str "id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "payment-iframe")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe");
                  (Str "{id}") ])) ]) ])) ])) ]));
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
            ("short", (Str "Response code"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "responseMessage"));
            ("short", (Str "Response Message"));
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
            ("short", (Str "3D Secure Id"));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "3_d_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "3DS")) ]);
                  (jo [
                    ("var", (Str "3_d_id")) ]);
                  (jo [
                    ("lit", (Str "browser-authenticate")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "3_d_id");
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("browser", (Str "`reqdata.browser`"));
                    ("card", (Str "`reqdata.card`"));
                    ("customer", (Str "`reqdata.customer`"));
                    ("purchase", (Str "`reqdata.purchase`"));
                    ("shipping", (Str "`reqdata.shipping`"));
                    ("threeDSecureChallengeIndicator", (Str "`reqdata.three_d_secure_challenge_indicator`"));
                    ("trace", (Str "`reqdata.trace`")) ]));
                  ("res", (Str "`body.challenge`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "3DS");
                  (Str "{3_d_id}");
                  (Str "browser-authenticate") ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account");
              (Str "3_d") ]) ])) ])) ]));
      ("three_d_secure_browser_init", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "acsResultUrl"));
            ("short", (Str "acs result checker url"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "acsUrl"));
            ("short", (Str "acs url"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("format", (Str "number"));
            ("name", (Str "cvv"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "expiry"));
            ("req", (Bool true));
            ("short", (Str "The expiration date of the card"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("format", (Str "number"));
            ("name", (Str "pan"));
            ("req", (Bool true));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "paymentDetailsReference"));
            ("short", (Str "This is a reference to your payment details, separate to your Bluefin Payment token reference"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "serverTransactionID"));
            ("short", (Str "server transaction id"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "status"));
            ("short", (Str "3DS Internal status"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "threeDSecureData"));
            ("short", (Str "Acs method base 64 encoded url and token"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "threeDSecureId"));
            ("short", (Str "3DSecure transaction id"));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "3DS")) ]);
                  (jo [
                    ("lit", (Str "init-card-details")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("cvv", (Str "`reqdata.cvv`"));
                    ("expiry", (Str "`reqdata.expiry`"));
                    ("pan", (Str "`reqdata.pan`")) ]));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "3DS");
                  (Str "init-card-details") ])) ]) ])) ])) ]));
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
            ("short", (Str "server transaction id"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "status"));
            ("short", (Str "3DS Internal status"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "threeDSecure"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "threeDSecureId"));
            ("short", (Str "3DSecure transaction id"));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "3_d_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "3DS")) ]);
                  (jo [
                    ("var", (Str "3_d_id")) ]);
                  (jo [
                    ("lit", (Str "status")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "3_d_id");
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "3DS");
                  (Str "{3_d_id}");
                  (Str "status") ])) ]) ])) ])) ]));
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
            ("short", (Str "Details about the card used for the transaction"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "customer"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "description"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("short", (Str "Transaction id."));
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
            ("short", (Str "The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("format", (Str "date-time"));
            ("name", (Str "timestamp"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "trace"));
            ("type", (Str "`$OBJECT`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("transactionId", (Str "transaction_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "payments")) ]);
                  (jo [
                    ("var", (Str "transaction_id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "transaction_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payments");
                  (Str "{transaction_id}") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("transactionId", (Str "transaction_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "payments")) ]);
                  (jo [
                    ("var", (Str "transaction_id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "transaction_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payments");
                  (Str "{transaction_id}") ])) ]) ])) ])) ]));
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
            ("format", (Str "uuid"));
            ("name", (Str "id"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("format", (Str "url"));
            ("name", (Str "url"));
            ("req", (Bool true));
            ("short", (Str "Where we should sent a notification about updates"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "webhooks")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "webhooks")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("webhookID", (Str "id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "webhooks")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks");
                  (Str "{id}") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("webhookID", (Str "id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "webhooks")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks");
                  (Str "{id}") ])) ]) ])) ]));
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
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("webhookID", (Str "id")) ])) ]));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "account_id")) ]);
                  (jo [
                    ("lit", (Str "webhooks")) ]);
                  (jo [
                    ("var", (Str "id")) ]) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks");
                  (Str "{id}") ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "account") ]) ])) ])) ])) ])) ])

(* The plugin definitions the model selected, per feature: none - no
 * plugin-bearing feature is active in this SDK. *)
let feature_plugins (_name : string) = []

let make_feature (name : string) : feature =
  match name with
  | "audit" -> audit_feature ()
  | "clienttrack" -> clienttrack_feature ()
  | "debug" -> debug_feature ()
  | "idempotency" -> idempotency_feature ()
  | "log" -> log_feature ()
  | "metrics" -> metrics_feature ()
  | "paging" -> paging_feature ()
  | "ratelimit" -> ratelimit_feature ()
  | "retry" -> retry_feature ()
  | "telemetry" -> telemetry_feature ()
  | "test" -> test_feature ()
  | "timeout" -> timeout_feature ()
  | _ -> base_feature ()
