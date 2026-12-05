package sdktest

import (
	"encoding/json"
	"os"
	"path/filepath"
	"runtime"
	"strings"
	"testing"
	"time"

	sdk "github.com/voxgig-sdk/bluefin-payconex-sdk/go"
	"github.com/voxgig-sdk/bluefin-payconex-sdk/go/core"

	vs "github.com/voxgig-sdk/bluefin-payconex-sdk/go/utility/struct"
)

// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const iframeEntityLiveStrict = true


func TestIframeEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.Iframe(nil)
		if ent == nil {
			t.Fatal("expected non-nil IframeEntity")
		}
	})

	t.Run("validate", func(t *testing.T) {
		if !fhHasFeature("validate") {
			t.Skip("feature not present in this SDK: validate")
		}
		called := 0
		onInvalid := func(map[string]any) { called++; panic("onInvalid failure") }
		client := sdk.TestSDK(nil, map[string]any{
			"feature": map[string]any{"validate": map[string]any{"active": true, "onInvalid": onInvalid}},
		})
		_, err := client.Iframe(nil).List(map[string]any{"account_id": 1}, nil)
		if sdkerr, ok := err.(*core.BluefinPayconexError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("create-route", func(t *testing.T) {
		client := sdk.TestSDK(nil, nil)
		given := func() map[string]any { return map[string]any{"account_id": "route101"} }
		dflt := sdk.TestSDK(nil, map[string]any{"params": given()})
		for i, call := range []struct {
			ent  core.BluefinPayconexEntityBase
			data map[string]any
		}{{client.Iframe(given()), map[string]any{}}, {client.Iframe(nil), given()},
			{dflt.Iframe(nil), map[string]any{}}} {
			explain := map[string]any{}
			if _, err := call.ent.Create(call.data, map[string]any{"explain": explain}); err != nil {
				t.Fatalf("create %d: %v", i, err)
			}
			fetchdef, _ := explain["fetchdef"].(map[string]any)
			url, _ := fetchdef["url"].(string)
			for _, val := range []string{"route101"} {
				if !strings.Contains(url, val) {
					t.Fatalf("create %d: %q lacks %q", i, url, val)
				}
			}
		}
	})

	t.Run("direct-route", func(t *testing.T) {
		dflt := sdk.TestSDK(nil, map[string]any{"params": map[string]any{"account_id": "route101"}})
		fetchdef, err := dflt.Prepare(map[string]any{"path": "/api/v4/accounts/{accountId}/payment-iframe", "method": "GET"})
		if err != nil {
			t.Fatalf("prepare: %v", err)
		}
		url, _ := fetchdef["url"].(string)
		for _, val := range []string{"route101"} {
			if !strings.Contains(url, val) {
				t.Fatalf("%q lacks %q", url, val)
			}
		}
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := iframeBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"create", "list"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "iframe." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"iframe.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe\"}")
			t.Log("LIVE STEP {\"id\":\"iframe.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/payment-iframe/{iframeId}\"}")
			t.Log("LIVE STEP {\"id\":\"iframe.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/payment-iframe/{iframeId}\"}")
			t.Log("LIVE STEP {\"id\":\"iframe.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}")
		if setup.live {
			for _liveKey, _liveEx := range map[string]any{"account01": "120615523104"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					setup.idmap[_liveKey] = _liveEx
				}
			}
		}
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		iframeRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.iframe")))
		var iframeRef01Data map[string]any
		if len(iframeRef01DataRaw) > 0 {
			iframeRef01Data = core.ToMapAny(iframeRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = iframeRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		iframeRef01Ent := client.Iframe(nil)
		iframeRef01Match := map[string]any{
			"account_id": setup.idmap["account01"],
		}

		iframeRef01ListResult, err := iframeRef01Ent.List(iframeRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, iframeRef01ListOk := iframeRef01ListResult.([]any)
		if !iframeRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", iframeRef01ListResult)
		}

		return
		}

		if setup.live {
			for _, _liveKey := range []string{"account01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, iframeEntityLiveStrict, "Live entity test blocked: needs %s via BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		if setup.live {
			livePace()
		}
		// CREATE
		iframeRef01Ent := client.Iframe(nil)
		iframeRef01Data := core.ToMapAny(vs.GetProp(
			vs.GetPath(setup.data, []any{"new", "iframe"}), "iframe_ref01"))
		iframeRef01Data["account_id"] = setup.idmap["account01"]

		iframeRef01DataResult, err := iframeRef01Ent.Create(iframeRef01Data, nil)
		if err != nil {
			t.Fatalf("create failed: %v", err)
		}
		iframeRef01Data = core.ToMapAny(entityData(iframeRef01DataResult))
		if iframeRef01Data == nil {
			t.Fatal("expected create result to be a map")
		}
		if iframeRef01Data["id"] == nil {
			t.Fatal("expected created entity to have an id")
		}

		if setup.live {
			livePace()
		}
		// LIST
		iframeRef01Match := map[string]any{
			"account_id": setup.idmap["account01"],
		}

		iframeRef01ListResult, err := iframeRef01Ent.List(iframeRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		iframeRef01List, iframeRef01ListOk := iframeRef01ListResult.([]any)
		if !iframeRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", iframeRef01ListResult)
		}

		foundItem := vs.Select(entityListToData(iframeRef01List), map[string]any{"id": iframeRef01Data["id"]})
		if vs.IsEmpty(foundItem) {
			t.Fatal("expected to find created entity in list")
		}

	})
}

func iframeBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "iframe", "IframeTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read iframe test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse iframe test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, extra)

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"iframe01", "iframe02", "iframe03", "account01", "account02", "account03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID": idmap,
		"BLUEFIN_PAYCONEX_TEST_LIVE":      "FALSE",
		"BLUEFIN_PAYCONEX_TEST_EXPLAIN":   "FALSE",
		"BLUEFIN_PAYCONEX_APIKEY":         "",
		"BLUEFIN_PAYCONEX_SECRET":         "",
	})

	idmapResolved := core.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID"])
	if idmapResolved == nil {
		idmapResolved = core.ToMapAny(idmap)
	}

	if env["BLUEFIN_PAYCONEX_TEST_LIVE"] == "TRUE" {
		// An empty map, not a nil one: Merge returns nil when its last entry
		// is nil, and BasicSetup is normally called with no extras - so a
		// bare nil silently discarded the apikey and server values below.
		extraOpts := extra
		if extraOpts == nil {
			extraOpts = map[string]any{}
		}

		mergedOpts := vs.Merge([]any{
			// liveClientOptions() FIRST, so the generated fields below win:
			// sdk-test-control.json's test.client.options adds to the live
			// client, it does not redirect it.
			liveClientOptions(),
			map[string]any{
				"apikey": env["BLUEFIN_PAYCONEX_APIKEY"],
				"secret": env["BLUEFIN_PAYCONEX_SECRET"],
			},
			extraOpts,
		})
		client = newClient(core.ToMapAny(mergedOpts))
	}

	live := env["BLUEFIN_PAYCONEX_TEST_LIVE"] == "TRUE"
	return &entityTestSetup{
		client:        client,
		data:          entityData,
		idmap:         idmapResolved,
		env:           env,
		explain:       env["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] == "TRUE",
		live:          live,
		syntheticOnly: live && !idmapOverridden,
		now:           time.Now().UnixMilli(),
	}
}
