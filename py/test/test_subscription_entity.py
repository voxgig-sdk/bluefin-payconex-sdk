# Subscription entity test

import json
import os
import time

import pytest

from bluefinpayconex_sdk.utility.voxgig_struct import voxgig_struct as vs
from bluefinpayconex_sdk import BluefinPayconexSDK
from bluefinpayconex_sdk.core import helpers
from bluefinpayconex_sdk.config import shared_config
from bluefinpayconex_sdk.feature.base_feature import BluefinPayconexBaseFeature

_TEST_DIR = os.path.dirname(os.path.abspath(__file__))
from test import runner



# main.kit.test.live.strict is true (the default is true): a live
# request that fails, or a live test missing an input it needs,
# fails the test.
# An account with no record for a test to read skips it either way.
LIVE_STRICT = True


class TestSubscriptionEntity:

    def test_should_create_instance(self):
        testsdk = BluefinPayconexSDK.test(None, None)
        ent = testsdk.Subscription(None)
        assert ent is not None

    def test_should_refuse_an_invalid_request(self):
        if "validate" not in (shared_config().get("feature") or {}):
            pytest.skip("feature not present in this SDK: validate")
        client = BluefinPayconexSDK.test(
            None, {"feature": {"validate": {"active": True}}})
        with pytest.raises(Exception) as err:
            client.Subscription(None).load({"account_id": 1, "id": "x"}, None)
        assert "validate_failed" == getattr(err.value, "code", None)

    def test_should_run_basic_flow(self):
        setup = _subscription_basic_setup(None)
        # Per-op sdk-test-control.json skip — basic test exercises a flow with
        # multiple ops; skipping any one skips the whole flow (steps depend
        # on each other).
        _live = setup.get("live", False)
        for _op in ["update", "load"]:
            _skip, _reason = runner.is_control_skipped("entityOp", "subscription." + _op, "live" if _live else "unit")
            if _skip:
                pytest.skip(_reason or "skipped via sdk-test-control.json")
                return
        if setup["live"] and os.environ.get("VOXGIG_GETONLY_GUARD") == "TRUE":
            print("LIVE STEP {\"id\":\"subscription.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}\"}")
            return self._run_get_only_flow(setup)

        if setup["live"]:
            for _live_key in ["account01"]:
                if setup.get("synthetic_only") or setup["idmap"].get(_live_key) is None:
                    runner.live_miss(LIVE_STRICT, f"Live entity test blocked: needs {_live_key} via BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID")
        if setup["live"]:
            runner.live_miss(LIVE_STRICT, "Live entity test blocked: " + "the flow updates a subscription record it did not create")
        client = setup["client"]

        # Bootstrap entity data from existing test data.
        subscription_ref01_data_raw = vs.items(helpers.to_map(
            vs.getpath(setup["data"], "existing.subscription")))
        subscription_ref01_data = None
        if len(subscription_ref01_data_raw) > 0:
            subscription_ref01_data = helpers.to_map(subscription_ref01_data_raw[0][1])

        if setup["live"]:
            runner.live_pace()
        # UPDATE
        subscription_ref01_ent = client.Subscription(None)
        subscription_ref01_data_up0_up = {
            "id": subscription_ref01_data["id"],
            "account_id": setup["idmap"]["account_id"],
        }

        subscription_ref01_markdef_up0_name = "createdAt"
        subscription_ref01_markdef_up0_value = "Mark01-subscription_ref01_" + str(setup["now"])
        subscription_ref01_data_up0_up[subscription_ref01_markdef_up0_name] = subscription_ref01_markdef_up0_value

        subscription_ref01_resdata_up0 = helpers.to_map(runner.entity_data(subscription_ref01_ent.update(subscription_ref01_data_up0_up, None)))
        assert subscription_ref01_resdata_up0 is not None
        assert runner.live_same_id(subscription_ref01_resdata_up0.get("id"), subscription_ref01_data_up0_up["id"])
        assert subscription_ref01_resdata_up0[subscription_ref01_markdef_up0_name] == subscription_ref01_markdef_up0_value

        if setup["live"]:
            runner.live_pace()
        # LOAD
        subscription_ref01_match_dt0 = {
            "id": subscription_ref01_data["id"],
        }
        subscription_ref01_match_dt0["account_id"] = setup["idmap"].get("account_id") or setup["idmap"].get("account01")
        subscription_ref01_data_dt0_loaded = subscription_ref01_ent.load(subscription_ref01_match_dt0, None)
        subscription_ref01_data_dt0_load_result = helpers.to_map(runner.entity_data(subscription_ref01_data_dt0_loaded))
        assert subscription_ref01_data_dt0_load_result is not None
        assert runner.live_same_id(subscription_ref01_data_dt0_load_result.get("id"), subscription_ref01_data["id"])


    def _run_get_only_flow(self, setup):
        if setup["live"]:
            for _live_key, _live_ex in {"account01": 120615523104, "subscription01": "css_42ffe2fd59e74d719970f1c966430323"}.items():
                if setup.get("synthetic_only") or setup["idmap"].get(_live_key) is None:
                    setup["idmap"][_live_key] = _live_ex
        client = setup["client"]
        if setup["live"]:
            runner.live_existing(setup, LIVE_STRICT, "subscription",
                                 lambda: [{"id": setup["idmap"].get("subscription01")}], "id", setup["idmap"].get("subscription01"))

        # Bootstrap entity data from existing test data.
        subscription_ref01_data_raw = vs.items(helpers.to_map(
            vs.getpath(setup["data"], "existing.subscription")))
        subscription_ref01_data = None
        if len(subscription_ref01_data_raw) > 0:
            subscription_ref01_data = helpers.to_map(subscription_ref01_data_raw[0][1])

        if setup["live"]:
            runner.live_pace()
        # LOAD
        subscription_ref01_ent = client.Subscription(None)
        subscription_ref01_match_dt0 = {
            "id": subscription_ref01_data["id"],
        }
        subscription_ref01_match_dt0["account_id"] = setup["idmap"].get("account_id") or setup["idmap"].get("account01")
        subscription_ref01_data_dt0_loaded = subscription_ref01_ent.load(subscription_ref01_match_dt0, None)
        subscription_ref01_data_dt0_load_result = helpers.to_map(runner.entity_data(subscription_ref01_data_dt0_loaded))
        assert subscription_ref01_data_dt0_load_result is not None
        assert runner.live_same_id(subscription_ref01_data_dt0_load_result.get("id"), subscription_ref01_data["id"])



