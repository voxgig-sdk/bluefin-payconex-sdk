// Generated basic-flow test for the subscription entity (model-driven;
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
fn subscription_entity_instance() {
    let testsdk = test_sdk(Value::Noval, Value::Noval);
    let ent = testsdk.subscription(Value::Noval);
    assert_eq!(ent.get_name(), "subscription");
}

#[test]
fn subscription_entity_validate() {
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
        .subscription(Value::Noval)
        .load(jo(vec![("account_id", Value::Num(1.0)), ("id", Value::str("x"))]), Value::Noval)
        .err()
        .expect("an invalid request should fail");
    assert_eq!(err.code, "validate_failed");
    assert_eq!(called.get(), 1, "onInvalid was not called once");
}

#[test]
fn subscription_entity_basic() {
    let setup = subscription_basic_setup(Value::Noval);
    // Per-op sdk-test-control.json skip — the basic test exercises a flow
    // with multiple ops; skipping any op skips the whole flow.
    let mode = if setup.live { "live" } else { "unit" };
    for op in ["update", "load"] {
        let (skip, reason) = is_control_skipped("entityOp", &format!("subscription.{}", op), mode);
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
        println!("{}", "LIVE STEP {\"id\":\"subscription.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}\"}");
    if setup.live && (setup.synthetic_only || getp(&setup.idmap, "account01").is_noval()) {
        setp(&setup.idmap, "account01", Value::Num(120615523104.0));
    }
    if setup.live && (setup.synthetic_only || getp(&setup.idmap, "subscription01").is_noval()) {
        setp(&setup.idmap, "subscription01", Value::str("css_42ffe2fd59e74d719970f1c966430323"));
    }
    let client = setup.client.clone();
    if setup.live && !live_existing(&setup.data, LIVE_STRICT, "subscription",
        "id", getp(&setup.idmap, "subscription01"), || Ok(ja(vec![jo(vec![("id", getp(&setup.idmap, "subscription01"))])])))
    {
        return;
    }

    // Bootstrap entity data from existing test data (no create step in flow).
    let subscription_ref01_data_raw = vs::items(&to_map(&getpath(&["existing", "subscription"], &setup.data)));
    let subscription_ref01_data = to_map(&vs::get_elem(
        &vs::get_elem(&subscription_ref01_data_raw, &Value::Num(0.0), Value::Noval),
        &Value::Num(1.0),
        Value::Noval,
    ));
    if setup.live {
        live_pace();
    }
    // LOAD
    let subscription_ref01_ent = client.subscription(Value::Noval);
    let subscription_ref01_match_dt0 = jo(vec![("id", getp(&subscription_ref01_data, "id"))]);
    setp(&subscription_ref01_match_dt0, "account_id", match getp(&setup.idmap, "account_id") {
            v if v.is_nullish() => getp(&setup.idmap, "account01"),
            v => v,
        });
    let subscription_ref01_data_dt0_loaded = subscription_ref01_ent
        .load(subscription_ref01_match_dt0.clone(), Value::Noval)
        .expect("load failed");
    let subscription_ref01_data_dt0_load_result = to_map(&subscription_ref01_data_dt0_loaded.data(None));
    assert!(
        matches!(subscription_ref01_data_dt0_load_result, Value::Map(_)),
        "expected load result to be a map"
    );
    assert!(live_same_id(&getp(&subscription_ref01_data_dt0_load_result, "id"), &getp(&subscription_ref01_data, "id")), "expected load result id to match");

        return;
    }

    if setup.live {
        for live_key in ["account01"] {
            if setup.synthetic_only || getp(&setup.idmap, live_key).is_noval() {
                live_miss(LIVE_STRICT, &format!("Live entity test blocked: needs {} via BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID", live_key));
                return;
            }
        }
    }
    if setup.live {
        live_miss(LIVE_STRICT, "Live entity test blocked: the flow updates a subscription record it did not create");
        return;
    }
    let client = setup.client.clone();

    // Bootstrap entity data from existing test data (no create step in flow).
    let subscription_ref01_data_raw = vs::items(&to_map(&getpath(&["existing", "subscription"], &setup.data)));
    let subscription_ref01_data = to_map(&vs::get_elem(
        &vs::get_elem(&subscription_ref01_data_raw, &Value::Num(0.0), Value::Noval),
        &Value::Num(1.0),
        Value::Noval,
    ));
    if setup.live {
        live_pace();
    }
    // UPDATE
    let subscription_ref01_ent = client.subscription(Value::Noval);
    let subscription_ref01_data_up0_up = Value::empty_map();
    setp(&subscription_ref01_data_up0_up, "id", getp(&subscription_ref01_data, "id"));
    setp(&subscription_ref01_data_up0_up, "account_id", getp(&setup.idmap, "account_id"));

    let subscription_ref01_markdef_up0_name = "createdAt";
    let subscription_ref01_markdef_up0_value = format!("Mark01-subscription_ref01_{}", setup.now);
    setp(
        &subscription_ref01_data_up0_up,
        subscription_ref01_markdef_up0_name,
        Value::str(subscription_ref01_markdef_up0_value.clone()),
    );

    let subscription_ref01_resdata_up0_result = subscription_ref01_ent
        .update(subscription_ref01_data_up0_up.clone(), Value::Noval)
        .expect("update failed");
    let subscription_ref01_resdata_up0 = to_map(&subscription_ref01_resdata_up0_result.data(None));
    assert!(
        matches!(subscription_ref01_resdata_up0, Value::Map(_)),
        "expected update result to be a map"
    );
    assert!(live_same_id(&getp(&subscription_ref01_resdata_up0, "id"), &getp(&subscription_ref01_data_up0_up, "id")), "expected update result id to match");
    assert_eq!(
        getp(&subscription_ref01_resdata_up0, subscription_ref01_markdef_up0_name),
        Value::str(subscription_ref01_markdef_up0_value.clone()),
        "expected {} to be updated",
        subscription_ref01_markdef_up0_name
    );

    if setup.live {
        live_pace();
    }
    // LOAD
    let subscription_ref01_match_dt0 = jo(vec![("id", getp(&subscription_ref01_data, "id"))]);
    setp(&subscription_ref01_match_dt0, "account_id", match getp(&setup.idmap, "account_id") {
            v if v.is_nullish() => getp(&setup.idmap, "account01"),
            v => v,
        });
    let subscription_ref01_data_dt0_loaded = subscription_ref01_ent
        .load(subscription_ref01_match_dt0.clone(), Value::Noval)
        .expect("load failed");
    let subscription_ref01_data_dt0_load_result = to_map(&subscription_ref01_data_dt0_loaded.data(None));
    assert!(
        matches!(subscription_ref01_data_dt0_load_result, Value::Map(_)),
        "expected load result to be a map"
    );
    assert!(live_same_id(&getp(&subscription_ref01_data_dt0_load_result, "id"), &getp(&subscription_ref01_data, "id")), "expected load result id to match");

}

