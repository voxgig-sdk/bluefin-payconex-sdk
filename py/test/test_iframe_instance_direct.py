# IframeInstance direct test

import json
import os
import pytest

from bluefinpayconex_sdk.utility.voxgig_struct import voxgig_struct as vs
from bluefinpayconex_sdk import BluefinPayconexSDK
from bluefinpayconex_sdk.core import helpers
from test import runner


# main.kit.test.live.strict is true (the default is true): a live
# request that fails, or a live test missing an input it needs,
# fails the test.
# An account with no record for a test to read skips it either way.
LIVE_STRICT = True


def _live_ok(result):
    status = helpers.to_int(result.get("status"))
    return result.get("err") is None and bool(result.get("ok")) and 200 <= status < 300


class TestIframeInstanceDirect:

    def test_should_direct_load_iframe_instance(self):
        setup = _iframe_instance_direct_setup({"id": "direct01"})
        _skip, _reason = runner.is_control_skipped("direct", "direct-load-iframe_instance", "live" if setup["live"] else "unit")
        if _skip:
            pytest.skip(_reason or "skipped via sdk-test-control.json")
            return
        if setup["live"]:
            runner.live_pace()
        client = setup["client"]

        params = {}
        query = {}
        if setup["live"]:
            params["account_id"] = 120615523104
            params["id"] = "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9"
            params["payment_iframe_id"] = "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9"
            pass
        else:
            params["account_id"] = "direct01"
            params["id"] = "direct02"
            params["payment_iframe_id"] = "direct03"
            pass

        result = client.direct({
            "path": "api/v4/accounts/{account_id}/payment-iframe/{payment_iframe_id}/instance/{id}",
            "method": "GET",
            "params": params,
            "query": query,
        })
        if setup["live"]:
            if not _live_ok(result):
                runner.live_miss(LIVE_STRICT, "Live load failed: " + runner.live_describe(result))
            if result.get("data") is None:
                runner.live_miss(LIVE_STRICT, "Live load returned no data: " + runner.live_describe(result))
        else:
            assert result["ok"] is True
            assert helpers.to_int(result["status"]) == 200
            assert result["data"] is not None
            if isinstance(result["data"], dict):
                assert result["data"]["id"] == "direct01"
            assert result["text"] == setup["body"]
            assert len(setup["calls"]) == 1



def _iframe_instance_direct_setup(mockres):
    runner.load_env_local()

    calls = []

    env = runner.env_override({
        "BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID": {},
        "BLUEFIN_PAYCONEX_TEST_LIVE": "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY": "",
        "BLUEFIN_PAYCONEX_SECRET": "",
    })

    live = env.get("BLUEFIN_PAYCONEX_TEST_LIVE") == "TRUE"

    if live:
        # sdk-test-control.json's test.client.options seeds the live
        # client; the generated fields below overwrite anything they name.
        merged_opts = dict(runner.live_client_options())
        merged_opts.update({
            "apikey": env.get("BLUEFIN_PAYCONEX_APIKEY"),
            "secret": env.get("BLUEFIN_PAYCONEX_SECRET"),
        })
        client = BluefinPayconexSDK(merged_opts)
        idmap = env.get("BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID")
        # A path parameter's example stands in for an id *_ENTID does not give.
        idmap = {"account01": 120615523104, "iframe_instance01": "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9", "payment_iframe01": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
                 **(idmap if isinstance(idmap, dict) else {})}
        return {
            "client": client,
            "calls": calls,
            "live": True,
            "idmap": idmap if isinstance(idmap, dict) else {},
        }

    if mockres is None:
        mockres = {"id": "direct01"}
    body = json.dumps(mockres)

    def mock_fetch(url, init):
        calls.append({"url": url, "init": init})
        return {
            "status": 200,
            "statusText": "OK",
            "headers": {},
            "json": lambda: mockres,
            "body": body,
        }, None

    client = BluefinPayconexSDK({
        "auth": None,
        "base": "http://localhost:8080",
        "system": {
            "fetch": mock_fetch,
        },
    })

    return {
        "client": client,
        "calls": calls,
        "live": False,
        "idmap": {},
        "body": body,
    }
