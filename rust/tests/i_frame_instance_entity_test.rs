// Generated basic-flow test for the i_frame_instance entity (model-driven;
// mirrors the go TestEntity generator).

#![allow(unused_variables, unused_mut, unused_imports)]

mod common;

use std::rc::Rc;

use common::*;

use bluefin_payconex_sdk::core::helpers::{getp, getpath, ja, jo, now_ms, setp, to_map};
use bluefin_payconex_sdk::utility::voxgigstruct as vs;
use bluefin_payconex_sdk::{test_sdk, Entity, BluefinPayconexEntity, BluefinPayconexSDK, Value};

#[test]
fn i_frame_instance_entity_instance() {
    let testsdk = test_sdk(Value::Noval, Value::Noval);
    let ent = testsdk.i_frame_instance(Value::Noval);
    assert_eq!(ent.get_name(), "i_frame_instance");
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
    // The basic flow consumes synthetic IDs from the fixture. In live mode
    // without an *_ENTID env override, those IDs hit the live API and 4xx.
    if setup.synthetic_only {
        eprintln!("skip: live entity test uses synthetic IDs from fixture — set BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID JSON to run live");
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
        &ja(vec![Value::str("i_frame_instance01"), Value::str("i_frame_instance02"), Value::str("i_frame_instance03"), Value::str("account01"), Value::str("account02"), Value::str("account03"), Value::str("payment_iframe01"), Value::str("payment_iframe02"), Value::str("payment_iframe03")]),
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

    // Detect ENTID env override before env_override consumes it. When live
    // mode is on without a real override, the basic test runs against
    // synthetic IDs from the fixture and 4xx's.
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
