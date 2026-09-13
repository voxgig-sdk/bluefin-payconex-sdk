# IFrameInstance entity test

import json
import os
import time

import pytest

from bluefinpayconex_sdk.utility.voxgig_struct import voxgig_struct as vs
from bluefinpayconex_sdk import BluefinPayconexSDK
from bluefinpayconex_sdk.core import helpers

_TEST_DIR = os.path.dirname(os.path.abspath(__file__))
from test import runner


class TestIFrameInstanceEntity:

    def test_should_create_instance(self):
        testsdk = BluefinPayconexSDK.test(None, None)
        ent = testsdk.IFrameInstance(None)
        assert ent is not None

    def test_should_run_basic_flow(self):
        setup = _i_frame_instance_basic_setup(None)
        # Per-op sdk-test-control.json skip — basic test exercises a flow with
        # multiple ops; skipping any one skips the whole flow (steps depend
        # on each other).
        _live = setup.get("live", False)
        for _op in ["load"]:
            _skip, _reason = runner.is_control_skipped("entityOp", "i_frame_instance." + _op, "live" if _live else "unit")
            if _skip:
                pytest.skip(_reason or "skipped via sdk-test-control.json")
                return
        # The basic flow consumes synthetic IDs from the fixture. In live mode
        # without an *_ENTID env override, those IDs hit the live API and 4xx.
        if setup.get("synthetic_only"):
            pytest.skip("live entity test uses synthetic IDs from fixture — "
                        "set BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID JSON to run live")
        client = setup["client"]

        # Bootstrap entity data from existing test data.
        i_frame_instance_ref01_data_raw = vs.items(helpers.to_map(
            vs.getpath(setup["data"], "existing.i_frame_instance")))
        i_frame_instance_ref01_data = None
        if len(i_frame_instance_ref01_data_raw) > 0:
            i_frame_instance_ref01_data = helpers.to_map(i_frame_instance_ref01_data_raw[0][1])

        # LOAD
        i_frame_instance_ref01_ent = client.IFrameInstance(None)
        i_frame_instance_ref01_match_dt0 = {
            "id": i_frame_instance_ref01_data["id"],
        }
        i_frame_instance_ref01_data_dt0_loaded = i_frame_instance_ref01_ent.load(i_frame_instance_ref01_match_dt0, None)
        i_frame_instance_ref01_data_dt0_load_result = helpers.to_map(runner.entity_data(i_frame_instance_ref01_data_dt0_loaded))
        assert i_frame_instance_ref01_data_dt0_load_result is not None
        assert i_frame_instance_ref01_data_dt0_load_result["id"] == i_frame_instance_ref01_data["id"]



def _i_frame_instance_basic_setup(extra):
    runner.load_env_local()

    entity_data_file = os.path.join(_TEST_DIR, "../../.sdk/test/entity/i_frame_instance/IFrameInstanceTestData.json")
    with open(entity_data_file, "r") as f:
        entity_data_source = f.read()

    entity_data = json.loads(entity_data_source)

    options = {}
    options["entity"] = entity_data.get("existing")

    client = BluefinPayconexSDK.test(options, extra)

    # Generate idmap via transform.
    idmap = vs.transform(
        ["i_frame_instance01", "i_frame_instance02", "i_frame_instance03", "account01", "account02", "account03", "payment_iframe01", "payment_iframe02", "payment_iframe03"],
        {
            "`$PACK`": ["", {
                "`$KEY`": "`$COPY`",
                "`$VAL`": ["`$FORMAT`", "upper", "`$COPY`"],
            }],
        }
    )

    # Detect ENTID env override before envOverride consumes it. When live
    # mode is on without a real override, the basic test runs against synthetic
    # IDs from the fixture and 4xx's. We surface this so the test can skip.
    _entid_env_raw = os.environ.get(
        "BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID")
    _idmap_overridden = _entid_env_raw is not None and _entid_env_raw.strip().startswith("{")

    env = runner.env_override({
        "BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID": idmap,
        "BLUEFIN_PAYCONEX_TEST_LIVE": "FALSE",
        "BLUEFIN_PAYCONEX_TEST_EXPLAIN": "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY": "",
    })

    idmap_resolved = helpers.to_map(
        env.get("BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID"))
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
