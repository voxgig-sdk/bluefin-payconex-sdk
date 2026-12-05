# Iframe direct test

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


class TestIframeDirect:

    def test_should_direct_list_iframe(self):
        setup = _iframe_direct_setup([
            {"id": "direct01"},
            {"id": "direct02"},
        ])
        _skip, _reason = runner.is_control_skipped("direct", "direct-list-iframe", "live" if setup["live"] else "unit")
        if _skip:
            pytest.skip(_reason or "skipped via sdk-test-control.json")
            return
        if setup["live"] and os.environ.get("VOXGIG_GETONLY_GUARD") == "TRUE" and setup["idmap"].get("account01") is None:
            print("LIVE STEP {\"id\":\"direct-list-iframe\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives\"}")
            pytest.skip("Live coverage incomplete: direct-list-iframe excluded (GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives)")

        if setup["live"]:
            for _live_key in ["account01"]:
                if setup["idmap"].get(_live_key) is None:
                    runner.live_miss(LIVE_STRICT, f"Live test blocked: needs {_live_key} via BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID")

        if setup["live"]:
            runner.live_pace()
        client = setup["client"]

        params = {}
        query = {}
        if setup["live"]:
            params["account_id"] = setup["idmap"].get("account01")
        else:
            params["account_id"] = "direct01"

        result = client.direct({
            "path": "api/v4/accounts/{account_id}/payment-iframe",
            "method": "GET",
            "params": params,
            "query": query,
        })
        if setup["live"]:
            if not _live_ok(result):
                runner.live_miss(LIVE_STRICT, "Live list failed: " + runner.live_describe(result))
            if runner.live_list(result.get("data")) is None:
                runner.live_miss(LIVE_STRICT, "Live list returned no list: " + runner.live_describe(result))
        else:
            assert result["ok"] is True
            assert helpers.to_int(result["status"]) == 200
            assert isinstance(result["data"], list)
            assert len(result["data"]) == 2
            assert result["text"] == setup["body"]
            assert len(setup["calls"]) == 1

    def test_should_direct_load_iframe(self):
        setup = _iframe_direct_setup({"id": "direct01"})
        _skip, _reason = runner.is_control_skipped("direct", "direct-load-iframe", "live" if setup["live"] else "unit")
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
            params["iframe_id"] = "ifr_d193148ac2624de7b43a191682a8822f"
            pass
        else:
            params["account_id"] = "direct01"
            params["iframe_id"] = "direct02"
            pass

        result = client.direct({
            "path": "api/v4/accounts/{account_id}/payment-iframe/{iframe_id}",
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



def _iframe_direct_setup(mockres):
    runner.load_env_local()

    calls = []

    env = runner.env_override({
        "BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID": {},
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
        idmap = env.get("BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID")
        # A path parameter's example stands in for an id *_ENTID does not give.
        idmap = {"account01": "120615523104", "iframe01": "ifr_d193148ac2624de7b43a191682a8822f",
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
