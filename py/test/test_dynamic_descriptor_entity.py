# DynamicDescriptor entity test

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


class TestDynamicDescriptorEntity:

    def test_should_create_instance(self):
        testsdk = BluefinPayconexSDK.test(None, None)
        ent = testsdk.DynamicDescriptor(None)
        assert ent is not None

    def test_should_refuse_an_invalid_request(self):
        if "validate" not in (shared_config().get("feature") or {}):
            pytest.skip("feature not present in this SDK: validate")
        client = BluefinPayconexSDK.test(
            None, {"feature": {"validate": {"active": True}}})
        with pytest.raises(Exception) as err:
            client.DynamicDescriptor(None).list({"account_id": 1}, None)
        assert "validate_failed" == getattr(err.value, "code", None)

    def test_should_take_create_route_params(self):
        client = BluefinPayconexSDK.test(None, None)
        dflt = BluefinPayconexSDK.test(None, {"params": {"account_id": "route101"}})
        for ent, data in [(client.DynamicDescriptor({"account_id": "route101"}), {}), (client.DynamicDescriptor(None), {"account_id": "route101"}),
                          (dflt.DynamicDescriptor(None), {})]:
            assert ent.create(data, None) is ent

    def test_should_take_direct_route_params(self):
        given = {"account_id": "route101"}
        fetchdef = BluefinPayconexSDK.test(None, {"params": given}).prepare(
            {"path": "/api/v4/accounts/{accountId}/dynamic_descriptors", "method": "GET"})
        for val in given.values():
            assert str(val) in fetchdef["url"], fetchdef["url"]

    def test_should_run_basic_flow(self):
        setup = _dynamic_descriptor_basic_setup(None)
        # Per-op sdk-test-control.json skip — basic test exercises a flow with
        # multiple ops; skipping any one skips the whole flow (steps depend
        # on each other).
        _live = setup.get("live", False)
        for _op in ["create", "list", "update", "load", "remove"]:
            _skip, _reason = runner.is_control_skipped("entityOp", "dynamic_descriptor." + _op, "live" if _live else "unit")
            if _skip:
                pytest.skip(_reason or "skipped via sdk-test-control.json")
                return
        if setup["live"] and os.environ.get("VOXGIG_GETONLY_GUARD") == "TRUE":
            print("LIVE STEP {\"id\":\"dynamic_descriptor.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/dynamic_descriptors\"}")
            print("LIVE STEP {\"id\":\"dynamic_descriptor.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}")
            print("LIVE STEP {\"id\":\"dynamic_descriptor.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}")
            print("LIVE STEP {\"id\":\"dynamic_descriptor.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}")
            return self._run_get_only_flow(setup)

        if setup["live"]:
            for _live_key in ["account01"]:
                if setup.get("synthetic_only") or setup["idmap"].get(_live_key) is None:
                    runner.live_miss(LIVE_STRICT, f"Live entity test blocked: needs {_live_key} via BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID")
        client = setup["client"]

        if setup["live"]:
            runner.live_pace()
        # CREATE
        dynamic_descriptor_ref01_ent = client.DynamicDescriptor(None)
        dynamic_descriptor_ref01_data = helpers.to_map(vs.getprop(
            vs.getpath(setup["data"], "new.dynamic_descriptor"), "dynamic_descriptor_ref01"))
        dynamic_descriptor_ref01_data["account_id"] = setup["idmap"]["account01"]

        dynamic_descriptor_ref01_data = helpers.to_map(runner.entity_data(dynamic_descriptor_ref01_ent.create(dynamic_descriptor_ref01_data, None)))
        assert dynamic_descriptor_ref01_data is not None
        assert dynamic_descriptor_ref01_data["id"] is not None

        if setup["live"]:
            runner.live_pace()
        # LIST
        dynamic_descriptor_ref01_match = {
            "account_id": setup["idmap"]["account01"],
        }

        dynamic_descriptor_ref01_list_result = dynamic_descriptor_ref01_ent.list(dynamic_descriptor_ref01_match, None)
        assert isinstance(dynamic_descriptor_ref01_list_result, list)

        found_item = vs.select(
            runner.entity_list_to_data(dynamic_descriptor_ref01_list_result),
            {"id": dynamic_descriptor_ref01_data["id"]})
        assert not vs.isempty(found_item)

        if setup["live"]:
            runner.live_pace()
        # UPDATE
        dynamic_descriptor_ref01_data_up0_up = {
            "id": dynamic_descriptor_ref01_data["id"],
            "account_id": setup["idmap"]["account_id"],
        }

        dynamic_descriptor_ref01_markdef_up0_name = "city"
        dynamic_descriptor_ref01_markdef_up0_value = "Mark01-dynamic_descriptor_ref01_" + str(setup["now"])
        dynamic_descriptor_ref01_data_up0_up[dynamic_descriptor_ref01_markdef_up0_name] = dynamic_descriptor_ref01_markdef_up0_value

        dynamic_descriptor_ref01_resdata_up0 = helpers.to_map(runner.entity_data(dynamic_descriptor_ref01_ent.update(dynamic_descriptor_ref01_data_up0_up, None)))
        assert dynamic_descriptor_ref01_resdata_up0 is not None
        assert runner.live_same_id(dynamic_descriptor_ref01_resdata_up0.get("id"), dynamic_descriptor_ref01_data_up0_up["id"])
        assert dynamic_descriptor_ref01_resdata_up0[dynamic_descriptor_ref01_markdef_up0_name] == dynamic_descriptor_ref01_markdef_up0_value

        if setup["live"]:
            runner.live_pace()
        # LOAD
        dynamic_descriptor_ref01_match_dt0 = {
            "id": dynamic_descriptor_ref01_data["id"],
        }
        dynamic_descriptor_ref01_match_dt0["account_id"] = setup["idmap"].get("account_id") or setup["idmap"].get("account01")
        dynamic_descriptor_ref01_data_dt0_loaded = dynamic_descriptor_ref01_ent.load(dynamic_descriptor_ref01_match_dt0, None)
        dynamic_descriptor_ref01_data_dt0_load_result = helpers.to_map(runner.entity_data(dynamic_descriptor_ref01_data_dt0_loaded))
        assert dynamic_descriptor_ref01_data_dt0_load_result is not None
        assert runner.live_same_id(dynamic_descriptor_ref01_data_dt0_load_result.get("id"), dynamic_descriptor_ref01_data["id"])

        if setup["live"]:
            runner.live_pace()
        # REMOVE
        dynamic_descriptor_ref01_match_rm0 = {
            "id": dynamic_descriptor_ref01_data["id"],
        }
        dynamic_descriptor_ref01_match_rm0["account_id"] = setup["idmap"].get("account_id") or setup["idmap"].get("account01")
        dynamic_descriptor_ref01_ent.remove(dynamic_descriptor_ref01_match_rm0, None)

        if setup["live"]:
            runner.live_pace()
        # LIST
        dynamic_descriptor_ref01_match_rt0 = {
            "account_id": setup["idmap"]["account01"],
        }

        dynamic_descriptor_ref01_list_rt0_result = dynamic_descriptor_ref01_ent.list(dynamic_descriptor_ref01_match_rt0, None)
        assert isinstance(dynamic_descriptor_ref01_list_rt0_result, list)

        not_found_item = vs.select(
            runner.entity_list_to_data(dynamic_descriptor_ref01_list_rt0_result),
            {"id": dynamic_descriptor_ref01_data["id"]})
        assert vs.isempty(not_found_item)


    def _run_get_only_flow(self, setup):
        if setup["live"]:
            for _live_key, _live_ex in {"account01": 180000027666}.items():
                if setup.get("synthetic_only") or setup["idmap"].get(_live_key) is None:
                    setup["idmap"][_live_key] = _live_ex
        client = setup["client"]
        if setup["live"]:
            _live_id = None if setup.get("synthetic_only") else setup["idmap"].get("dynamic_descriptor01")
            if _live_id is None:
                _live_id = "ddesc_1669911404412ae74cd5eef8f463495d6b"
            runner.live_pace()
            runner.live_existing(setup, LIVE_STRICT, "dynamic_descriptor",
                                 lambda: client.DynamicDescriptor(None).list({"account_id": setup["idmap"].get("account01")}, None),
                                 "id", _live_id)

        # Bootstrap entity data from existing test data.
        dynamic_descriptor_ref01_data_raw = vs.items(helpers.to_map(
            vs.getpath(setup["data"], "existing.dynamic_descriptor")))
        dynamic_descriptor_ref01_data = None
        if len(dynamic_descriptor_ref01_data_raw) > 0:
            dynamic_descriptor_ref01_data = helpers.to_map(dynamic_descriptor_ref01_data_raw[0][1])

        if setup["live"]:
            runner.live_pace()
        # LIST
        dynamic_descriptor_ref01_ent = client.DynamicDescriptor(None)
        dynamic_descriptor_ref01_match = {
            "account_id": setup["idmap"]["account01"],
        }

        dynamic_descriptor_ref01_list_result = dynamic_descriptor_ref01_ent.list(dynamic_descriptor_ref01_match, None)
        assert isinstance(dynamic_descriptor_ref01_list_result, list)

        if setup["live"]:
            runner.live_pace()
        # LOAD
        dynamic_descriptor_ref01_match_dt0 = {
            "id": dynamic_descriptor_ref01_data["id"],
        }
        dynamic_descriptor_ref01_match_dt0["account_id"] = setup["idmap"].get("account_id") or setup["idmap"].get("account01")
        dynamic_descriptor_ref01_data_dt0_loaded = dynamic_descriptor_ref01_ent.load(dynamic_descriptor_ref01_match_dt0, None)
        dynamic_descriptor_ref01_data_dt0_load_result = helpers.to_map(runner.entity_data(dynamic_descriptor_ref01_data_dt0_loaded))
        assert dynamic_descriptor_ref01_data_dt0_load_result is not None
        assert runner.live_same_id(dynamic_descriptor_ref01_data_dt0_load_result.get("id"), dynamic_descriptor_ref01_data["id"])



def _dynamic_descriptor_basic_setup(extra):
    runner.load_env_local()

    entity_data_file = os.path.join(_TEST_DIR, "../../.sdk/test/entity/dynamic_descriptor/DynamicDescriptorTestData.json")
    with open(entity_data_file, "r", encoding="utf-8") as f:
        entity_data_source = f.read()

    entity_data = json.loads(entity_data_source)

    options = {}
    options["entity"] = entity_data.get("existing")

    client = BluefinPayconexSDK.test(options, extra)

    # Generate idmap via transform.
    idmap = vs.transform(
        ["dynamic_descriptor01", "dynamic_descriptor02", "dynamic_descriptor03", "account01", "account02", "account03"],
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
        "BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID")
    _idmap_overridden = _entid_env_raw is not None and _entid_env_raw.strip().startswith("{")

    env = runner.env_override({
        "BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID": idmap,
        "BLUEFIN_PAYCONEX_TEST_LIVE": "FALSE",
        "BLUEFIN_PAYCONEX_TEST_EXPLAIN": "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY": "",
        "BLUEFIN_PAYCONEX_SECRET": "",
    })

    idmap_resolved = helpers.to_map(
        env.get("BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"))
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
