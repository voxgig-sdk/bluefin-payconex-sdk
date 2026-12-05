// Generated direct-call tests for the api_key_scope entity (mirrors the
// go TestDirect generator; the live-mode path uses idmap-provided IDs).

#![allow(unused_variables, unused_imports, dead_code)]

mod common;

use std::cell::RefCell;
use std::rc::Rc;

use common::*;

use bluefin_payconex_sdk::core::helpers::{getp, ja, jo, json_thunk, setp, to_int, to_map};
use bluefin_payconex_sdk::utility::voxgigstruct as vs;
use bluefin_payconex_sdk::{json_parse, Value, BluefinPayconexSDK};

// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const LIVE_STRICT: bool = true;

struct ApiKeyScopeDirectSetup {
    client: Rc<BluefinPayconexSDK>,
    calls: Rc<RefCell<Vec<Value>>>,
    live: bool,
    idmap: Value,
    body: String,
}

fn api_key_scope_direct_setup(mockres: Value) -> ApiKeyScopeDirectSetup {
    load_env_local();

    let calls: Rc<RefCell<Vec<Value>>> = Rc::new(RefCell::new(Vec::new()));

    let env = env_override(jo(vec![
        ("BLUEFIN_PAYCONEX_TEST_API_KEY_SCOPE_ENTID", Value::empty_map()),
        ("BLUEFIN_PAYCONEX_TEST_LIVE", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_APIKEY", Value::str("")),
        ("BLUEFIN_PAYCONEX_SECRET", Value::str("")),
    ]));

    let live = getp(&env, "BLUEFIN_PAYCONEX_TEST_LIVE") == Value::str("TRUE");

    if live {
        // live_client_options() FIRST, so the generated entries below win:
        // sdk-test-control.json's test.client.options adds to the live
        // client, it does not redirect it.
        let client = BluefinPayconexSDK::new(to_map(&vs::merge(
            &ja(vec![
                live_client_options(),
                jo(vec![("apikey", getp(&env, "BLUEFIN_PAYCONEX_APIKEY")), ("secret", getp(&env, "BLUEFIN_PAYCONEX_SECRET"))]),
            ]),
            None,
        )))
        .unwrap();
        let idmap = match to_map(&getp(&env, "BLUEFIN_PAYCONEX_TEST_API_KEY_SCOPE_ENTID")) {
            Value::Map(m) => Value::Map(m),
            _ => Value::empty_map(),
        };
        return ApiKeyScopeDirectSetup {
            client,
            calls,
            live: true,
            idmap,
            body: String::new(),
        };
    }

    let data = if mockres.is_noval() || mockres.is_null() {
        jo(vec![("id", Value::str("direct01"))])
    } else {
        mockres
    };
    let body = vs::jsonify(&data, None);
    let sent = body.clone();

    let c = calls.clone();
    let mock_fetch = Value::func(move |_inj, args, _r, _s| {
        let url = vs::get_elem(args, &Value::Num(0.0), Value::Noval);
        let init = vs::get_elem(args, &Value::Num(1.0), Value::Noval);
        c.borrow_mut().push(jo(vec![("url", url), ("init", init)]));
        jo(vec![
            ("status", Value::Num(200.0)),
            ("statusText", Value::str("OK")),
            ("headers", Value::empty_map()),
            ("json", json_thunk(data.clone())),
            ("body", Value::str(sent.clone())),
        ])
    });

    let client = BluefinPayconexSDK::new(jo(vec![
        ("auth", Value::Null),
        ("base", Value::str("http://localhost:8080")),
        ("system", jo(vec![("fetch", mock_fetch)])),
    ]))
    .unwrap();

    ApiKeyScopeDirectSetup {
        client,
        calls,
        live: false,
        idmap: Value::empty_map(),
        body,
    }
}

#[test]
fn api_key_scope_direct_list() {
    let setup = api_key_scope_direct_setup(ja(vec![
        jo(vec![("id", Value::str("direct01"))]),
        jo(vec![("id", Value::str("direct02"))]),
    ]));
    let mode = if setup.live { "live" } else { "unit" };
    let (skip, reason) = is_control_skipped("direct", "direct-list-api_key_scope", mode);
    if skip {
        eprintln!(
            "skip: {}",
            if reason.is_empty() {
                "skipped via sdk-test-control.json".to_string()
            } else {
                reason
            }
        );
        return;
    }
    if setup.live {
        live_pace();
    }
    let client = setup.client.clone();

    let params = Value::empty_map();
    let query = Value::empty_map();

    let result = match client.direct(jo(vec![
        ("path", Value::str("api/v4/api-key-scopes")),
        ("method", Value::str("GET")),
        ("params", params.clone()),
        ("query", query.clone()),
    ])) {
        Ok(result) => result,
        Err(err) if setup.live => {
            live_miss(LIVE_STRICT, &format!("Live list failed: {}", err));
            return;
        }
        Err(err) => panic!("direct failed: {}", err),
    };

    if setup.live {
        if !live_ok(&result) {
            live_miss(LIVE_STRICT, &format!("Live list failed: {}", live_describe(&result)));
            return;
        }
        if live_list(&getp(&result, "data")).is_none() {
            live_miss(LIVE_STRICT, &format!("Live list returned no list: {}", live_describe(&result)));
            return;
        }
    } else {
        assert_eq!(getp(&result, "ok"), Value::Bool(true), "expected ok true");
        assert_eq!(to_int(&getp(&result, "status")), 200, "expected status 200");

        let data = getp(&result, "data");
        assert!(
            matches!(data, Value::List(_)),
            "expected data to be an array"
        );
        assert_eq!(vs::size(&data), 2, "expected 2 items");
        assert_eq!(getp(&result, "text"), Value::str(setup.body.clone()), "expected text to be the body sent");

        assert_eq!(setup.calls.borrow().len(), 1, "expected 1 call");
    }
}
