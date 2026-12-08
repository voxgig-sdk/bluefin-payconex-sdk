// Generated basic-flow test for the transaction_detail entity (model-driven;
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
fn transaction_detail_entity_instance() {
    let testsdk = test_sdk(Value::Noval, Value::Noval);
    let ent = testsdk.transaction_detail(Value::Noval);
    assert_eq!(ent.get_name(), "transaction_detail");
}

#[test]
fn transaction_detail_entity_validate() {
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
        .transaction_detail(Value::Noval)
        .load(jo(vec![("account_id", Value::Num(1.0)), ("transaction_id", Value::str("x"))]), Value::Noval)
        .err()
        .expect("an invalid request should fail");
    assert_eq!(err.code, "validate_failed");
    assert_eq!(called.get(), 1, "onInvalid was not called once");
}

#[test]
fn transaction_detail_entity_basic() {
    let setup = transaction_detail_basic_setup(Value::Noval);
    if setup.live && std::env::var("VOXGIG_GETONLY_GUARD").map(|v| v == "TRUE").unwrap_or(false) {
        println!("{}", "LIVE STEP {\"id\":\"transaction_detail.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/payments/{transactionId}\"}");
        eprintln!("skip: {}", "Live coverage incomplete: transaction_detail.update.0 excluded (GET-only live run: needs PATCH /api/v4/accounts/{accountId}/payments/{transactionId})");
        return;
    }

    if setup.live {
        eprintln!("skip: {}", "Live coverage incomplete: the flow has no step to run");
        return;
    }


    // Bootstrap entity data from existing test data (no create step in flow).
    let transaction_detail_ref01_data_raw = vs::items(&to_map(&getpath(&["existing", "transaction_detail"], &setup.data)));
    let transaction_detail_ref01_data = to_map(&vs::get_elem(
        &vs::get_elem(&transaction_detail_ref01_data_raw, &Value::Num(0.0), Value::Noval),
        &Value::Num(1.0),
        Value::Noval,
    ));
}

fn transaction_detail_basic_setup(extra: Value) -> EntityTestSetup {
    load_env_local();

    let mut entity_data_file = manifest_dir();
    entity_data_file.push("..");
    entity_data_file.push(".sdk");
    entity_data_file.push("test");
    entity_data_file.push("entity");
    entity_data_file.push("transaction_detail");
    entity_data_file.push("TransactionDetailTestData.json");

    let entity_data = read_json(&entity_data_file);

    let options = jo(vec![("entity", getp(&entity_data, "existing"))]);

    let client = test_sdk(options, extra.clone());

    // Generate idmap via transform, matching the TS pattern.
    let idmap = vs::transform(
        &ja(vec![Value::str("transaction_detail01"), Value::str("transaction_detail02"), Value::str("transaction_detail03"), Value::str("account01"), Value::str("account02"), Value::str("account03")]),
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
    let entid_env_raw = std::env::var("BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID").unwrap_or_default();
    let idmap_overridden =
        !entid_env_raw.trim().is_empty() && entid_env_raw.trim().starts_with('{');

    let env = env_override(jo(vec![
        ("BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID", idmap.clone()),
        ("BLUEFIN_PAYCONEX_TEST_LIVE", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_APIKEY", Value::str("")),
        ("BLUEFIN_PAYCONEX_SECRET", Value::str("")),
    ]));

    let idmap_resolved = match to_map(&getp(&env, "BLUEFIN_PAYCONEX_TEST_TRANSACTION_DETAIL_ENTID")) {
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
