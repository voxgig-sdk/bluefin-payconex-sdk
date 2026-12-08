// Generated basic-flow test for the dynamic_descriptor entity (model-driven;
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
fn dynamic_descriptor_entity_instance() {
    let testsdk = test_sdk(Value::Noval, Value::Noval);
    let ent = testsdk.dynamic_descriptor(Value::Noval);
    assert_eq!(ent.get_name(), "dynamic_descriptor");
}

#[test]
fn dynamic_descriptor_entity_validate() {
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
        .dynamic_descriptor(Value::Noval)
        .list(jo(vec![("account_id", Value::Num(1.0))]), Value::Noval)
        .err()
        .expect("an invalid request should fail");
    assert_eq!(err.code, "validate_failed");
    assert_eq!(called.get(), 1, "onInvalid was not called once");
}

#[test]
fn dynamic_descriptor_entity_create_route() {
    let client = test_sdk(Value::Noval, Value::Noval);
    let dflt = test_sdk(Value::Noval, jo(vec![("params", jo(vec![("account_id", Value::str("route101"))]))]));
    for (ent, data) in [(client.dynamic_descriptor(jo(vec![("account_id", Value::str("route101"))])), jo(vec![])), (client.dynamic_descriptor(Value::Noval), jo(vec![("account_id", Value::str("route101"))])),
        (dflt.dynamic_descriptor(Value::Noval), jo(vec![]))] {
        let out = ent.create(data, Value::Noval).expect("create should reach its route");
        assert!(Rc::ptr_eq(&out, &ent));
    }
}

#[test]
fn dynamic_descriptor_entity_direct_route() {
    let dflt = test_sdk(Value::Noval, jo(vec![("params", jo(vec![("account_id", Value::str("route101"))]))]));
    let fetchdef = dflt
        .prepare(jo(vec![("path", Value::str("/api/v4/accounts/{accountId}/dynamic_descriptors")), ("method", Value::str("GET"))]))
        .expect("prepare should fill its route");
    let url = match getp(&fetchdef, "url") {
        Value::Str(s) => s,
        _ => String::new(),
    };
    for val in ["route101"] {
        assert!(url.contains(val), "{} lacks {}", url, val);
    }
}

