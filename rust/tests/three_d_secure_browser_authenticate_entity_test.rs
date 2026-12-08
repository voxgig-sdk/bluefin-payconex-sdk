// Generated basic-flow test for the three_d_secure_browser_authenticate entity (model-driven;
// mirrors the go TestEntity generator).

#![allow(unused_variables, unused_mut, unused_imports)]

mod common;

use std::rc::Rc;

use common::*;

use bluefin_payconex_sdk::core::helpers::{getp, getpath, ja, jo, now_ms, setp, to_map};
use bluefin_payconex_sdk::utility::voxgigstruct as vs;
use bluefin_payconex_sdk::{test_sdk, Entity, OpWith, BluefinPayconexEntityBase, BluefinPayconexSDK, Value};

// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
#[allow(dead_code)]
const LIVE_STRICT: bool = true;

#[test]
fn three_d_secure_browser_authenticate_entity_instance() {
    let testsdk = test_sdk(Value::Noval, Value::Noval);
    let ent = testsdk.three_d_secure_browser_authenticate(Value::Noval);
    assert_eq!(ent.get_name(), "three_d_secure_browser_authenticate");
}

#[test]
fn three_d_secure_browser_authenticate_entity_validate() {
    if getp(&getp(&bluefin_payconex_sdk::make_config(), "feature"), "validate").is_noval() {
        return;
    }
    let called = Rc::new(std::cell::Cell::new(0));
    let seen = called.clone();
    let on_invalid = bluefin_payconex_sdk::core::helpers::vfn(move |_: &Value| -> Value {
        seen.set(seen.get() + 1);
        panic!("onInvalid failure")
    });
    let client = test_sdk(Value::Noval, jo(vec![(
        "feature",
        jo(vec![("validate", jo(vec![("active", Value::Bool(true)), ("onInvalid", on_invalid)]))]),
    )]));
    let err = client
        .three_d_secure_browser_authenticate(Value::Noval)
        .create(jo(vec![("account_id", Value::Num(1.0)), ("resource_id", Value::str("x"))]), Value::Noval)
        .err()
        .expect("an invalid request should fail");
    assert_eq!(err.code, "validate_failed");
    assert_eq!(called.get(), 1, "onInvalid was not called once");
}

#[test]
fn three_d_secure_browser_authenticate_entity_create_route() {
    let client = test_sdk(Value::Noval, Value::Noval);
    let dflt = test_sdk(Value::Noval, jo(vec![("params", jo(vec![("account_id", Value::str("route101")), ("resource_id", Value::str("route102"))]))]));
    for (ent, data) in [(client.three_d_secure_browser_authenticate(jo(vec![("account_id", Value::str("route101")), ("resource_id", Value::str("route102"))])), jo(vec![])), (client.three_d_secure_browser_authenticate(Value::Noval), jo(vec![("account_id", Value::str("route101")), ("resource_id", Value::str("route102"))])),
        (dflt.three_d_secure_browser_authenticate(Value::Noval), jo(vec![]))] {
        let out = ent.create(data, Value::Noval).expect("create should reach its route");
        assert!(Rc::ptr_eq(&out, &ent));
    }
}

#[test]
fn three_d_secure_browser_authenticate_entity_direct_route() {
    let dflt = test_sdk(Value::Noval, jo(vec![("params", jo(vec![("account_id", Value::str("route101")), ("resource_id", Value::str("route102"))]))]));
    let fetchdef = dflt
        .prepare(jo(vec![("path", Value::str("/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate")), ("method", Value::str("GET"))]))
        .expect("prepare should fill its route");
    let url = match getp(&fetchdef, "url") {
        Value::Str(s) => s,
        _ => String::new(),
    };
    for val in ["route101", "route102"] {
        assert!(url.contains(val), "{} lacks {}", url, val);
    }
}

