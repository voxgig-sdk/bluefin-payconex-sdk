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
        ("strict", (Bool true));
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
        ("strict", (Bool true));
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
            (Str "idempotency-key") ]));
          ("trace", (Bool false)) ]));
        ("optspec", (jo [
          ("now", (Str "`$FUNCTION`"));
          ("onEntry", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "none")) ]));
      ("hmac", (jo [
        ("options", (jo [
          ("active", (Bool true)) ]));
        ("optspec", (empty_map ()));
        ("strict", (Bool true));
        ("transport", (Str "sign")) ]));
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
        ("strict", (Bool true));
        ("transport", (Str "none")) ]));
      ("log", (jo [
        ("options", (jo [
          ("active", (Bool false)) ]));
        ("optspec", (jo [
          ("level", (Str "`$STRING`"));
          ("logger", (Str "`$ANY`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "none")) ]));
      ("metrics", (jo [
        ("options", (jo [
          ("active", (Bool false)) ]));
        ("optspec", (jo [
          ("now", (Str "`$FUNCTION`"));
          ("sink", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "none")) ]));
      ("paging", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("afterVar", (Str "after"));
          ("cursorParam", (Str "cursor"));
          ("firstVar", (Str "first"));
          ("limitParam", (Str "limit"));
          ("next", (Str "auto"));
          ("pageParam", (Str "page"));
          ("startPage", (Num (1.))) ]));
        ("optspec", (jo [
          ("limit", (Str "`$NUMBER`"));
          ("ops", (Str "`$LIST`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "none")) ]));
      ("ratelimit", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("rate", (Num (5.))) ]));
        ("optspec", (jo [
          ("burst", (Str "`$NUMBER`"));
          ("now", (Str "`$FUNCTION`"));
          ("sleep", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool true));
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
        ("strict", (Bool true));
        ("transport", (Str "wrap")) ]));
      ("telemetry", (jo [
        ("options", (jo [
          ("active", (Bool false)) ]));
        ("optspec", (jo [
          ("exporter", (Str "`$FUNCTION`"));
          ("headers", (Str "`$MAP`"));
          ("idgen", (Str "`$FUNCTION`"));
          ("now", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "none")) ]));
      ("test", (jo [
        ("options", (jo [
          ("active", (Bool false)) ]));
        ("optspec", (jo [
          ("binary", (Str "`$MAP`"));
          ("entity", (Str "`$MAP`"));
          ("net", (Str "`$MAP`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "base")) ]));
      ("timeout", (jo [
        ("options", (jo [
          ("active", (Bool false));
          ("ms", (Num (30000.))) ]));
        ("optspec", (jo [
          ("clearTimer", (Str "`$FUNCTION`"));
          ("now", (Str "`$FUNCTION`"));
          ("setTimer", (Str "`$FUNCTION`")) ]));
        ("strict", (Bool true));
        ("transport", (Str "wrap")) ])) ]));
    ("options", (jo [
      ("base", (Str "https://api.payconex.net/"));
      ("auth", (jo [
        ("prefix", (Str "Bearer")) ]));
      ("headers", (jo [
        ("content-type", (Str "application/json")) ]));
      ("entity", (jo [
        ("account", (empty_map ()));
        ("account_updater_schedule_with_result", (empty_map ()));
        ("account_updater_subscription_with_result", (empty_map ()));
        ("account_updater_update", (empty_map ()));
        ("api_key", (empty_map ()));
        ("api_key_scope", (empty_map ()));
        ("apple_pay_merchant_detail", (empty_map ()));
        ("apple_pay_session", (empty_map ()));
        ("dynamic_descriptor", (empty_map ()));
        ("iframe", (empty_map ()));
        ("iframe_instance", (empty_map ()));
        ("n3_d", (empty_map ()));
        ("record", (empty_map ()));
        ("subscription", (empty_map ()));
        ("three_d_secure_browser_authenticate", (empty_map ()));
        ("three_d_secure_browser_init", (empty_map ()));
        ("transaction_detail", (empty_map ()));
        ("transaction_meta", (empty_map ()));
        ("webhook", (empty_map ())) ])) ]));
    ("entity", (jo [
      ("account", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
        ("name", (Str "account"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/account-updater/pan/subscribe"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "pan")) ]);
                  (jo [
                    ("lit", (Str "subscribe")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{id}");
                  (Str "account-updater");
                  (Str "pan");
                  (Str "subscribe") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("cards", (Str "`reqdata.card`"));
                    ("enabled", (Str "`reqdata.enabled`"));
                    ("periodDate", (Str "`reqdata.period_date`"));
                    ("periodId", (Str "`reqdata.period_id`"));
                    ("responseFormat", (Str "`reqdata.response_format`")) ]));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]) ])) ]));
                ("select", (jo [
                  ("$action", (Str "account_updater_pan_subscribe"));
                  ("exist", (ja [
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]);
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/account-updater/payconex/subscribe"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "payconex")) ]);
                  (jo [
                    ("lit", (Str "subscribe")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{id}");
                  (Str "account-updater");
                  (Str "payconex");
                  (Str "subscribe") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("enabled", (Str "`reqdata.enabled`"));
                    ("periodDate", (Str "`reqdata.period_date`"));
                    ("periodId", (Str "`reqdata.period_id`"));
                    ("responseFormat", (Str "`reqdata.response_format`"));
                    ("tokens", (Str "`reqdata.token`")) ]));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]) ])) ]));
                ("select", (jo [
                  ("$action", (Str "account_updater_payconex_subscribe"));
                  ("exist", (ja [
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]);
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe"));
                ("segments", (ja [
                  (jo [
                    ("lit", (Str "api")) ]);
                  (jo [
                    ("lit", (Str "v4")) ]);
                  (jo [
                    ("lit", (Str "accounts")) ]);
                  (jo [
                    ("var", (Str "id")) ]);
                  (jo [
                    ("lit", (Str "account-updater")) ]);
                  (jo [
                    ("lit", (Str "shieldconex")) ]);
                  (jo [
                    ("lit", (Str "subscribe")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{id}");
                  (Str "account-updater");
                  (Str "shieldconex");
                  (Str "subscribe") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("enabled", (Str "`reqdata.enabled`"));
                    ("periodDate", (Str "`reqdata.period_date`"));
                    ("periodId", (Str "`reqdata.period_id`"));
                    ("responseFormat", (Str "`reqdata.response_format`"));
                    ("tokens", (Str "`reqdata.token`")) ]));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]) ])) ]));
                ("select", (jo [
                  ("$action", (Str "account_updater_shieldconex_subscribe"));
                  ("exist", (ja [
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (empty_list ())) ])) ]));
      ("account_updater_schedule_with_result", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "createdAt"));
            ("title", (Str "Created At"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("short", (Str "When this record was created"));
            ("format", (Str "date-time")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("title", (Str "Enabled"));
            ("type", (Str "`$BOOLEAN`"));
            ("req", (Bool true));
            ("short", (Str "Whether this record is enabled or not")) ]);
          (jo [
            ("name", (Str "expiry"));
            ("title", (Str "Expiry"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The card expiration of the record")) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("short", (Str "The ID of this record"));
            ("readOnly", (Bool true));
            ("format", (Str "uuid")) ]);
          (jo [
            ("name", (Str "mostRecentUpdate"));
            ("title", (Str "Most Recent Update"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "token"));
            ("title", (Str "Token"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("short", (Str "The token that can be used to fetch the real PAN to be updated")) ]);
          (jo [
            ("name", (Str "type"));
            ("title", (Str "Type"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("short", (Str "The formats that an Account Updater schedule can be created with, and that the values can be returned in.")) ]);
          (jo [
            ("name", (Str "updatedAt"));
            ("title", (Str "Updated At"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("short", (Str "When this record was updated"));
            ("format", (Str "date-time")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
        ("name", (Str "account_updater_schedule_with_result"));
        ("op", (jo [
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body.records`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "schedule_id"));
                      ("orig", (Str "scheduleId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "schedule_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("account_updater_subscription_with_result", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "account_updater_pan_updates"));
            ("title", (Str "Account Updater Pan Updates"));
            ("type", (Str "`$ARRAY`"));
            ("short", (Str "Details about the subscription to create")) ]);
          (jo [
            ("name", (Str "createdAt"));
            ("title", (Str "Created At"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "When this schedule was created"));
            ("format", (Str "date-time")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("title", (Str "Enabled"));
            ("type", (Str "`$BOOLEAN`"));
            ("short", (Str "Whether this schedule is enabled or not")) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The ID of the schedule")) ]);
          (jo [
            ("name", (Str "periodDate"));
            ("title", (Str "Period Date"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The date that should be used to calculate when a schedule should run"));
            ("format", (Str "date")) ]);
          (jo [
            ("name", (Str "periodId"));
            ("title", (Str "Period Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "How often a specified action should happen.")) ]);
          (jo [
            ("name", (Str "records"));
            ("title", (Str "Records"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "responseFormat"));
            ("title", (Str "Response Format"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The formats that an Account Updater schedule can be created with, and that the values can be returned in.")) ]);
          (jo [
            ("name", (Str "templateRef"));
            ("title", (Str "Template Ref"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The ShieldConex template reference")) ]);
          (jo [
            ("name", (Str "updatedAt"));
            ("title", (Str "Updated At"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "When this record was last updated"));
            ("format", (Str "date-time")) ]) ]));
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
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata.account_updater_pan_updates`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "subscription_id"));
                      ("orig", (Str "subscriptionId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "account_updater_pan_updates");
                    (Str "subscription_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]);
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata.account_updater_token_updates`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "subscription_id"));
                      ("orig", (Str "subscriptionId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323")) ]) ])) ]));
                ("select", (jo [
                  ("$action", (Str "payconex"));
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "account_updater_token_updates");
                    (Str "subscription_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]);
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata.account_updater_shieldconex_updates`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "subscription_id"));
                      ("orig", (Str "subscriptionId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323")) ]) ])) ]));
                ("select", (jo [
                  ("$action", (Str "shieldconex"));
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "account_updater_shieldconex_updates");
                    (Str "subscription_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account");
              (Str "$.main.kit.entity.subscription") ]) ])) ])) ]));
      ("account_updater_update", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "accountUpdaterScheduleRecordId"));
            ("title", (Str "Account Updater Schedule Record Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The Account Updater Schedule record associated with this update")) ]);
          (jo [
            ("name", (Str "format"));
            ("title", (Str "Format"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The formats that an Account Updater schedule can be created with, and that the values can be returned in.")) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The ID of this specific update")) ]);
          (jo [
            ("name", (Str "newExpiry"));
            ("title", (Str "New Expiry"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The new expiry that was fetched from the Account Updater")) ]);
          (jo [
            ("name", (Str "newToken"));
            ("title", (Str "New Token"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)")) ]);
          (jo [
            ("name", (Str "oldExpiry"));
            ("title", (Str "Old Expiry"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The old expiry from before the update happened")) ]);
          (jo [
            ("name", (Str "oldToken"));
            ("title", (Str "Old Token"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)")) ]);
          (jo [
            ("name", (Str "recurringSchedules"));
            ("title", (Str "Recurring Schedules"));
            ("type", (Str "`$ARRAY`"));
            ("short", (Str "The list of PayConex recurring schedules associated with this update")) ]);
          (jo [
            ("name", (Str "status"));
            ("title", (Str "Status"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The status that was returned for a specific update request from the AccountUpdater Service.")) ]);
          (jo [
            ("name", (Str "updateId"));
            ("title", (Str "Update Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The ID linking updates together")) ]);
          (jo [
            ("name", (Str "updatedAt"));
            ("title", (Str "Updated At"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The time that the record was updated at"));
            ("format", (Str "date-time")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
        ("name", (Str "account_updater_update"));
        ("op", (jo [
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/updates/{updateId}"));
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
                    ("var", (Str "update_id")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "updates");
                  (Str "{update_id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("updateId", (Str "update_id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "update_id"));
                      ("orig", (Str "updateId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "update_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("api_key", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "accounts"));
            ("title", (Str "Accounts"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("title", (Str "Enabled"));
            ("type", (Str "`$BOOLEAN`"));
            ("short", (Str "Indicates if the key is enabled.")) ]);
          (jo [
            ("name", (Str "expiresAt"));
            ("title", (Str "Expires At"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "Timestamp at which point this API Key will expire."));
            ("format", (Str "date-time")) ]);
          (jo [
            ("name", (Str "expiresIn"));
            ("title", (Str "Expires In"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "How long this key should live for.")) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The ID of this APIKey")) ]);
          (jo [
            ("name", (Str "label"));
            ("title", (Str "Label"));
            ("type", (Str "`$STRING`"));
            ("op", (jo [
              ("create", (jo [
                ("req", (Bool true));
                ("type", (Str "`$STRING`")) ])) ]));
            ("short", (Str "A word or short phrase that describes an API Key.")) ]);
          (jo [
            ("name", (Str "methods"));
            ("title", (Str "Methods"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "scopes"));
            ("title", (Str "Scopes"));
            ("type", (Str "`$ARRAY`"));
            ("op", (jo [
              ("create", (jo [
                ("req", (Bool true));
                ("type", (Str "`$ARRAY`")) ])) ])) ]);
          (jo [
            ("name", (Str "secret"));
            ("title", (Str "Secret"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "Secret Key.")) ]) ]));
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
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/api-keys"));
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
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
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
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/api-keys"));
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
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "api-keys") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (180000027666.))) ]) ]));
                  ("query", (ja [
                    (jo [
                      ("name", (Str "limit"));
                      ("orig", (Str "limit"));
                      ("type", (Str "`$INTEGER`"));
                      ("kind", (Str "query"));
                      ("example", (Num (25.))) ]);
                    (jo [
                      ("name", (Str "page"));
                      ("orig", (Str "page"));
                      ("type", (Str "`$INTEGER`"));
                      ("kind", (Str "query"));
                      ("example", (Num (5.))) ]);
                    (jo [
                      ("name", (Str "query"));
                      ("orig", (Str "query"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "query"));
                      ("example", (Str "words to search")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/api-keys/{resourceId}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (180000027666.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "resourceId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "api_d193148ac2624de7b43a191682a8822f")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{accountId}/api-keys/{resourceId}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (180000027666.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "resourceId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "api_d193148ac2624de7b43a191682a8822f")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified")) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{accountId}/api-keys/{resourceId}"));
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
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (180000027666.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "resourceId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "api_d193148ac2624de7b43a191682a8822f")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("api_key_scope", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "category"));
            ("title", (Str "Category"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "Scoped category")) ]);
          (jo [
            ("name", (Str "description"));
            ("title", (Str "Description"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "A short description for the scope")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("title", (Str "Enabled"));
            ("type", (Str "`$BOOLEAN`"));
            ("short", (Str "Indicates if the scope is enabled.")) ]);
          (jo [
            ("name", (Str "level"));
            ("title", (Str "Level"));
            ("type", (Str "`$INTEGER`"));
            ("short", (Str "The scopes level.")) ]);
          (jo [
            ("name", (Str "scope"));
            ("title", (Str "Scope"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an…")) ]) ]));
        ("name", (Str "api_key_scope"));
        ("op", (jo [
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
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
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "api-key-scopes") ]));
                ("rename", (empty_map ()));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (empty_map ()));
                ("select", (empty_map ()));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (empty_list ())) ])) ]));
      ("apple_pay_merchant_detail", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "domains"));
            ("title", (Str "Domains"));
            ("type", (Str "`$ARRAY`"));
            ("req", (Bool true));
            ("short", (Str "The list of domains registered with ApplePay")) ]);
          (jo [
            ("name", (Str "merchantUrl"));
            ("title", (Str "Merchant Url"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("op", (jo [
              ("create", (jo [
                ("type", (Str "`$STRING`")) ])) ]));
            ("short", (Str "The Merchant URL")) ]);
          (jo [
            ("name", (Str "partnerMerchantName"));
            ("title", (Str "Partner Merchant Name"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The display name of the merchant")) ]);
          (jo [
            ("name", (Str "payconexAccountId"));
            ("title", (Str "Payconex Account Id"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("short", (Str "The Account ID of the account that made the request")) ]) ]));
        ("name", (Str "apple_pay_merchant_detail"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/applePay/enrollment"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$INTEGER`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/applePay/enrollment"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$INTEGER`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("apple_pay_session", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "displayName"));
            ("title", (Str "Display Name"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The name that will be printed on the button")) ]);
          (jo [
            ("name", (Str "display_name"));
            ("title", (Str "Display Name"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The name to be displayed on the payment sheet")) ]);
          (jo [
            ("name", (Str "domainName"));
            ("title", (Str "Domain Name"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The domain that requested the payment session")) ]);
          (jo [
            ("name", (Str "epochTimestamp"));
            ("title", (Str "Epoch Timestamp"));
            ("type", (Str "`$INTEGER`"));
            ("short", (Str "The timestamp for when the session was requested")) ]);
          (jo [
            ("name", (Str "expiresAt"));
            ("title", (Str "Expires At"));
            ("type", (Str "`$INTEGER`"));
            ("short", (Str "When the session expires")) ]);
          (jo [
            ("name", (Str "merchantIdentifier"));
            ("title", (Str "Merchant Identifier"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The Base64 representation of the merhchant identifier")) ]);
          (jo [
            ("name", (Str "merchantSessionIdentifier"));
            ("title", (Str "Merchant Session Identifier"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The identifier for the current session")) ]);
          (jo [
            ("name", (Str "nonce"));
            ("title", (Str "Nonce"));
            ("type", (Str "`$INTEGER`"));
            ("short", (Str "A unique nonce")) ]);
          (jo [
            ("name", (Str "operationalAnalyticsIdentifier"));
            ("title", (Str "Operational Analytics Identifier"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "Identifier for Apple Analytics")) ]);
          (jo [
            ("name", (Str "referrer"));
            ("title", (Str "Referrer"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("short", (Str "The domain that the button will be loaded on")) ]);
          (jo [
            ("name", (Str "retries"));
            ("title", (Str "Retries"));
            ("type", (Str "`$INTEGER`"));
            ("short", (Str "The number of retries")) ]);
          (jo [
            ("name", (Str "signature"));
            ("title", (Str "Signature"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The signature returned by Apple")) ]) ]));
        ("name", (Str "apple_pay_session"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/applePay/session"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$INTEGER`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true)) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("dynamic_descriptor", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "city"));
            ("title", (Str "City"));
            ("type", (Str "`$STRING`"));
            ("op", (jo [
              ("create", (jo [
                ("req", (Bool true));
                ("type", (Str "`$STRING`")) ])) ]));
            ("short", (Str "City for the dynamic descriptor")) ]);
          (jo [
            ("name", (Str "descriptor"));
            ("title", (Str "Descriptor"));
            ("type", (Str "`$STRING`"));
            ("op", (jo [
              ("create", (jo [
                ("req", (Bool true));
                ("type", (Str "`$STRING`")) ])) ]));
            ("short", (Str "Descriptor content")) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The Alphanumeric ID of the dynamic descriptor"));
            ("readOnly", (Bool true)) ]);
          (jo [
            ("name", (Str "name"));
            ("title", (Str "Name"));
            ("type", (Str "`$STRING`"));
            ("op", (jo [
              ("create", (jo [
                ("req", (Bool true));
                ("type", (Str "`$STRING`")) ])) ]));
            ("short", (Str "Name of the dynamic descriptor")) ]);
          (jo [
            ("name", (Str "state"));
            ("title", (Str "State"));
            ("type", (Str "`$STRING`"));
            ("op", (jo [
              ("create", (jo [
                ("req", (Bool true));
                ("type", (Str "`$STRING`")) ])) ])) ]) ]));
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
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/dynamic_descriptors"));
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
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (180000027666.))) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/dynamic_descriptors"));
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
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "dynamic_descriptors") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (180000027666.))) ]) ]));
                  ("query", (ja [
                    (jo [
                      ("name", (Str "limit"));
                      ("orig", (Str "limit"));
                      ("type", (Str "`$INTEGER`"));
                      ("kind", (Str "query"));
                      ("example", (Num (25.))) ]);
                    (jo [
                      ("name", (Str "page"));
                      ("orig", (Str "page"));
                      ("type", (Str "`$INTEGER`"));
                      ("kind", (Str "query"));
                      ("example", (Num (5.))) ]);
                    (jo [
                      ("name", (Str "query"));
                      ("orig", (Str "query"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "query"));
                      ("example", (Str "words to search")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (180000027666.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "ddesc_1669911404412ae74cd5eef8f463495d6b")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (180000027666.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "ddesc_1669911404412ae74cd5eef8f463495d6b")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified")) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (180000027666.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "id"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "ddesc_1669911404412ae74cd5eef8f463495d6b")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("iframe", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "achSettings"));
            ("title", (Str "Ach Settings"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "allowedParentDomains"));
            ("title", (Str "Allowed Parent Domains"));
            ("type", (Str "`$ARRAY`"));
            ("req", (Bool true));
            ("op", (jo [
              ("list", (jo [
                ("type", (Str "`$ARRAY`")) ]));
              ("update", (jo [
                ("type", (Str "`$ARRAY`")) ])) ]));
            ("short", (Str "Only load the iframe if the parent page's domain matches one of the values.")) ]);
          (jo [
            ("name", (Str "allowedPaymentMethods"));
            ("title", (Str "Allowed Payment Methods"));
            ("type", (Str "`$ARRAY`"));
            ("req", (Bool true));
            ("op", (jo [
              ("list", (jo [
                ("type", (Str "`$ARRAY`")) ]));
              ("update", (jo [
                ("type", (Str "`$ARRAY`")) ])) ])) ]);
          (jo [
            ("name", (Str "cardSettings"));
            ("title", (Str "Card Settings"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "clickToPaySettings"));
            ("title", (Str "Click To Pay Settings"));
            ("type", (Str "`$OBJECT`"));
            ("short", (Str "Settings for Click to Pay")) ]);
          (jo [
            ("name", (Str "currency"));
            ("title", (Str "Currency"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`"));
            ("format", (Str "uuid")) ]);
          (jo [
            ("name", (Str "label"));
            ("title", (Str "Label"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("op", (jo [
              ("list", (jo [
                ("type", (Str "`$STRING`")) ]));
              ("update", (jo [
                ("type", (Str "`$STRING`")) ])) ]));
            ("short", (Str "A word or short phrase that describes the iframe instance.")) ]);
          (jo [
            ("name", (Str "language"));
            ("title", (Str "Language"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The language to render the payment form in")) ]);
          (jo [
            ("name", (Str "timeout"));
            ("title", (Str "Timeout"));
            ("type", (Str "`$NUMBER`"));
            ("short", (Str "timeout in seconds")) ]) ]));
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
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe"));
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
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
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
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe"));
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
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "payment-iframe") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "iframe_id"));
                      ("orig", (Str "iframeId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "ifr_d193148ac2624de7b43a191682a8822f")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "iframe_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "iframe_id"));
                      ("orig", (Str "iframeId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "ifr_d193148ac2624de7b43a191682a8822f")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "iframe_id") ])) ]));
                ("credential", (Str "unspecified")) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}"));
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
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "iframe_id"));
                      ("orig", (Str "iframeId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "ifr_d193148ac2624de7b43a191682a8822f")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "iframe_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]);
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("iframe_instance", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "amount"));
            ("title", (Str "Amount"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The amount that the payment iFrame is for")) ]);
          (jo [
            ("name", (Str "currency"));
            ("title", (Str "Currency"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "customer"));
            ("title", (Str "Customer"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "initializeTransaction"));
            ("title", (Str "Initialize Transaction"));
            ("type", (Str "`$BOOLEAN`"));
            ("short", (Str "Make a tranaction init in the background")) ]);
          (jo [
            ("name", (Str "label"));
            ("title", (Str "Label"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("short", (Str "A word or short phrase that describes the iframe instance.")) ]);
          (jo [
            ("name", (Str "language"));
            ("title", (Str "Language"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "reference"));
            ("title", (Str "Reference"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "Merchant reference.")) ]);
          (jo [
            ("name", (Str "timeout"));
            ("title", (Str "Timeout"));
            ("type", (Str "`$NUMBER`"));
            ("short", (Str "timeout in seconds")) ]);
          (jo [
            ("name", (Str "tokens"));
            ("title", (Str "Tokens"));
            ("type", (Str "`$ARRAY`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
        ("name", (Str "iframe_instance"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init"));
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
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "payment_iframe_id"));
                      ("orig", (Str "iframeId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "payment_iframe_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "iframeInstanceId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9")) ]);
                    (jo [
                      ("name", (Str "payment_iframe_id"));
                      ("orig", (Str "iframeId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id");
                    (Str "payment_iframe_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("n3_d", (jo [
        ("fields", (empty_list ()));
        ("name", (Str "n3_d"));
        ("op", (jo [
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/3DS/{resourceId}/status"));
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
                    ("var", (Str "resource_id")) ]);
                  (jo [
                    ("lit", (Str "status")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "3DS");
                  (Str "{resource_id}");
                  (Str "status") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "resource_id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]);
                    (jo [
                      ("name", (Str "resource_id"));
                      ("orig", (Str "resourceId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "tds_23d0e53de3c64e94887116da65abc8ce")) ]) ])) ]));
                ("select", (jo [
                  ("$action", (Str "status"));
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "resource_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("record", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
        ("name", (Str "record"));
        ("op", (jo [
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}"));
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
                    ("var", (Str "id")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{subscription_id}");
                  (Str "records");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("recordId", (Str "id"));
                    ("subscriptionId", (Str "subscription_id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "recordId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "subscription_id"));
                      ("orig", (Str "subscriptionId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id");
                    (Str "subscription_id") ])) ]));
                ("credential", (Str "unspecified")) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account");
              (Str "$.main.kit.entity.subscription") ]) ])) ])) ]));
      ("subscription", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "createdAt"));
            ("title", (Str "Created At"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "When this schedule was created"));
            ("format", (Str "date-time")) ]);
          (jo [
            ("name", (Str "enabled"));
            ("title", (Str "Enabled"));
            ("type", (Str "`$BOOLEAN`"));
            ("short", (Str "Whether this schedule is enabled or not")) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The ID of the schedule")) ]);
          (jo [
            ("name", (Str "periodDate"));
            ("title", (Str "Period Date"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The date that should be used to calculate when a schedule should run"));
            ("format", (Str "date")) ]);
          (jo [
            ("name", (Str "periodId"));
            ("title", (Str "Period Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "How often a specified action should happen.")) ]);
          (jo [
            ("name", (Str "records"));
            ("title", (Str "Records"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "responseFormat"));
            ("title", (Str "Response Format"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The formats that an Account Updater schedule can be created with, and that the values can be returned in.")) ]);
          (jo [
            ("name", (Str "templateRef"));
            ("title", (Str "Template Ref"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "The ShieldConex template reference")) ]);
          (jo [
            ("name", (Str "updatedAt"));
            ("title", (Str "Updated At"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "When this record was last updated"));
            ("format", (Str "date-time")) ]) ]));
        ("id", (jo [
          ("field", (Str "id"));
          ("name", (Str "id")) ]));
        ("name", (Str "subscription"));
        ("op", (jo [
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}"));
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
                    ("var", (Str "id")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "subscriptionId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}"));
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
                    ("var", (Str "id")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "subscriptionId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified")) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}"));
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
                    ("var", (Str "id")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "account-updater");
                  (Str "subscriptions");
                  (Str "{id}") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("account", (Str "account_id"));
                    ("subscriptionId", (Str "id")) ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("enabled", (Str "`reqdata.enabled`"));
                    ("periodDate", (Str "`reqdata.period_date`"));
                    ("periodId", (Str "`reqdata.period_id`"));
                    ("responseFormat", (Str "`reqdata.response_format`")) ]));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "account"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "subscriptionId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "css_42ffe2fd59e74d719970f1c966430323")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("three_d_secure_browser_authenticate", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "browser"));
            ("title", (Str "Browser"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "card"));
            ("title", (Str "Card"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "challenge"));
            ("title", (Str "Challenge"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "customer"));
            ("title", (Str "Customer"));
            ("type", (ja [
              (Str "`$ONE`");
              (ja [
                (Str "`$OBJECT`");
                (Str "`$NULL`") ]) ])) ]);
          (jo [
            ("name", (Str "purchase"));
            ("title", (Str "Purchase"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "serverTransactionID"));
            ("title", (Str "Server Transaction Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "server transaction id")) ]);
          (jo [
            ("name", (Str "shipping"));
            ("title", (Str "Shipping"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "status"));
            ("title", (Str "Status"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "3DS Internal status")) ]);
          (jo [
            ("name", (Str "threeDSecureChallengeIndicator"));
            ("title", (Str "Three D Secure Challenge Indicator"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "threeDSecureId"));
            ("title", (Str "Three D Secure Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "3DSecure transaction id")) ]);
          (jo [
            ("name", (Str "trace"));
            ("title", (Str "Trace"));
            ("type", (Str "`$OBJECT`")) ]) ]));
        ("name", (Str "three_d_secure_browser_authenticate"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate"));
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
                    ("var", (Str "resource_id")) ]);
                  (jo [
                    ("lit", (Str "browser-authenticate")) ]) ]));
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "3DS");
                  (Str "{resource_id}");
                  (Str "browser-authenticate") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id"));
                    ("resourceId", (Str "resource_id")) ])) ]));
                ("transform", (jo [
                  ("req", (jo [
                    ("browser", (Str "`reqdata.browser`"));
                    ("card", (Str "`reqdata.card`"));
                    ("customer", (Str "`reqdata.customer`"));
                    ("purchase", (Str "`reqdata.purchase`"));
                    ("shipping", (Str "`reqdata.shipping`"));
                    ("threeDSecureChallengeIndicator", (Str "`reqdata.three_d_secure_challenge_indicator`"));
                    ("trace", (Str "`reqdata.trace`")) ]));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]);
                    (jo [
                      ("name", (Str "resource_id"));
                      ("orig", (Str "resourceId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "tds_23d0e53de3c64e94887116da65abc8ce")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "resource_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("three_d_secure_browser_init", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "acsResultUrl"));
            ("title", (Str "Acs Result Url"));
            ("type", (ja [
              (Str "`$ONE`");
              (ja [
                (Str "`$STRING`");
                (Str "`$NULL`") ]) ]));
            ("short", (Str "acs result checker url")) ]);
          (jo [
            ("name", (Str "acsUrl"));
            ("title", (Str "Acs Url"));
            ("type", (ja [
              (Str "`$ONE`");
              (ja [
                (Str "`$STRING`");
                (Str "`$NULL`") ]) ]));
            ("short", (Str "acs url")) ]);
          (jo [
            ("name", (Str "cvv"));
            ("title", (Str "Cvv"));
            ("type", (Str "`$STRING`"));
            ("format", (Str "number")) ]);
          (jo [
            ("name", (Str "expiry"));
            ("title", (Str "Expiry"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("short", (Str "The expiration date of the card")) ]);
          (jo [
            ("name", (Str "pan"));
            ("title", (Str "Pan"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("format", (Str "number")) ]);
          (jo [
            ("name", (Str "paymentDetailsReference"));
            ("title", (Str "Payment Details Reference"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "This is a reference to your payment details, separate to your Bluefin Payment token reference")) ]);
          (jo [
            ("name", (Str "serverTransactionID"));
            ("title", (Str "Server Transaction Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "server transaction id")) ]);
          (jo [
            ("name", (Str "status"));
            ("title", (Str "Status"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "3DS Internal status")) ]);
          (jo [
            ("name", (Str "threeDSecureData"));
            ("title", (Str "Three D Secure Data"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "Acs method base 64 encoded url and token")) ]);
          (jo [
            ("name", (Str "threeDSecureId"));
            ("title", (Str "Three D Secure Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "3DSecure transaction id")) ]) ]));
        ("name", (Str "three_d_secure_browser_init"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/3DS/init-card-details"));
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
                ("transform", (jo [
                  ("req", (jo [
                    ("cvv", (Str "`reqdata.cvv`"));
                    ("expiry", (Str "`reqdata.expiry`"));
                    ("pan", (Str "`reqdata.pan`")) ]));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("transaction_detail", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "amounts"));
            ("title", (Str "Amounts"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "auth"));
            ("title", (Str "Auth"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "card"));
            ("title", (Str "Card"));
            ("type", (Str "`$OBJECT`"));
            ("short", (Str "Details about the card used for the transaction")) ]);
          (jo [
            ("name", (Str "customer"));
            ("title", (Str "Customer"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "description"));
            ("title", (Str "Description"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`"));
            ("short", (Str "Transaction id.")) ]);
          (jo [
            ("name", (Str "items"));
            ("title", (Str "Items"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "level2"));
            ("title", (Str "Level2"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "level3"));
            ("title", (Str "Level3"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "overrides"));
            ("title", (Str "Overrides"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "shippingAddress"));
            ("title", (Str "Shipping Address"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "status"));
            ("title", (Str "Status"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("short", (Str "The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???")) ]);
          (jo [
            ("name", (Str "timestamp"));
            ("title", (Str "Timestamp"));
            ("type", (Str "`$STRING`"));
            ("format", (Str "date-time")) ]);
          (jo [
            ("name", (Str "trace"));
            ("title", (Str "Trace"));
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
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payments/{transactionId}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]);
                    (jo [
                      ("name", (Str "transaction_id"));
                      ("orig", (Str "transactionId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (1861.))) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "transaction_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payments/{transactionId}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]);
                    (jo [
                      ("name", (Str "transaction_id"));
                      ("orig", (Str "transactionId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (1861.))) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "transaction_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("transaction_meta", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "customer"));
            ("title", (Str "Customer"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "description"));
            ("title", (Str "Description"));
            ("type", (Str "`$STRING`")) ]);
          (jo [
            ("name", (Str "items"));
            ("title", (Str "Items"));
            ("type", (Str "`$ARRAY`")) ]);
          (jo [
            ("name", (Str "level2"));
            ("title", (Str "Level2"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "level3"));
            ("title", (Str "Level3"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "shippingAddress"));
            ("title", (Str "Shipping Address"));
            ("type", (Str "`$OBJECT`")) ]);
          (jo [
            ("name", (Str "trace"));
            ("title", (Str "Trace"));
            ("type", (Str "`$OBJECT`")) ]) ]));
        ("name", (Str "transaction_meta"));
        ("op", (jo [
          ("create", (jo [
            ("input", (Str "data"));
            ("name", (Str "create"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/payments/init"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ]));
      ("webhook", (jo [
        ("fields", (ja [
          (jo [
            ("name", (Str "event"));
            ("title", (Str "Event"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true)) ]);
          (jo [
            ("name", (Str "id"));
            ("title", (Str "Id"));
            ("type", (Str "`$STRING`"));
            ("format", (Str "uuid")) ]);
          (jo [
            ("name", (Str "url"));
            ("title", (Str "Url"));
            ("type", (Str "`$STRING`"));
            ("req", (Bool true));
            ("short", (Str "Where we should sent a notification about updates"));
            ("format", (Str "url")) ]) ]));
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
                ("kind", (Str "http"));
                ("method", (Str "POST"));
                ("orig", (Str "/api/v4/accounts/{accountId}/webhooks"));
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
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("list", (jo [
            ("input", (Str "data"));
            ("name", (Str "list"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/webhooks"));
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
                ("parts", (ja [
                  (Str "api");
                  (Str "v4");
                  (Str "accounts");
                  (Str "{account_id}");
                  (Str "webhooks") ]));
                ("rename", (jo [
                  ("param", (jo [
                    ("accountId", (Str "account_id")) ])) ]));
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "120615523104")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("load", (jo [
            ("input", (Str "data"));
            ("name", (Str "load"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "GET"));
                ("orig", (Str "/api/v4/accounts/{accountId}/webhooks/{webhookID}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "webhookID"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "wbh_d193148ac2624de7b43a191682a8822f")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ]));
          ("remove", (jo [
            ("input", (Str "data"));
            ("name", (Str "remove"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "DELETE"));
                ("orig", (Str "/api/v4/accounts/{accountId}/webhooks/{webhookID}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "webhookID"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "wbh_d193148ac2624de7b43a191682a8822f")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified")) ]) ])) ]));
          ("update", (jo [
            ("input", (Str "data"));
            ("name", (Str "update"));
            ("points", (ja [
              (jo [
                ("kind", (Str "http"));
                ("method", (Str "PATCH"));
                ("orig", (Str "/api/v4/accounts/{accountId}/webhooks/{webhookID}"));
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
                ("transform", (jo [
                  ("req", (Str "`reqdata`"));
                  ("res", (Str "`body`")) ]));
                ("args", (jo [
                  ("params", (ja [
                    (jo [
                      ("name", (Str "account_id"));
                      ("orig", (Str "accountId"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Num (120615523104.))) ]);
                    (jo [
                      ("name", (Str "id"));
                      ("orig", (Str "webhookID"));
                      ("type", (Str "`$STRING`"));
                      ("kind", (Str "param"));
                      ("reqd", (Bool true));
                      ("example", (Str "wbh_d193148ac2624de7b43a191682a8822f")) ]) ])) ]));
                ("select", (jo [
                  ("exist", (ja [
                    (Str "account_id");
                    (Str "id") ])) ]));
                ("credential", (Str "unspecified"));
                ("response", (jo [
                  ("kind", (Str "json"));
                  ("media", (Str "application/json")) ])) ]) ])) ])) ]));
        ("relations", (jo [
          ("ancestors", (ja [
            (ja [
              (Str "$.main.kit.entity.account") ]) ])) ])) ])) ]));
    ("servers", (ja [
      (jo [
        ("name", (Str "prod"));
        ("url", (Str "https://api.payconex.net/"));
        ("scheme", (Str "hmac")) ]);
      (jo [
        ("name", (Str "cert"));
        ("url", (Str "https://api-cert.payconex.net"));
        ("scheme", (Str "basicAuth")) ]) ]));
    ("credential", (ja [
      (Str "apikey");
      (Str "secret") ]));
    ("needs", (ja [
      (Str "apikey");
      (Str "secret") ]));
    ("schemes", (ja [
      (jo [
        ("name", (Str "hmac"));
        ("kind", (Str "hmac"));
        ("credential", (ja [
          (Str "apikey");
          (Str "secret") ]));
        ("needs", (ja [
          (Str "apikey");
          (Str "secret") ]));
        ("hmac", (jo [
          ("body", (jo [
            ("digest", (Str "sha256"));
            ("output", (Str "hex")) ]));
          ("decode", (Str "utf8"));
          ("digest", (Str "sha256"));
          ("header", (Str "authorization"));
          ("nonce", (jo [
            ("bytes", (Num (32.)));
            ("output", (Str "hex")) ]));
          ("output", (Str "hex"));
          ("path", (Str "path"));
          ("sign", (ja [
            (Str "");
            (Str "method");
            (Str " ");
            (Str "path");
            (Str "\n");
            (Str "nonce");
            (Str "\n");
            (Str "timestamp");
            (Str "\n\n");
            (Str "bodyhash");
            (Str "") ]));
          ("time", (Str "unix"));
          ("value", (ja [
            (Str "Hmac id=\"");
            (Str "id");
            (Str "\", nonce=\"");
            (Str "nonce");
            (Str "\", timestamp=\"");
            (Str "timestamp");
            (Str "\", response=\"");
            (Str "signature");
            (Str "\"") ])) ])) ]);
      (jo [
        ("name", (Str "basicAuth"));
        ("kind", (Str "basic"));
        ("credential", (ja [
          (Str "apikey");
          (Str "secret") ]));
        ("needs", (ja [
          (Str "apikey");
          (Str "secret") ]));
        ("auth", (jo [
          ("prefix", (Str "Basic"));
          ("basic", (Bool true));
          ("in", (Str "header"));
          ("name", (Str "Authorization")) ])) ]) ])) ])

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
  | "hmac" -> Hmac_feature.make ()
  | _ -> base_feature ()