#[test]
fn dynamic_descriptor_entity_basic() {
    let setup = dynamic_descriptor_basic_setup(Value::Noval);
    // Per-op sdk-test-control.json skip — the basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    let mode = if setup.live { "live" } else { "unit" };
    for op in ["create", "list", "update", "load", "remove"] {
        let (skip, reason) = is_control_skipped("entityOp", &format!("dynamic_descriptor.{}", op), mode);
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
        println!("{}", "LIVE STEP {\"id\":\"dynamic_descriptor.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/dynamic_descriptors\"}");
        println!("{}", "LIVE STEP {\"id\":\"dynamic_descriptor.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}");
        println!("{}", "LIVE STEP {\"id\":\"dynamic_descriptor.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}");
        println!("{}", "LIVE STEP {\"id\":\"dynamic_descriptor.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}");
    if setup.live && (setup.synthetic_only || getp(&setup.idmap, "account01").is_noval()) {
        setp(&setup.idmap, "account01", Value::Num(180000027666.0));
    }
    let client = setup.client.clone();
    if setup.live {
        let mut live_id = if setup.synthetic_only { Value::Noval } else { getp(&setup.idmap, "dynamic_descriptor01") };
        if live_id.is_noval() || live_id.is_null() {
            live_id = Value::str("ddesc_1669911404412ae74cd5eef8f463495d6b");
        }
        live_pace();
        if !live_existing(&setup.data, LIVE_STRICT, "dynamic_descriptor", "id", live_id, || {
            client
                .dynamic_descriptor(Value::Noval)
                .list(jo(vec![("account_id", getp(&setup.idmap, "account01"))]), Value::Noval)
                .map(|list| ja(list.iter().map(|e| e.data(None)).collect::<Vec<Value>>()))
        }) {
            return;
        }
    }

    // Bootstrap entity data from existing test data (no create step in flow).
    let dynamic_descriptor_ref01_data_raw = vs::items(&to_map(&getpath(&["existing", "dynamic_descriptor"], &setup.data)));
    let dynamic_descriptor_ref01_data = to_map(&vs::get_elem(
        &vs::get_elem(&dynamic_descriptor_ref01_data_raw, &Value::Num(0.0), Value::Noval),
        &Value::Num(1.0),
        Value::Noval,
    ));
    if setup.live {
        live_pace();
    }
    // LIST
    let dynamic_descriptor_ref01_ent = client.dynamic_descriptor(Value::Noval);
    let dynamic_descriptor_ref01_match = Value::empty_map();
    setp(&dynamic_descriptor_ref01_match, "account_id", getp(&setup.idmap, "account01"));

    let dynamic_descriptor_ref01_list = dynamic_descriptor_ref01_ent
        .list(dynamic_descriptor_ref01_match.clone(), Value::Noval)
        .expect("list failed");
    // list resolves to one ENTITY per record; the flow asserts on the
    // records, so map each through data().
    let dynamic_descriptor_ref01_list = ja(dynamic_descriptor_ref01_list.iter().map(|e| e.data(None)).collect::<Vec<Value>>());

    if setup.live {
        live_pace();
    }
    // LOAD
    let dynamic_descriptor_ref01_match_dt0 = jo(vec![("id", getp(&dynamic_descriptor_ref01_data, "id"))]);
    setp(&dynamic_descriptor_ref01_match_dt0, "account_id", match getp(&setup.idmap, "account_id") {
            v if v.is_nullish() => getp(&setup.idmap, "account01"),
            v => v,
        });
    let dynamic_descriptor_ref01_data_dt0_loaded = dynamic_descriptor_ref01_ent
        .load(dynamic_descriptor_ref01_match_dt0.clone(), Value::Noval)
        .expect("load failed");
    let dynamic_descriptor_ref01_data_dt0_load_result = to_map(&dynamic_descriptor_ref01_data_dt0_loaded.data(None));
    assert!(
        matches!(dynamic_descriptor_ref01_data_dt0_load_result, Value::Map(_)),
        "expected load result to be a map"
    );
    assert!(live_same_id(&getp(&dynamic_descriptor_ref01_data_dt0_load_result, "id"), &getp(&dynamic_descriptor_ref01_data, "id")), "expected load result id to match");

        return;
    }

    if setup.live {
        for live_key in ["account01"] {
            if setup.synthetic_only || getp(&setup.idmap, live_key).is_noval() {
                live_miss(LIVE_STRICT, &format!("Live entity test blocked: needs {} via BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID", live_key));
                return;
            }
        }
    }
    let client = setup.client.clone();
    if setup.live {
        live_pace();
    }
    // CREATE
    let dynamic_descriptor_ref01_ent = client.dynamic_descriptor(Value::Noval);
    let dynamic_descriptor_ref01_data = to_map(&getp(
        &getpath(&["new", "dynamic_descriptor"], &setup.data),
        "dynamic_descriptor_ref01",
    ));
    setp(&dynamic_descriptor_ref01_data, "account_id", getp(&setup.idmap, "account01"));

    let dynamic_descriptor_ref01_data_result = dynamic_descriptor_ref01_ent
        .create(dynamic_descriptor_ref01_data.clone(), Value::Noval)
        .expect("create failed");
    let dynamic_descriptor_ref01_data = to_map(&dynamic_descriptor_ref01_data_result.data(None));
    assert!(
        matches!(dynamic_descriptor_ref01_data, Value::Map(_)),
        "expected create result to be a map"
    );
    assert!(
        !getp(&dynamic_descriptor_ref01_data, "id").is_noval(),
        "expected created entity to have an id"
    );

    if setup.live {
        live_pace();
    }
    // LIST
    let dynamic_descriptor_ref01_match = Value::empty_map();
    setp(&dynamic_descriptor_ref01_match, "account_id", getp(&setup.idmap, "account01"));

    let dynamic_descriptor_ref01_list = dynamic_descriptor_ref01_ent
        .list(dynamic_descriptor_ref01_match.clone(), Value::Noval)
        .expect("list failed");
    // list resolves to one ENTITY per record; the flow asserts on the
    // records, so map each through data().
    let dynamic_descriptor_ref01_list = ja(dynamic_descriptor_ref01_list.iter().map(|e| e.data(None)).collect::<Vec<Value>>());

    let found_item = vs::select(
        &entity_list_to_data(&dynamic_descriptor_ref01_list),
        &jo(vec![("id", getp(&dynamic_descriptor_ref01_data, "id"))]),
    );
    assert!(
        !vs::is_empty(&found_item),
        "expected to find created entity in list"
    );

    if setup.live {
        live_pace();
    }
    // UPDATE
    let dynamic_descriptor_ref01_data_up0_up = Value::empty_map();
    setp(&dynamic_descriptor_ref01_data_up0_up, "id", getp(&dynamic_descriptor_ref01_data, "id"));
    setp(&dynamic_descriptor_ref01_data_up0_up, "account_id", getp(&setup.idmap, "account_id"));

    let dynamic_descriptor_ref01_markdef_up0_name = "city";
    let dynamic_descriptor_ref01_markdef_up0_value = format!("Mark01-dynamic_descriptor_ref01_{}", setup.now);
    setp(
        &dynamic_descriptor_ref01_data_up0_up,
        dynamic_descriptor_ref01_markdef_up0_name,
        Value::str(dynamic_descriptor_ref01_markdef_up0_value.clone()),
    );

    let dynamic_descriptor_ref01_resdata_up0_result = dynamic_descriptor_ref01_ent
        .update(dynamic_descriptor_ref01_data_up0_up.clone(), Value::Noval)
        .expect("update failed");
    let dynamic_descriptor_ref01_resdata_up0 = to_map(&dynamic_descriptor_ref01_resdata_up0_result.data(None));
    assert!(
        matches!(dynamic_descriptor_ref01_resdata_up0, Value::Map(_)),
        "expected update result to be a map"
    );
    assert!(live_same_id(&getp(&dynamic_descriptor_ref01_resdata_up0, "id"), &getp(&dynamic_descriptor_ref01_data_up0_up, "id")), "expected update result id to match");
    assert_eq!(
        getp(&dynamic_descriptor_ref01_resdata_up0, dynamic_descriptor_ref01_markdef_up0_name),
        Value::str(dynamic_descriptor_ref01_markdef_up0_value.clone()),
        "expected {} to be updated",
        dynamic_descriptor_ref01_markdef_up0_name
    );

    if setup.live {
        live_pace();
    }
    // LOAD
    let dynamic_descriptor_ref01_match_dt0 = jo(vec![("id", getp(&dynamic_descriptor_ref01_data, "id"))]);
    setp(&dynamic_descriptor_ref01_match_dt0, "account_id", match getp(&setup.idmap, "account_id") {
            v if v.is_nullish() => getp(&setup.idmap, "account01"),
            v => v,
        });
    let dynamic_descriptor_ref01_data_dt0_loaded = dynamic_descriptor_ref01_ent
        .load(dynamic_descriptor_ref01_match_dt0.clone(), Value::Noval)
        .expect("load failed");
    let dynamic_descriptor_ref01_data_dt0_load_result = to_map(&dynamic_descriptor_ref01_data_dt0_loaded.data(None));
    assert!(
        matches!(dynamic_descriptor_ref01_data_dt0_load_result, Value::Map(_)),
        "expected load result to be a map"
    );
    assert!(live_same_id(&getp(&dynamic_descriptor_ref01_data_dt0_load_result, "id"), &getp(&dynamic_descriptor_ref01_data, "id")), "expected load result id to match");

    if setup.live {
        live_pace();
    }
    // REMOVE
    let dynamic_descriptor_ref01_match_rm0 = jo(vec![("id", getp(&dynamic_descriptor_ref01_data, "id"))]);
    setp(&dynamic_descriptor_ref01_match_rm0, "account_id", match getp(&setup.idmap, "account_id") {
        v if v.is_nullish() => getp(&setup.idmap, "account01"),
        v => v,
    });
    dynamic_descriptor_ref01_ent
        .remove(dynamic_descriptor_ref01_match_rm0.clone(), Value::Noval)
        .expect("remove failed");

    if setup.live {
        live_pace();
    }
    // LIST
    let dynamic_descriptor_ref01_match_rt0 = Value::empty_map();
    setp(&dynamic_descriptor_ref01_match_rt0, "account_id", getp(&setup.idmap, "account01"));

    let dynamic_descriptor_ref01_list_rt0 = dynamic_descriptor_ref01_ent
        .list(dynamic_descriptor_ref01_match_rt0.clone(), Value::Noval)
        .expect("list failed");
    // list resolves to one ENTITY per record; the flow asserts on the
    // records, so map each through data().
    let dynamic_descriptor_ref01_list_rt0 = ja(dynamic_descriptor_ref01_list_rt0.iter().map(|e| e.data(None)).collect::<Vec<Value>>());

    let not_found_item = vs::select(
        &entity_list_to_data(&dynamic_descriptor_ref01_list_rt0),
        &jo(vec![("id", getp(&dynamic_descriptor_ref01_data, "id"))]),
    );
    assert!(
        vs::is_empty(&not_found_item),
        "expected removed entity to not be in list"
    );

}

