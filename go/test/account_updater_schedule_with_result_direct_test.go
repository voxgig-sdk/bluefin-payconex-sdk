package sdktest

import (
	"encoding/json"
	"os"
	"strings"
	"testing"

	sdk "github.com/voxgig-sdk/bluefin-payconex-sdk/go"
	"github.com/voxgig-sdk/bluefin-payconex-sdk/go/core"
)

// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const account_updater_schedule_with_resultDirectLiveStrict = true

func TestAccountUpdaterScheduleWithResultDirect(t *testing.T) {
	t.Run("direct-list-account_updater_schedule_with_result", func(t *testing.T) {
		setup := account_updater_schedule_with_resultDirectSetup([]any{
			map[string]any{"id": "direct01"},
			map[string]any{"id": "direct02"},
		})
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		if _shouldSkip, _reason := isControlSkipped("direct", "direct-list-account_updater_schedule_with_result", _mode); _shouldSkip {
			if _reason == "" {
				_reason = "skipped via sdk-test-control.json"
			}
			t.Skip(_reason)
			return
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" && setup.idmap["account01"] == nil {
			t.Log("LIVE STEP {\"id\":\"direct-list-account_updater_schedule_with_result\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives\"}")
			t.Skip("Live coverage incomplete: direct-list-account_updater_schedule_with_result excluded (GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives)")
			return
		}
		if setup.live {
			for _, _liveKey := range []string{"account01", "schedule01"} {
				if v := setup.idmap[_liveKey]; v == nil {
					liveMiss(t, account_updater_schedule_with_resultDirectLiveStrict, "Live test blocked: needs %s via BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_WITH_RESULT_ENTID", _liveKey)
					return
				}
			}
		}
		if setup.live {
			livePace()
		}
		client := setup.client

		params := map[string]any{}
		query := map[string]any{}
		if setup.live {
			params["account_id"] = setup.idmap["account01"]
		} else {
			params["account_id"] = "direct01"
		}
		if setup.live {
			params["schedule_id"] = setup.idmap["schedule01"]
		} else {
			params["schedule_id"] = "direct02"
		}

		result, err := client.Direct(map[string]any{
			"path":   "api/v4/accounts/{account_id}/account-updater/schedules/{schedule_id}/results",
			"method": "GET",
			"params": params,
			"query":  query,
		})
		if setup.live {
			if err != nil {
				liveMiss(t, account_updater_schedule_with_resultDirectLiveStrict, "Live list failed: %v", err)
			}
			if status := core.ToInt(result["status"]); result["ok"] != true || status < 200 || status >= 300 {
				liveMiss(t, account_updater_schedule_with_resultDirectLiveStrict, "Live list failed: %s", liveDescribe(result))
			}
			if _, ok := liveList(result["data"]); !ok {
				liveMiss(t, account_updater_schedule_with_resultDirectLiveStrict, "Live list returned no list: %s", liveDescribe(result))
			}
		} else {
			if err != nil {
				t.Fatalf("direct failed: %v", err)
			}
			if result["ok"] != true {
				t.Fatalf("expected ok to be true, got %v", result["ok"])
			}
			if core.ToInt(result["status"]) != 200 {
				t.Fatalf("expected status 200, got %v", result["status"])
			}
			if result["text"] != setup.body {
				t.Fatalf("expected text to be the body sent, got %v", result["text"])
			}
		}

		if !setup.live {
			if dataList, ok := result["data"].([]any); ok {
				if len(dataList) != 2 {
					t.Fatalf("expected 2 items, got %d", len(dataList))
				}
			} else {
				t.Fatalf("expected data to be an array, got %T", result["data"])
			}

			if len(*setup.calls) != 1 {
				t.Fatalf("expected 1 call, got %d", len(*setup.calls))
			}
			call := (*setup.calls)[0]
			if initMap, ok := call["init"].(map[string]any); ok {
				if initMap["method"] != "GET" {
					t.Fatalf("expected method GET, got %v", initMap["method"])
				}
			}
			if url, ok := call["url"].(string); ok {
				if !strings.Contains(url, "direct01") {
					t.Fatalf("expected url to contain direct01, got %v", url)
				}
				if !strings.Contains(url, "direct02") {
					t.Fatalf("expected url to contain direct02, got %v", url)
				}
			}
		}
	})

}

type account_updater_schedule_with_resultDirectSetupResult struct {
	client *sdk.BluefinPayconexSDK
	calls  *[]map[string]any
	live   bool
	idmap  map[string]any
	body   string
}

func account_updater_schedule_with_resultDirectSetup(mockres any) *account_updater_schedule_with_resultDirectSetupResult {
	loadEnvLocal()

	calls := &[]map[string]any{}

	env := envOverride(map[string]any{
		"BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_WITH_RESULT_ENTID": map[string]any{},
		"BLUEFIN_PAYCONEX_TEST_LIVE":    "FALSE",
		"BLUEFIN_PAYCONEX_APIKEY":       "",
		"BLUEFIN_PAYCONEX_SECRET":       "",
	})

	live := env["BLUEFIN_PAYCONEX_TEST_LIVE"] == "TRUE"

	if live {
		// sdk-test-control.json's test.client.options seeds the live
		// client; the generated fields below overwrite anything they name.
		mergedOpts := map[string]any{}
		for k, v := range liveClientOptions() {
			mergedOpts[k] = v
		}
		for k, v := range map[string]any{
			"apikey": env["BLUEFIN_PAYCONEX_APIKEY"],
			"secret": env["BLUEFIN_PAYCONEX_SECRET"],
		} {
			mergedOpts[k] = v
		}
		client := newClient(mergedOpts)

		idmap := map[string]any{}
		if entidRaw, ok := env["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_WITH_RESULT_ENTID"]; ok {
			if entidStr, ok := entidRaw.(string); ok && strings.HasPrefix(entidStr, "{") {
				json.Unmarshal([]byte(entidStr), &idmap)
			} else if entidMap, ok := entidRaw.(map[string]any); ok {
				idmap = entidMap
			}
		}
		// A path parameter's example stands in for an id *_ENTID does not give.
		for k, v := range map[string]any{"account01": 120615523104, "schedule01": "css_42ffe2fd59e74d719970f1c966430323"} {
			if idmap[k] == nil {
				idmap[k] = v
			}
		}

		return &account_updater_schedule_with_resultDirectSetupResult{client: client, calls: calls, live: true, idmap: idmap}
	}

	if mockres == nil {
		mockres = map[string]any{"id": "direct01"}
	}
	sent, _ := json.Marshal(mockres)
	body := string(sent)

	mockFetch := func(url string, init map[string]any) (map[string]any, error) {
		*calls = append(*calls, map[string]any{"url": url, "init": init})
		return map[string]any{
			"status":     200,
			"statusText": "OK",
			"headers":    map[string]any{},
			"json":       (func() any)(func() any { return mockres }),
			"body":       body,
		}, nil
	}

	client := newClient(map[string]any{
		"auth": nil,
		"base": "http://localhost:8080",
		"system": map[string]any{
			"fetch": (func(string, map[string]any) (map[string]any, error))(mockFetch),
		},
	})

	return &account_updater_schedule_with_resultDirectSetupResult{client: client, calls: calls, live: false, idmap: map[string]any{}, body: body}
}

var _ = os.Getenv
var _ = json.Unmarshal
