// Generated basic-flow test for the api_key entity (model-driven;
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
fn api_key_entity_instance() {
    let testsdk = test_sdk(Value::Noval, Value::Noval);
    let ent = testsdk.api_key(Value::Noval);
    assert_eq!(ent.get_name(), "api_key");
}

#[test]
fn api_key_entity_validate() {
    if getp(&getp(&bluefin_payconex_sdk::make_config(), "feature"), "validate").is_noval() {
        return;
    }
    let client = test_sdk(Value::Noval, jo(vec![(
        "feature",
        jo(vec![("validate", jo(vec![("active", Value::Bool(true))]))]),
    )]));
    let err = client
        .api_key(Value::Noval)
        .list(jo(vec![("account_id", Value::Num(1.0))]), Value::Noval)
        .err()
        .expect("an invalid request should fail");
    assert_eq!(err.code, "validate_failed");
}

#[test]
fn api_key_entity_basic() {
    let setup = api_key_basic_setup(Value::Noval);
    // Per-op sdk-test-control.json skip — the basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    let mode = if setup.live { "live" } else { "unit" };
    for op in ["create", "list", "update", "load", "remove"] {
        let (skip, reason) = is_control_skipped("entityOp", &format!("api_key.{}", op), mode);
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
        for live_key in ["account01"] {
            if setup.synthetic_only || getp(&setup.idmap, live_key).is_noval() {
                live_miss(LIVE_STRICT, &format!("Live entity test blocked: needs {} via BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID", live_key));
                return;
            }
        }
    }
    let client = setup.client.clone();
    // CREATE
    let api_key_ref01_ent = client.api_key(Value::Noval);
    let api_key_ref01_data = to_map(&getp(
        &getpath(&["new", "api_key"], &setup.data),
        "api_key_ref01",
    ));
    setp(&api_key_ref01_data, "account_id", getp(&setup.idmap, "account01"));

    let api_key_ref01_data_result = api_key_ref01_ent
        .create(api_key_ref01_data.clone(), Value::Noval)
        .expect("create failed");
    let api_key_ref01_data = to_map(&api_key_ref01_data_result.data(None));
    assert!(
        matches!(api_key_ref01_data, Value::Map(_)),
        "expected create result to be a map"
    );
    assert!(
        !getp(&api_key_ref01_data, "id").is_noval(),
        "expected created entity to have an id"
    );

    // LIST
    let api_key_ref01_match = Value::empty_map();
    setp(&api_key_ref01_match, "account_id", getp(&setup.idmap, "account01"));

    let api_key_ref01_list = api_key_ref01_ent
        .list(api_key_ref01_match.clone(), Value::Noval)
        .expect("list failed");
    // list resolves to one ENTITY per record; the flow asserts on the
    // records, so map each through data().
    let api_key_ref01_list = ja(api_key_ref01_list.iter().map(|e| e.data(None)).collect::<Vec<Value>>());

    let found_item = vs::select(
        &entity_list_to_data(&api_key_ref01_list),
        &jo(vec![("id", getp(&api_key_ref01_data, "id"))]),
    );
    assert!(
        !vs::is_empty(&found_item),
        "expected to find created entity in list"
    );

    // UPDATE
    let api_key_ref01_data_up0_up = Value::empty_map();
    setp(&api_key_ref01_data_up0_up, "id", getp(&api_key_ref01_data, "id"));
    setp(&api_key_ref01_data_up0_up, "account_id", getp(&setup.idmap, "account_id"));

    let api_key_ref01_markdef_up0_name = "expiresAt";
    let api_key_ref01_markdef_up0_value = format!("Mark01-api_key_ref01_{}", setup.now);
    setp(
        &api_key_ref01_data_up0_up,
        api_key_ref01_markdef_up0_name,
        Value::str(api_key_ref01_markdef_up0_value.clone()),
    );

    let api_key_ref01_resdata_up0_result = api_key_ref01_ent
        .update(api_key_ref01_data_up0_up.clone(), Value::Noval)
        .expect("update failed");
    let api_key_ref01_resdata_up0 = to_map(&api_key_ref01_resdata_up0_result.data(None));
    assert!(
        matches!(api_key_ref01_resdata_up0, Value::Map(_)),
        "expected update result to be a map"
    );
    assert_eq!(
        getp(&api_key_ref01_resdata_up0, "id"),
        getp(&api_key_ref01_data_up0_up, "id"),
        "expected update result id to match"
    );
    assert_eq!(
        getp(&api_key_ref01_resdata_up0, api_key_ref01_markdef_up0_name),
        Value::str(api_key_ref01_markdef_up0_value.clone()),
        "expected {} to be updated",
        api_key_ref01_markdef_up0_name
    );

    // LOAD
    let api_key_ref01_match_dt0 = jo(vec![("id", getp(&api_key_ref01_data, "id"))]);
    setp(&api_key_ref01_match_dt0, "account_id", match getp(&setup.idmap, "account_id") {
        v if v.is_nullish() => getp(&setup.idmap, "account01"),
        v => v,
    });
    let api_key_ref01_data_dt0_loaded = api_key_ref01_ent
        .load(api_key_ref01_match_dt0.clone(), Value::Noval)
        .expect("load failed");
    let api_key_ref01_data_dt0_load_result = to_map(&api_key_ref01_data_dt0_loaded.data(None));
    assert!(
        matches!(api_key_ref01_data_dt0_load_result, Value::Map(_)),
        "expected load result to be a map"
    );
    assert_eq!(
        getp(&api_key_ref01_data_dt0_load_result, "id"),
        getp(&api_key_ref01_data, "id"),
        "expected load result id to match"
    );

    // REMOVE
    let api_key_ref01_match_rm0 = jo(vec![("id", getp(&api_key_ref01_data, "id"))]);
    setp(&api_key_ref01_match_rm0, "account_id", match getp(&setup.idmap, "account_id") {
        v if v.is_nullish() => getp(&setup.idmap, "account01"),
        v => v,
    });
    api_key_ref01_ent
        .remove(api_key_ref01_match_rm0.clone(), Value::Noval)
        .expect("remove failed");

    // LIST
    let api_key_ref01_match_rt0 = Value::empty_map();
    setp(&api_key_ref01_match_rt0, "account_id", getp(&setup.idmap, "account01"));

    let api_key_ref01_list_rt0 = api_key_ref01_ent
        .list(api_key_ref01_match_rt0.clone(), Value::Noval)
        .expect("list failed");
    // list resolves to one ENTITY per record; the flow asserts on the
    // records, so map each through data().
    let api_key_ref01_list_rt0 = ja(api_key_ref01_list_rt0.iter().map(|e| e.data(None)).collect::<Vec<Value>>());

    let not_found_item = vs::select(
        &entity_list_to_data(&api_key_ref01_list_rt0),
        &jo(vec![("id", getp(&api_key_ref01_data, "id"))]),
    );
    assert!(
        vs::is_empty(&not_found_item),
        "expected removed entity to not be in list"
    );

}