def _subscription_basic_setup(extra):
    runner.load_env_local()

    entity_data_file = os.path.join(_TEST_DIR, "../../.sdk/test/entity/subscription/SubscriptionTestData.json")
    with open(entity_data_file, "r", encoding="utf-8") as f:
        entity_data_source = f.read()

    entity_data = json.loads(entity_data_source)

    options = {}
    options["entity"] = entity_data.get("existing")

    client = BluefinPayconexSDK.test(options, extra)

    # Generate idmap via transform.
    idmap = vs.transform(
        ["subscription01", "subscription02", "subscription03", "account01", "account02", "account03"],
        {
            "`$PACK`": ["", {
                "`$KEY`": "`$COPY`",
                "`$VAL`": ["`$FORMAT`", "upper", "`$COPY`"],
            }],
        }
    )

    # Whether *_ENTID supplied the idmap, read before env_override consumes
    # it: without it, the ids a live flow binds are the fixture's synthetic ones.
    _entid_env_raw = os.environ.get(
        "BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID")
    _idmap_overridden = _entid_env_raw is not None and _entid_env_raw.strip().startswith("{")

    env = runner.env_override({
        "BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID": idmap,
        "BLUEFIN_PAYCONEX_TEST_LIVE": "FALSE",
        "BLUEFIN_PAYCONEX_TEST_EXPLAIN": "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY": "",
        "BLUEFIN_PAYCONEX_SECRET": "",
    })

    idmap_resolved = helpers.to_map(
        env.get("BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"))
    if idmap_resolved is None:
        idmap_resolved = helpers.to_map(idmap)
    if idmap_resolved.get("account_id") is None:
        idmap_resolved["account_id"] = idmap_resolved.get("account01")

    if env.get("BLUEFIN_PAYCONEX_TEST_LIVE") == "TRUE":
        merged_opts = vs.merge([
            # FIRST, so the generated fields below win: sdk-test-control.json's
            # test.client.options adds to the live client, it does not
            # redirect it.
            runner.live_client_options(),
            {
                "apikey": env.get("BLUEFIN_PAYCONEX_APIKEY"),
                "secret": env.get("BLUEFIN_PAYCONEX_SECRET"),
            },
            extra or {},
        ])
        client = BluefinPayconexSDK(helpers.to_map(merged_opts))

    _live = env.get("BLUEFIN_PAYCONEX_TEST_LIVE") == "TRUE"
    return {
        "client": client,
        "data": entity_data,
        "idmap": idmap_resolved,
        "env": env,
        "explain": env.get("BLUEFIN_PAYCONEX_TEST_EXPLAIN") == "TRUE",
        "live": _live,
        "synthetic_only": _live and not _idmap_overridden,
        "now": int(time.time() * 1000),
    }
