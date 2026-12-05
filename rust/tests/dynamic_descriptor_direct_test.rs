// Generated direct-call tests for the dynamic_descriptor entity (mirrors the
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

struct DynamicDescriptorDirectSetup {
    client: Rc<BluefinPayconexSDK>,
    calls: Rc<RefCell<Vec<Value>>>,
    live: bool,
    idmap: Value,
    body: String,
}

fn dynamic_descriptor_direct_setup(mockres: Value) -> DynamicDescriptorDirectSetup {
    load_env_local();

    let calls: Rc<RefCell<Vec<Value>>> = Rc::new(RefCell::new(Vec::new()));

    let env = env_override(jo(vec![
        ("BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID", Value::empty_map()),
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
        let idmap = match to_map(&getp(&env, "BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID")) {
            Value::Map(m) => Value::Map(m),
            _ => Value::empty_map(),
        };
        // A path parameter's example stands in for an id *_ENTID does not give.
        if getp(&idmap, "account01").is_noval() {
            setp(&idmap, "account01", json_parse(r##"180000027666"##).unwrap_or(Value::Noval));
        }
        if getp(&idmap, "dynamic_descriptor01").is_noval() {
            setp(&idmap, "dynamic_descriptor01", json_parse(r##""ddesc_1669911404412ae74cd5eef8f463495d6b""##).unwrap_or(Value::Noval));
        }
        return DynamicDescriptorDirectSetup {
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

    DynamicDescriptorDirectSetup {
        client,
        calls,
        live: false,
        idmap: Value::empty_map(),
        body,
    }
}

#[test]
fn dynamic_descriptor_direct_list() {
    let setup = dynamic_descriptor_direct_setup(ja(vec![
        jo(vec![("id", Value::str("direct01"))]),
        jo(vec![("id", Value::str("direct02"))]),
    ]));
    let mode = if setup.live { "live" } else { "unit" };
    let (skip, reason) = is_control_skipped("direct", "direct-list-dynamic_descriptor", mode);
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
    if setup.live && std::env::var("VOXGIG_GETONLY_GUARD").map(|v| v == "TRUE").unwrap_or(false)
        && getp(&setup.idmap, "account01").is_noval() {
        println!("{}", "LIVE STEP {\"id\":\"direct-list-dynamic_descriptor\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives\"}");
        eprintln!("skip: {}", "Live coverage incomplete: direct-list-dynamic_descriptor excluded (GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives)");
        return;
    }
    if setup.live {
        for live_key in ["account01"] {
            if getp(&setup.idmap, live_key).is_noval() {
                live_miss(LIVE_STRICT, &format!("Live test blocked: needs {} via BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID", live_key));
                return;
            }
        }
    }
    if setup.live {
        live_pace();
    }
    let client = setup.client.clone();

    let params = Value::empty_map();
    let query = Value::empty_map();
    if setup.live {
        setp(&params, "account_id", getp(&setup.idmap, "account01"));
    } else {
        setp(&params, "account_id", Value::str("direct01"));
    }

    let result = match client.direct(jo(vec![
        ("path", Value::str("api/v4/accounts/{account_id}/dynamic_descriptors")),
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

        let call = setup.calls.borrow()[0].clone();
        assert_eq!(
            getp(&getp(&call, "init"), "method"),
            Value::str("GET"),
            "expected method GET"
        );
        let url = match getp(&call, "url") {
            Value::Str(u) => u,
            _ => String::new(),
        };
        assert!(
            url.contains("direct01"),
            "expected url to contain direct01, got {}",
            url
        );
    }
}

#[test]
fn dynamic_descriptor_direct_load() {
    let setup = dynamic_descriptor_direct_setup(jo(vec![("id", Value::str("direct01"))]));
    let mode = if setup.live { "live" } else { "unit" };
    let (skip, reason) = is_control_skipped("direct", "direct-load-dynamic_descriptor", mode);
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
    if setup.live {
        setp(&params, "account_id", json_parse(r##"180000027666"##).unwrap_or(Value::Noval));
        setp(&params, "id", json_parse(r##""ddesc_1669911404412ae74cd5eef8f463495d6b""##).unwrap_or(Value::Noval));
    } else {
        setp(&params, "account_id", Value::str("direct01"));
        setp(&params, "id", Value::str("direct02"));
    }

    let result = match client.direct(jo(vec![
        ("path", Value::str("api/v4/accounts/{account_id}/dynamic_descriptors/{id}")),
        ("method", Value::str("GET")),
        ("params", params.clone()),
        ("query", query.clone()),
    ])) {
        Ok(result) => result,
        Err(err) if setup.live => {
            live_miss(LIVE_STRICT, &format!("Live load failed: {}", err));
            return;
        }
        Err(err) => panic!("direct failed: {}", err),
    };

    if setup.live {
        if !live_ok(&result) {
            live_miss(LIVE_STRICT, &format!("Live load failed: {}", live_describe(&result)));
            return;
        }
        if getp(&result, "data").is_noval() {
            live_miss(LIVE_STRICT, &format!("Live load returned no data: {}", live_describe(&result)));
            return;
        }
    } else {
        assert_eq!(getp(&result, "ok"), Value::Bool(true), "expected ok true");
        assert_eq!(to_int(&getp(&result, "status")), 200, "expected status 200");
        assert!(
            !getp(&result, "data").is_noval(),
            "expected data to be non-nil"
        );

        let data = getp(&result, "data");
        if let Value::Map(_) = data {
            assert_eq!(
                getp(&data, "id"),
                Value::str("direct01"),
                "expected data.id to be direct01"
            );
        }
        assert_eq!(getp(&result, "text"), Value::str(setup.body.clone()), "expected text to be the body sent");

        assert_eq!(setup.calls.borrow().len(), 1, "expected 1 call");
        let call = setup.calls.borrow()[0].clone();
        assert_eq!(
            getp(&getp(&call, "init"), "method"),
            Value::str("GET"),
            "expected method GET"
        );
        let url = match getp(&call, "url") {
            Value::Str(u) => u,
            _ => String::new(),
        };
        assert!(
            url.contains("direct01"),
            "expected url to contain direct01, got {}",
            url
        );
        assert!(
            url.contains("direct02"),
            "expected url to contain direct02, got {}",
            url
        );
    }
}