#[test]
fn three_d_secure_browser_authenticate_entity_basic() {
    let setup = three_d_secure_browser_authenticate_basic_setup(Value::Noval);
    // Per-op sdk-test-control.json skip — the basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    let mode = if setup.live { "live" } else { "unit" };
    for op in ["create"] {
        let (skip, reason) = is_control_skipped("entityOp", &format!("three_d_secure_browser_authenticate.{}", op), mode);
        if skip {
            let reason = if reason.is_empty() {
                "skipped via sdk-test-control.json".to_string()
            } else {
                reason
            };
            eprintln!("skip: {}", reason);
            return;
        }
    }
    if setup.live && std::env::var("VOXGIG_GETONLY_GUARD").map(|v| v == "TRUE").unwrap_or(false) {
        println!("{}", "LIVE STEP {\"id\":\"three_d_secure_browser_authenticate.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate\"}");
        eprintln!("skip: {}", "Live coverage incomplete: three_d_secure_browser_authenticate.create.0 excluded (GET-only live run: needs POST /api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate)");
        return;
    }

    if setup.live {
        for live_key in ["account01", "resource01"] {
            if setup.synthetic_only || getp(&setup.idmap, live_key).is_noval() {
                live_miss(LIVE_STRICT, &format!("Live entity test blocked: needs {} via BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID", live_key));
                return;
            }
        }
    }
    let client = setup.client.clone();
    if setup.live {
        live_pace();
    }
    // CREATE
    let three_d_secure_browser_authenticate_ref01_ent = client.three_d_secure_browser_authenticate(Value::Noval);
    let three_d_secure_browser_authenticate_ref01_data = to_map(&getp(
        &getpath(&["new", "three_d_secure_browser_authenticate"], &setup.data),
        "three_d_secure_browser_authenticate_ref01",
    ));
    setp(&three_d_secure_browser_authenticate_ref01_data, "account_id", getp(&setup.idmap, "account01"));
    setp(&three_d_secure_browser_authenticate_ref01_data, "resource_id", getp(&setup.idmap, "resource01"));

    let three_d_secure_browser_authenticate_ref01_data_result = three_d_secure_browser_authenticate_ref01_ent
        .create(three_d_secure_browser_authenticate_ref01_data.clone(), Value::Noval)
        .expect("create failed");
    let three_d_secure_browser_authenticate_ref01_data = to_map(&three_d_secure_browser_authenticate_ref01_data_result.data(None));
    assert!(
        matches!(three_d_secure_browser_authenticate_ref01_data, Value::Map(_)),
        "expected create result to be a map"
    );

}

fn three_d_secure_browser_authenticate_basic_setup(extra: Value) -> EntityTestSetup {
    load_env_local();

    let mut entity_data_file = manifest_dir();
    entity_data_file.push("..");
    entity_data_file.push(".sdk");
    entity_data_file.push("test");
    entity_data_file.push("entity");
    entity_data_file.push("three_d_secure_browser_authenticate");
    entity_data_file.push("ThreeDSecureBrowserAuthenticateTestData.json");

    let entity_data = read_json(&entity_data_file);

    let options = jo(vec![("entity", getp(&entity_data, "existing"))]);

    let client = test_sdk(options, extra.clone());

    // Generate idmap via transform, matching the TS pattern.
    let idmap = vs::transform(
        &ja(vec![Value::str("three_d_secure_browser_authenticate01"), Value::str("three_d_secure_browser_authenticate02"), Value::str("three_d_secure_browser_authenticate03"), Value::str("account01"), Value::str("account02"), Value::str("account03"), Value::str("resource01")]),
        &jo(vec![(
            "`$PACK`",
            ja(vec![
                Value::str(""),
                jo(vec![
                    ("`$KEY`", Value::str("`$COPY`")),
                    (
                        "`$VAL`",
                        ja(vec![
                            Value::str("`$FORMAT`"),
                            Value::str("upper"),
                            Value::str("`$COPY`"),
                        ]),
                    ),
                ]),
            ]),
        )]),
        None,
    )
    .unwrap_or_else(|_| Value::empty_map());

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    let entid_env_raw = std::env::var("BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID").unwrap_or_default();
    let idmap_overridden =
        !entid_env_raw.trim().is_empty() && entid_env_raw.trim().starts_with('{');

    let env = env_override(jo(vec![
        ("BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID", idmap.clone()),
        ("BLUEFIN_PAYCONEX_TEST_LIVE", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_APIKEY", Value::str("")),
        ("BLUEFIN_PAYCONEX_SECRET", Value::str("")),
    ]));

    let idmap_resolved = match to_map(&getp(&env, "BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID")) {
        Value::Map(m) => Value::Map(m),
        _ => to_map(&idmap),
    };

    let live = getp(&env, "BLUEFIN_PAYCONEX_TEST_LIVE") == Value::str("TRUE");

    let client = if live {
        let merged = vs::merge(
            // live_client_options() FIRST, so the generated entries below win:
            // sdk-test-control.json's test.client.options adds to the live
            // client, it does not redirect it.
            &ja(vec![
                live_client_options(),
                jo(vec![("apikey", getp(&env, "BLUEFIN_PAYCONEX_APIKEY")), ("secret", getp(&env, "BLUEFIN_PAYCONEX_SECRET"))]),
                // A NON-NODE later entry REPLACES the accumulated map in
                // vs::merge, and the normal call passes Value::Noval - so a
                // a bare extra discarded live_client_options() and the
                // apikey/server map above it, and the live client was
                // constructed with nothing.
                match extra {
                    Value::Map(m) => Value::Map(m),
                    _ => Value::empty_map(),
                },
            ]),
            None,
        );
        BluefinPayconexSDK::new(to_map(&merged)).unwrap()
    } else {
        client
    };

    EntityTestSetup {
        client,
        data: entity_data,
        idmap: idmap_resolved,
        env: env.clone(),
        explain: getp(&env, "BLUEFIN_PAYCONEX_TEST_EXPLAIN") == Value::str("TRUE"),
        live,
        synthetic_only: live && !idmap_overridden,
        now: now_ms(),
    }
}