fn subscription_basic_setup(extra: Value) -> EntityTestSetup {
    load_env_local();

    let mut entity_data_file = manifest_dir();
    entity_data_file.push("..");
    entity_data_file.push(".sdk");
    entity_data_file.push("test");
    entity_data_file.push("entity");
    entity_data_file.push("subscription");
    entity_data_file.push("SubscriptionTestData.json");

    let entity_data = read_json(&entity_data_file);

    let options = jo(vec![("entity", getp(&entity_data, "existing"))]);

    let client = test_sdk(options, extra.clone());

    // Generate idmap via transform, matching the TS pattern.
    let idmap = vs::transform(
        &ja(vec![Value::str("subscription01"), Value::str("subscription02"), Value::str("subscription03"), Value::str("account01"), Value::str("account02"), Value::str("account03")]),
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
    let entid_env_raw = std::env::var("BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID").unwrap_or_default();
    let idmap_overridden =
        !entid_env_raw.trim().is_empty() && entid_env_raw.trim().starts_with('{');

    let env = env_override(jo(vec![
        ("BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID", idmap.clone()),
        ("BLUEFIN_PAYCONEX_TEST_LIVE", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_TEST_EXPLAIN", Value::str("FALSE")),
        ("BLUEFIN_PAYCONEX_APIKEY", Value::str("")),
        ("BLUEFIN_PAYCONEX_SECRET", Value::str("")),
    ]));

    let idmap_resolved = match to_map(&getp(&env, "BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID")) {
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
