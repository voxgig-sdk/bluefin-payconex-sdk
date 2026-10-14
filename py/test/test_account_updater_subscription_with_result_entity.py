# AccountUpdaterSubscriptionWithResult entity test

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


class TestAccountUpdaterSubscriptionWithResultEntity:

    def test_should_create_instance(self):
        testsdk = BluefinPayconexSDK.test(None, None)
        ent = testsdk.AccountUpdaterSubscriptionWithResult(None)
        assert ent is not None

    def test_should_refuse_an_invalid_request(self):
        if "validate" not in (shared_config().get("feature") or {}):
            pytest.skip("feature not present in this SDK: validate")
        client = BluefinPayconexSDK.test(
            None, {"feature": {"validate": {"active": True}}})
        with pytest.raises(Exception) as err:
            client.AccountUpdaterSubscriptionWithResult(None).load({"account_id": 1, "subscription_id": "x"}, None)
        assert "validate_failed" == getattr(err.value, "code", None)

    def test_should_run_basic_flow(self):
        setup = _account_updater_subscription_with_result_basic_setup(None)
        # Per-op sdk-test-control.json skip — basic test exercises a flow with
        # multiple ops; skipping any one skips the whole flow (steps depend
        # on each other).
        _live = setup.get("live", False)
        for _op in ["create", "update", "load"]:
            _skip, _reason = runner.is_control_skipped("entityOp", "account_updater_subscription_with_result." + _op, "live" if _live else "unit")
            if _skip:
                pytest.skip(_reason or "skipped via sdk-test-control.json")
                return
        if setup["live"]:
            for _live_key in ["account01", "subscription01"]:
                if setup.get("synthetic_only") or setup["idmap"].get(_live_key) is None:
                    runner.live_miss(LIVE_STRICT, f"Live entity test blocked: needs {_live_key} via BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID")
        client = setup["client"]

        # CREATE
        account_updater_subscription_with_result_ref01_ent = client.AccountUpdaterSubscriptionWithResult(None)
        account_updater_subscription_with_result_ref01_data = helpers.to_map(vs.getprop(
            vs.getpath(setup["data"], "new.account_updater_subscription_with_result"), "account_updater_subscription_with_result_ref01"))
        account_updater_subscription_with_result_ref01_data["account_id"] = setup["idmap"]["account01"]
        account_updater_subscription_with_result_ref01_data["subscription_id"] = setup["idmap"]["subscription01"]

        account_updater_subscription_with_result_ref01_data = helpers.to_map(runner.entity_data(account_updater_subscription_with_result_ref01_ent.create(account_updater_subscription_with_result_ref01_data, None)))
        assert account_updater_subscription_with_result_ref01_data is not None
        assert account_updater_subscription_with_result_ref01_data["id"] is not None

        # UPDATE
        account_updater_subscription_with_result_ref01_data_up0_up = {
            "id": account_updater_subscription_with_result_ref01_data["id"],
            "account_id": setup["idmap"]["account_id"],
        }

        account_updater_subscription_with_result_ref01_markdef_up0_name = "createdAt"
        account_updater_subscription_with_result_ref01_markdef_up0_value = "Mark01-account_updater_subscription_with_result_ref01_" + str(setup["now"])
        account_updater_subscription_with_result_ref01_data_up0_up[account_updater_subscription_with_result_ref01_markdef_up0_name] = account_updater_subscription_with_result_ref01_markdef_up0_value

        account_updater_subscription_with_result_ref01_resdata_up0 = helpers.to_map(runner.entity_data(account_updater_subscription_with_result_ref01_ent.update(account_updater_subscription_with_result_ref01_data_up0_up, None)))
        assert account_updater_subscription_with_result_ref01_resdata_up0 is not None
        assert account_updater_subscription_with_result_ref01_resdata_up0["id"] == account_updater_subscription_with_result_ref01_data_up0_up["id"]
        assert account_updater_subscription_with_result_ref01_resdata_up0[account_updater_subscription_with_result_ref01_markdef_up0_name] == account_updater_subscription_with_result_ref01_markdef_up0_value

        # LOAD
        account_updater_subscription_with_result_ref01_match_dt0 = {
            "id": account_updater_subscription_with_result_ref01_data["id"],
        }
        account_updater_subscription_with_result_ref01_match_dt0["account_id"] = setup["idmap"].get("account_id") or setup["idmap"].get("account01")
        account_updater_subscription_with_result_ref01_data_dt0_loaded = account_updater_subscription_with_result_ref01_ent.load(account_updater_subscription_with_result_ref01_match_dt0, None)
        account_updater_subscription_with_result_ref01_data_dt0_load_result = helpers.to_map(runner.entity_data(account_updater_subscription_with_result_ref01_data_dt0_loaded))
        assert account_updater_subscription_with_result_ref01_data_dt0_load_result is not None
        assert account_updater_subscription_with_result_ref01_data_dt0_load_result["id"] == account_updater_subscription_with_result_ref01_data["id"]



def _account_updater_subscription_with_result_basic_setup(extra):
    runner.load_env_local()

    entity_data_file = os.path.join(_TEST_DIR, "../../.sdk/test/entity/account_updater_subscription_with_result/AccountUpdaterSubscriptionWithResultTestData.json")
    with open(entity_data_file, "r", encoding="utf-8") as f:
        entity_data_source = f.read()

    entity_data = json.loads(entity_data_source)

    options = {}
    options["entity"] = entity_data.get("existing")

    client = BluefinPayconexSDK.test(options, extra)

    # Generate idmap via transform.
    idmap = vs.transform(
        ["account_updater_subscription_with_result01", "account_updater_subscription_with_result02", "account_updater_subscription_with_result03", "account01", "subscription01"],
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
        "BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID")
    _idmap_overridden = _entid_env_raw is not None and _entid_env_raw.strip().startswith("{")

    env = runner.env_override({
        "BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID": idmap,
        "BLUEFIN_PAYCONEX_TEST_LIVE": "FALSE",
        "BLUEFIN_PAYCONEX_TEST_EXPLAIN": "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY": "",
    })

    idmap_resolved = helpers.to_map(
        env.get("BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID"))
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