fn api_key_basic_setup(extra: Value) -> EntityTestSetup {
    load_env_local();

    let mut entity_data_file = manifest_dir();
    entity_data_file.push("..");
    entity_data_file.push(".sdk");
    entity_data_file.push("test");
    entity_data_file.push("entity");
    entity_data_file.push("api_key");
    entity_data_file.push("ApiKeyTestData.json");

    let entity_data = read_json(&entity_data_file);

    let options = jo(vec![("entity", getp(&entity_data, "existing"))]);

    let client = test_sdk(options, extra.clone());

    // Generate idmap via transform, matching the TS pattern.
    let idmap = vs::transform(
        &ja(vec![Value::str("api_key01"), Value::str("api_key02"), Value::str("api_key03"), Value::str("account01")]),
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
    let entid_env_raw = std::env::var("BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID").unwrap_or_default();
    let idmap_overridden =
        !entid_env_raw.trim().is_empty() && entid_env_raw.trim().starts_with('{');

    let env = env_override(jo(vec![
        ("BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID", idmap.clone()),
        ("BLUEFIN_PAYCONEX_TEST_LIVE", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_APIKEY", Value::str("")),
    ]));

    let idmap_resolved = match to_map(&getp(&env, "BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID")) {
        Value::Map(m) => Value::Map(m),
        _ => to_map(&idmap),
    };

    // Add account_id alias for the update test.
    if getp(&idmap_resolved, "account_id").is_noval() {
        let aliased = getp(&idmap_resolved, "account01");
        setp(&idmap_resolved, "account_id", aliased);
    }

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
