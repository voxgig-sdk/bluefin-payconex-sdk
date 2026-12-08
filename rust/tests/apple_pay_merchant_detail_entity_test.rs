// Generated basic-flow test for the apple_pay_merchant_detail entity (model-driven;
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
fn apple_pay_merchant_detail_entity_instance() {
    let testsdk = test_sdk(Value::Noval, Value::Noval);
    let ent = testsdk.apple_pay_merchant_detail(Value::Noval);
    assert_eq!(ent.get_name(), "apple_pay_merchant_detail");
}

#[test]
fn apple_pay_merchant_detail_entity_validate() {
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
        .apple_pay_merchant_detail(Value::Noval)
        .load(jo(vec![("account_id", Value::str("x"))]), Value::Noval)
        .err()
        .expect("an invalid request should fail");
    assert_eq!(err.code, "validate_failed");
    assert_eq!(called.get(), 1, "onInvalid was not called once");
}

#[test]
fn apple_pay_merchant_detail_entity_create_route() {
    let client = test_sdk(Value::Noval, Value::Noval);
    let dflt = test_sdk(Value::Noval, jo(vec![("params", jo(vec![("account_id", Value::Num(101.0))]))]));
    for (ent, data) in [(client.apple_pay_merchant_detail(jo(vec![("account_id", Value::Num(101.0))])), jo(vec![])), (client.apple_pay_merchant_detail(Value::Noval), jo(vec![("account_id", Value::Num(101.0))])),
        (dflt.apple_pay_merchant_detail(Value::Noval), jo(vec![]))] {
        let out = ent.create(data, Value::Noval).expect("create should reach its route");
        assert!(Rc::ptr_eq(&out, &ent));
    }
}

#[test]
fn apple_pay_merchant_detail_entity_direct_route() {
    let dflt = test_sdk(Value::Noval, jo(vec![("params", jo(vec![("account_id", Value::Num(101.0))]))]));
    let fetchdef = dflt
        .prepare(jo(vec![("path", Value::str("/api/v4/accounts/{accountId}/applePay/enrollment")), ("method", Value::str("GET"))]))
        .expect("prepare should fill its route");
    let url = match getp(&fetchdef, "url") {
        Value::Str(s) => s,
        _ => String::new(),
    };
    for val in ["101"] {
        assert!(url.contains(val), "{} lacks {}", url, val);
    }
}

#[test]
fn apple_pay_merchant_detail_entity_basic() {
    let setup = apple_pay_merchant_detail_basic_setup(Value::Noval);
    // Per-op sdk-test-control.json skip — the basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    let mode = if setup.live { "live" } else { "unit" };
    for op in ["create", "load"] {
        let (skip, reason) = is_control_skipped("entityOp", &format!("apple_pay_merchant_detail.{}", op), mode);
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
        println!("{}", "LIVE STEP {\"id\":\"apple_pay_merchant_detail.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/applePay/enrollment\"}");
    let client = setup.client.clone();

    // Bootstrap entity data from existing test data (no create step in flow).
    let apple_pay_merchant_detail_ref01_data_raw = vs::items(&to_map(&getpath(&["existing", "apple_pay_merchant_detail"], &setup.data)));
    let apple_pay_merchant_detail_ref01_data = to_map(&vs::get_elem(
        &vs::get_elem(&apple_pay_merchant_detail_ref01_data_raw, &Value::Num(0.0), Value::Noval),
        &Value::Num(1.0),
        Value::Noval,
    ));
    if setup.live {
        live_pace();
    }
    // LOAD
    let apple_pay_merchant_detail_ref01_ent = client.apple_pay_merchant_detail(Value::Noval);
    let apple_pay_merchant_detail_ref01_match_dt0 = Value::empty_map();
    let apple_pay_merchant_detail_ref01_data_dt0_loaded = apple_pay_merchant_detail_ref01_ent
        .load(apple_pay_merchant_detail_ref01_match_dt0.clone(), Value::Noval)
        .expect("load failed");
    // load resolves to the ENTITY; the record is reached through data().
    assert!(
        !apple_pay_merchant_detail_ref01_data_dt0_loaded.data(None).is_noval(),
        "expected load result to carry data"
    );

        return;
    }

    if setup.live {
        for live_key in ["account01"] {
            if setup.synthetic_only || getp(&setup.idmap, live_key).is_noval() {
                live_miss(LIVE_STRICT, &format!("Live entity test blocked: needs {} via BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID", live_key));
                return;
            }
        }
    }
    let client = setup.client.clone();
    if setup.live {
        live_pace();
    }
    // CREATE
    let apple_pay_merchant_detail_ref01_ent = client.apple_pay_merchant_detail(Value::Noval);
    let apple_pay_merchant_detail_ref01_data = to_map(&getp(
        &getpath(&["new", "apple_pay_merchant_detail"], &setup.data),
        "apple_pay_merchant_detail_ref01",
    ));
    setp(&apple_pay_merchant_detail_ref01_data, "account_id", getp(&setup.idmap, "account01"));

    let apple_pay_merchant_detail_ref01_data_result = apple_pay_merchant_detail_ref01_ent
        .create(apple_pay_merchant_detail_ref01_data.clone(), Value::Noval)
        .expect("create failed");
    let apple_pay_merchant_detail_ref01_data = to_map(&apple_pay_merchant_detail_ref01_data_result.data(None));
    assert!(
        matches!(apple_pay_merchant_detail_ref01_data, Value::Map(_)),
        "expected create result to be a map"
    );

    if setup.live {
        live_pace();
    }
    // LOAD
    let apple_pay_merchant_detail_ref01_match_dt0 = Value::empty_map();
    let apple_pay_merchant_detail_ref01_data_dt0_loaded = apple_pay_merchant_detail_ref01_ent
        .load(apple_pay_merchant_detail_ref01_match_dt0.clone(), Value::Noval)
        .expect("load failed");
    // load resolves to the ENTITY; the record is reached through data().
    assert!(
        !apple_pay_merchant_detail_ref01_data_dt0_loaded.data(None).is_noval(),
        "expected load result to carry data"
    );

}

fn apple_pay_merchant_detail_basic_setup(extra: Value) -> EntityTestSetup {
    load_env_local();

    let mut entity_data_file = manifest_dir();
    entity_data_file.push("..");
    entity_data_file.push(".sdk");
    entity_data_file.push("test");
    entity_data_file.push("entity");
    entity_data_file.push("apple_pay_merchant_detail");
    entity_data_file.push("ApplePayMerchantDetailTestData.json");

    let entity_data = read_json(&entity_data_file);

    let options = jo(vec![("entity", getp(&entity_data, "existing"))]);

    let client = test_sdk(options, extra.clone());

    // Generate idmap via transform, matching the TS pattern.
    let idmap = vs::transform(
        &ja(vec![Value::str("apple_pay_merchant_detail01"), Value::str("apple_pay_merchant_detail02"), Value::str("apple_pay_merchant_detail03"), Value::str("account01"), Value::str("account02"), Value::str("account03")]),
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
    let entid_env_raw = std::env::var("BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID").unwrap_or_default();
    let idmap_overridden =
        !entid_env_raw.trim().is_empty() && entid_env_raw.trim().starts_with('{');

    let env = env_override(jo(vec![
        ("BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID", idmap.clone()),
        ("BLUEFIN_PAYCONEX_TEST_LIVE", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_APIKEY", Value::str("")),
        ("BLUEFIN_PAYCONEX_SECRET", Value::str("")),
    ]));

    let idmap_resolved = match to_map(&getp(&env, "BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID")) {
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