fn dynamic_descriptor_basic_setup(extra: Value) -> EntityTestSetup {
    load_env_local();

    let mut entity_data_file = manifest_dir();
    entity_data_file.push("..");
    entity_data_file.push(".sdk");
    entity_data_file.push("test");
    entity_data_file.push("entity");
    entity_data_file.push("dynamic_descriptor");
    entity_data_file.push("DynamicDescriptorTestData.json");

    let entity_data = read_json(&entity_data_file);

    let options = jo(vec![("entity", getp(&entity_data, "existing"))]);

    let client = test_sdk(options, extra.clone());

    // Generate idmap via transform, matching the TS pattern.
    let idmap = vs::transform(
        &ja(vec![Value::str("dynamic_descriptor01"), Value::str("dynamic_descriptor02"), Value::str("dynamic_descriptor03"), Value::str("account01"), Value::str("account02"), Value::str("account03")]),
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
    let entid_env_raw = std::env::var("BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID").unwrap_or_default();
    let idmap_overridden =
        !entid_env_raw.trim().is_empty() && entid_env_raw.trim().starts_with('{');

    let env = env_override(jo(vec![
        ("BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID", idmap.clone()),
        ("BLUEFIN_PAYCONEX_TEST_LIVE", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_APIKEY", Value::str("")),
        ("BLUEFIN_PAYCONEX_SECRET", Value::str("")),
    ]));

    let idmap_resolved = match to_map(&getp(&env, "BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID")) {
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
