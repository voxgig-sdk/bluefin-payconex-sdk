// Generated basic-flow test for the i_frame_instance entity (model-driven;
// mirrors the go TestEntity generator).

#![allow(unused_variables, unused_mut, unused_imports)]

mod common;

use std::rc::Rc;

use common::*;

use bluefin_payconex_sdk::core::helpers::{getp, getpath, ja, jo, now_ms, setp, to_map};
use bluefin_payconex_sdk::utility::voxgigstruct as vs;
use bluefin_payconex_sdk::{test_sdk, Entity, BluefinPayconexEntity, BluefinPayconexSDK, Value};

// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const LIVE_STRICT: bool = true;

#[test]
fn i_frame_instance_entity_instance() {
    let testsdk = test_sdk(Value::Noval, Value::Noval);
    let ent = testsdk.i_frame_instance(Value::Noval);
    assert_eq!(ent.get_name(), "i_frame_instance");
}

#[test]
fn i_frame_instance_entity_validate() {
    if getp(&getp(&bluefin_payconex_sdk::make_config(), "feature"), "validate").is_noval() {
        return;
    }
    let client = test_sdk(Value::Noval, jo(vec![(
        "feature",
        jo(vec![("validate", jo(vec![("active", Value::Bool(true))]))]),
    )]));
    let err = client
        .i_frame_instance(Value::Noval)
        .load(jo(vec![("account_id", Value::Num(1.0)), ("id", Value::str("x")), ("payment_iframe_id", Value::str("x"))]), Value::Noval)
        .err()
        .expect("an invalid request should fail");
    assert_eq!(err.code, "validate_failed");
}

#[test]
fn i_frame_instance_entity_basic() {
    let setup = i_frame_instance_basic_setup(Value::Noval);
    // Per-op sdk-test-control.json skip — the basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    let mode = if setup.live { "live" } else { "unit" };
    for op in ["load"] {
        let (skip, reason) = is_control_skipped("entityOp", &format!("i_frame_instance.{}", op), mode);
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
    if setup.live {
        live_miss(LIVE_STRICT, "Live entity test blocked: the flow loads a i_frame_instance record it has no list to find");
        return;
    }
    let client = setup.client.clone();

    // Bootstrap entity data from existing test data (no create step in flow).
    let i_frame_instance_ref01_data_raw = vs::items(&to_map(&getpath(&["existing", "i_frame_instance"], &setup.data)));
    let i_frame_instance_ref01_data = to_map(&vs::get_elem(
        &vs::get_elem(&i_frame_instance_ref01_data_raw, &Value::Num(0.0), Value::Noval),
        &Value::Num(1.0),
        Value::Noval,
    ));
    // LOAD
    let i_frame_instance_ref01_ent = client.i_frame_instance(Value::Noval);
    let i_frame_instance_ref01_match_dt0 = jo(vec![("id", getp(&i_frame_instance_ref01_data, "id"))]);
    setp(&i_frame_instance_ref01_match_dt0, "account_id", match getp(&setup.idmap, "account_id") {
        v if v.is_nullish() => getp(&setup.idmap, "account01"),
        v => v,
    });
    setp(&i_frame_instance_ref01_match_dt0, "payment_iframe_id", match getp(&setup.idmap, "payment_iframe_id") {
        v if v.is_nullish() => getp(&setup.idmap, "payment_iframe01"),
        v => v,
    });
    let i_frame_instance_ref01_data_dt0_loaded = i_frame_instance_ref01_ent
        .load(i_frame_instance_ref01_match_dt0.clone(), Value::Noval)
        .expect("load failed");
    let i_frame_instance_ref01_data_dt0_load_result = to_map(&i_frame_instance_ref01_data_dt0_loaded.data(None));
    assert!(
        matches!(i_frame_instance_ref01_data_dt0_load_result, Value::Map(_)),
        "expected load result to be a map"
    );
    assert_eq!(
        getp(&i_frame_instance_ref01_data_dt0_load_result, "id"),
        getp(&i_frame_instance_ref01_data, "id"),
        "expected load result id to match"
    );

}

fn i_frame_instance_basic_setup(extra: Value) -> EntityTestSetup {
    load_env_local();

    let mut entity_data_file = manifest_dir();
    entity_data_file.push("..");
    entity_data_file.push(".sdk");
    entity_data_file.push("test");
    entity_data_file.push("entity");
    entity_data_file.push("i_frame_instance");
    entity_data_file.push("IFrameInstanceTestData.json");

    let entity_data = read_json(&entity_data_file);

    let options = jo(vec![("entity", getp(&entity_data, "existing"))]);

    let client = test_sdk(options, extra.clone());

    // Generate idmap via transform, matching the TS pattern.
    let idmap = vs::transform(
        &ja(vec![Value::str("i_frame_instance01"), Value::str("i_frame_instance02"), Value::str("i_frame_instance03"), Value::str("payment_iframe01"), Value::str("payment_iframe02"), Value::str("payment_iframe03"), Value::str("account01")]),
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
    let entid_env_raw = std::env::var("BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID").unwrap_or_default();
    let idmap_overridden =
        !entid_env_raw.trim().is_empty() && entid_env_raw.trim().starts_with('{');

    let env = env_override(jo(vec![
        ("BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID", idmap.clone()),
        ("BLUEFIN_PAYCONEX_TEST_LIVE", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_APIKEY", Value::str("")),
    ]));

    let idmap_resolved = match to_map(&getp(&env, "BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID")) {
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
                jo(vec![("apikey", getp(&env, "BLUEFIN_PAYCONEX_APIKEY"))]),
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
        BluefinPayconexSDK::new(to_map(&merged))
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
