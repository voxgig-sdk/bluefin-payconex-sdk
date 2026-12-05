# Iframe entity test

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


class TestIframeEntity:

    def test_should_create_instance(self):
        testsdk = BluefinPayconexSDK.test(None, None)
        ent = testsdk.Iframe(None)
        assert ent is not None

    def test_should_refuse_an_invalid_request(self):
        if "validate" not in (shared_config().get("feature") or {}):
            pytest.skip("feature not present in this SDK: validate")
        client = BluefinPayconexSDK.test(
            None, {"feature": {"validate": {"active": True}}})
        with pytest.raises(Exception) as err:
            client.Iframe(None).list({"account_id": 1}, None)
        assert "validate_failed" == getattr(err.value, "code", None)

    def test_should_take_create_route_params(self):
        client = BluefinPayconexSDK.test(None, None)
        dflt = BluefinPayconexSDK.test(None, {"params": {"account_id": "route101"}})
        for ent, data in [(client.Iframe({"account_id": "route101"}), {}), (client.Iframe(None), {"account_id": "route101"}),
                          (dflt.Iframe(None), {})]:
            assert ent.create(data, None) is ent

    def test_should_take_direct_route_params(self):
        given = {"account_id": "route101"}
        fetchdef = BluefinPayconexSDK.test(None, {"params": given}).prepare(
            {"path": "/api/v4/accounts/{accountId}/payment-iframe", "method": "GET"})
        for val in given.values():
            assert str(val) in fetchdef["url"], fetchdef["url"]

    def test_should_run_basic_flow(self):
        setup = _iframe_basic_setup(None)
        # Per-op sdk-test-control.json skip — basic test exercises a flow with
        # multiple ops; skipping any one skips the whole flow (steps depend
        # on each other).
        _live = setup.get("live", False)
        for _op in ["create", "list"]:
            _skip, _reason = runner.is_control_skipped("entityOp", "iframe." + _op, "live" if _live else "unit")
            if _skip:
                pytest.skip(_reason or "skipped via sdk-test-control.json")
                return
        if setup["live"] and os.environ.get("VOXGIG_GETONLY_GUARD") == "TRUE":
            print("LIVE STEP {\"id\":\"iframe.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe\"}")
            print("LIVE STEP {\"id\":\"iframe.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/payment-iframe/{iframeId}\"}")
            print("LIVE STEP {\"id\":\"iframe.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/payment-iframe/{iframeId}\"}")
            print("LIVE STEP {\"id\":\"iframe.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}")
            return self._run_get_only_flow(setup)

        if setup["live"]:
            for _live_key in ["account01"]:
                if setup.get("synthetic_only") or setup["idmap"].get(_live_key) is None:
                    runner.live_miss(LIVE_STRICT, f"Live entity test blocked: needs {_live_key} via BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID")
        client = setup["client"]

        if setup["live"]:
            runner.live_pace()
        # CREATE
        iframe_ref01_ent = client.Iframe(None)
        iframe_ref01_data = helpers.to_map(vs.getprop(
            vs.getpath(setup["data"], "new.iframe"), "iframe_ref01"))
        iframe_ref01_data["account_id"] = setup["idmap"]["account01"]

        iframe_ref01_data = helpers.to_map(runner.entity_data(iframe_ref01_ent.create(iframe_ref01_data, None)))
        assert iframe_ref01_data is not None
        assert iframe_ref01_data["id"] is not None

        if setup["live"]:
            runner.live_pace()
        # LIST
        iframe_ref01_match = {
            "account_id": setup["idmap"]["account01"],
        }

        iframe_ref01_list_result = iframe_ref01_ent.list(iframe_ref01_match, None)
        assert isinstance(iframe_ref01_list_result, list)

        found_item = vs.select(
            runner.entity_list_to_data(iframe_ref01_list_result),
            {"id": iframe_ref01_data["id"]})
        assert not vs.isempty(found_item)


    def _run_get_only_flow(self, setup):
        if setup["live"]:
            for _live_key, _live_ex in {"account01": "120615523104"}.items():
                if setup.get("synthetic_only") or setup["idmap"].get(_live_key) is None:
                    setup["idmap"][_live_key] = _live_ex
        client = setup["client"]

        # Bootstrap entity data from existing test data.
        iframe_ref01_data_raw = vs.items(helpers.to_map(
            vs.getpath(setup["data"], "existing.iframe")))
        iframe_ref01_data = None
        if len(iframe_ref01_data_raw) > 0:
            iframe_ref01_data = helpers.to_map(iframe_ref01_data_raw[0][1])

        if setup["live"]:
            runner.live_pace()
        # LIST
        iframe_ref01_ent = client.Iframe(None)
        iframe_ref01_match = {
            "account_id": setup["idmap"]["account01"],
        }

        iframe_ref01_list_result = iframe_ref01_ent.list(iframe_ref01_match, None)
        assert isinstance(iframe_ref01_list_result, list)



def _iframe_basic_setup(extra):
    runner.load_env_local()

    entity_data_file = os.path.join(_TEST_DIR, "../../.sdk/test/entity/iframe/IframeTestData.json")
    with open(entity_data_file, "r", encoding="utf-8") as f:
        entity_data_source = f.read()

    entity_data = json.loads(entity_data_source)

    options = {}
    options["entity"] = entity_data.get("existing")

    client = BluefinPayconexSDK.test(options, extra)

    # Generate idmap via transform.
    idmap = vs.transform(
        ["iframe01", "iframe02", "iframe03", "account01", "account02", "account03"],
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
        "BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID")
    _idmap_overridden = _entid_env_raw is not None and _entid_env_raw.strip().startswith("{")

    env = runner.env_override({
        "BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID": idmap,
        "BLUEFIN_PAYCONEX_TEST_LIVE": "FALSE",
        "BLUEFIN_PAYCONEX_TEST_EXPLAIN": "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY": "",
        "BLUEFIN_PAYCONEX_SECRET": "",
    })

    idmap_resolved = helpers.to_map(
        env.get("BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID"))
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
