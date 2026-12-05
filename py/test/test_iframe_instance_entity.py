# IframeInstance entity test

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


class TestIframeInstanceEntity:

    def test_should_create_instance(self):
        testsdk = BluefinPayconexSDK.test(None, None)
        ent = testsdk.IframeInstance(None)
        assert ent is not None

    def test_should_refuse_an_invalid_request(self):
        if "validate" not in (shared_config().get("feature") or {}):
            pytest.skip("feature not present in this SDK: validate")
        client = BluefinPayconexSDK.test(
            None, {"feature": {"validate": {"active": True}}})
        with pytest.raises(Exception) as err:
            client.IframeInstance(None).load({"account_id": 1, "id": "x", "payment_iframe_id": "x"}, None)
        assert "validate_failed" == getattr(err.value, "code", None)

    def test_should_take_create_route_params(self):
        client = BluefinPayconexSDK.test(None, None)
        dflt = BluefinPayconexSDK.test(None, {"params": {"account_id": "route101", "payment_iframe_id": "route102"}})
        for ent, data in [(client.IframeInstance({"account_id": "route101", "payment_iframe_id": "route102"}), {}), (client.IframeInstance(None), {"account_id": "route101", "payment_iframe_id": "route102"}),
                          (dflt.IframeInstance(None), {})]:
            assert ent.create(data, None) is ent

    def test_should_take_direct_route_params(self):
        given = {"account_id": "route101", "payment_iframe_id": "route102"}
        fetchdef = BluefinPayconexSDK.test(None, {"params": given}).prepare(
            {"path": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init", "method": "GET"})
        for val in given.values():
            assert str(val) in fetchdef["url"], fetchdef["url"]

    def test_should_run_basic_flow(self):
        setup = _iframe_instance_basic_setup(None)
        # Per-op sdk-test-control.json skip — basic test exercises a flow with
        # multiple ops; skipping any one skips the whole flow (steps depend
        # on each other).
        _live = setup.get("live", False)
        for _op in ["create", "load"]:
            _skip, _reason = runner.is_control_skipped("entityOp", "iframe_instance." + _op, "live" if _live else "unit")
            if _skip:
                pytest.skip(_reason or "skipped via sdk-test-control.json")
                return
        if setup["live"] and os.environ.get("VOXGIG_GETONLY_GUARD") == "TRUE":
            print("LIVE STEP {\"id\":\"iframe_instance.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init\"}")
            print("LIVE STEP {\"id\":\"iframe_instance.load.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: reads a record only iframe_instance.create.0 gives\"}")
            pytest.skip("Live coverage incomplete: iframe_instance.create.0 excluded (GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init); iframe_instance.load.1 excluded (GET-only live run: reads a record only iframe_instance.create.0 gives)")

        if setup["live"]:
            for _live_key in ["account01", "payment_iframe01"]:
                if setup.get("synthetic_only") or setup["idmap"].get(_live_key) is None:
                    runner.live_miss(LIVE_STRICT, f"Live entity test blocked: needs {_live_key} via BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID")
        client = setup["client"]

        if setup["live"]:
            runner.live_pace()
        # CREATE
        iframe_instance_ref01_ent = client.IframeInstance(None)
        iframe_instance_ref01_data = helpers.to_map(vs.getprop(
            vs.getpath(setup["data"], "new.iframe_instance"), "iframe_instance_ref01"))
        iframe_instance_ref01_data["account_id"] = setup["idmap"]["account01"]
        iframe_instance_ref01_data["payment_iframe_id"] = setup["idmap"]["payment_iframe01"]

        iframe_instance_ref01_data = helpers.to_map(runner.entity_data(iframe_instance_ref01_ent.create(iframe_instance_ref01_data, None)))
        assert iframe_instance_ref01_data is not None
        assert iframe_instance_ref01_data["id"] is not None

        if setup["live"]:
            runner.live_pace()
        # LOAD
        iframe_instance_ref01_match_dt0 = {
            "id": iframe_instance_ref01_data["id"],
        }
        iframe_instance_ref01_match_dt0["account_id"] = setup["idmap"].get("account_id") or setup["idmap"].get("account01")
        iframe_instance_ref01_match_dt0["payment_iframe_id"] = setup["idmap"].get("payment_iframe_id") or setup["idmap"].get("payment_iframe01")
        iframe_instance_ref01_data_dt0_loaded = iframe_instance_ref01_ent.load(iframe_instance_ref01_match_dt0, None)
        iframe_instance_ref01_data_dt0_load_result = helpers.to_map(runner.entity_data(iframe_instance_ref01_data_dt0_loaded))
        assert iframe_instance_ref01_data_dt0_load_result is not None
        if not setup["live"]:
            assert runner.live_same_id(iframe_instance_ref01_data_dt0_load_result.get("id"), iframe_instance_ref01_data["id"])



def _iframe_instance_basic_setup(extra):
    runner.load_env_local()

    entity_data_file = os.path.join(_TEST_DIR, "../../.sdk/test/entity/iframe_instance/IframeInstanceTestData.json")
    with open(entity_data_file, "r", encoding="utf-8") as f:
        entity_data_source = f.read()

    entity_data = json.loads(entity_data_source)

    options = {}
    options["entity"] = entity_data.get("existing")

    client = BluefinPayconexSDK.test(options, extra)

    # Generate idmap via transform.
    idmap = vs.transform(
        ["iframe_instance01", "iframe_instance02", "iframe_instance03", "account01", "account02", "account03", "payment_iframe01"],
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
        "BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID")
    _idmap_overridden = _entid_env_raw is not None and _entid_env_raw.strip().startswith("{")

    env = runner.env_override({
        "BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID": idmap,
        "BLUEFIN_PAYCONEX_TEST_LIVE": "FALSE",
        "BLUEFIN_PAYCONEX_TEST_EXPLAIN": "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY": "",
        "BLUEFIN_PAYCONEX_SECRET": "",
    })

    idmap_resolved = helpers.to_map(
        env.get("BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID"))
    if idmap_resolved is None:
        idmap_resolved = helpers.to_map(idmap)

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
