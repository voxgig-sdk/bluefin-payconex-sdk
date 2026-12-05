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
const iframe_instanceEntityLiveStrict = true


func TestIframeInstanceEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.IframeInstance(nil)
		if ent == nil {
			t.Fatal("expected non-nil IframeInstanceEntity")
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
		_, err := client.IframeInstance(nil).Load(map[string]any{"account_id": 1, "id": "x", "payment_iframe_id": "x"}, nil)
		if sdkerr, ok := err.(*core.BluefinPayconexError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("create-route", func(t *testing.T) {
		client := sdk.TestSDK(nil, nil)
		given := func() map[string]any { return map[string]any{"account_id": "route101", "payment_iframe_id": "route102"} }
		dflt := sdk.TestSDK(nil, map[string]any{"params": given()})
		for i, call := range []struct {
			ent  core.BluefinPayconexEntityBase
			data map[string]any
		}{{client.IframeInstance(given()), map[string]any{}}, {client.IframeInstance(nil), given()},
			{dflt.IframeInstance(nil), map[string]any{}}} {
			explain := map[string]any{}
			if _, err := call.ent.Create(call.data, map[string]any{"explain": explain}); err != nil {
				t.Fatalf("create %d: %v", i, err)
			}
			fetchdef, _ := explain["fetchdef"].(map[string]any)
			url, _ := fetchdef["url"].(string)
			for _, val := range []string{"route101", "route102"} {
				if !strings.Contains(url, val) {
					t.Fatalf("create %d: %q lacks %q", i, url, val)
				}
			}
		}
	})

	t.Run("direct-route", func(t *testing.T) {
		dflt := sdk.TestSDK(nil, map[string]any{"params": map[string]any{"account_id": "route101", "payment_iframe_id": "route102"}})
		fetchdef, err := dflt.Prepare(map[string]any{"path": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init", "method": "GET"})
		if err != nil {
			t.Fatalf("prepare: %v", err)
		}
		url, _ := fetchdef["url"].(string)
		for _, val := range []string{"route101", "route102"} {
			if !strings.Contains(url, val) {
				t.Fatalf("%q lacks %q", url, val)
			}
		}
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := iframe_instanceBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"create", "load"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "iframe_instance." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"iframe_instance.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init\"}")
			t.Log("LIVE STEP {\"id\":\"iframe_instance.load.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: reads a record only iframe_instance.create.0 gives\"}")
			t.Skip("Live coverage incomplete: iframe_instance.create.0 excluded (GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init); iframe_instance.load.1 excluded (GET-only live run: reads a record only iframe_instance.create.0 gives)")
			return
		}

		if setup.live {
			for _, _liveKey := range []string{"account01", "payment_iframe01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, iframe_instanceEntityLiveStrict, "Live entity test blocked: needs %s via BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		if setup.live {
			livePace()
		}
		// CREATE
		iframeInstanceRef01Ent := client.IframeInstance(nil)
		iframeInstanceRef01Data := core.ToMapAny(vs.GetProp(
			vs.GetPath(setup.data, []any{"new", "iframe_instance"}), "iframe_instance_ref01"))
		iframeInstanceRef01Data["account_id"] = setup.idmap["account01"]
		iframeInstanceRef01Data["payment_iframe_id"] = setup.idmap["payment_iframe01"]

		iframeInstanceRef01DataResult, err := iframeInstanceRef01Ent.Create(iframeInstanceRef01Data, nil)
		if err != nil {
			t.Fatalf("create failed: %v", err)
		}
		iframeInstanceRef01Data = core.ToMapAny(entityData(iframeInstanceRef01DataResult))
		if iframeInstanceRef01Data == nil {
			t.Fatal("expected create result to be a map")
		}
		if iframeInstanceRef01Data["id"] == nil {
			t.Fatal("expected created entity to have an id")
		}

		if setup.live {
			livePace()
		}
		// LOAD
		iframeInstanceRef01MatchDt0 := map[string]any{
			"id": iframeInstanceRef01Data["id"],
		}
		if v := setup.idmap["account_id"]; v != nil {
			iframeInstanceRef01MatchDt0["account_id"] = v
		} else {
			iframeInstanceRef01MatchDt0["account_id"] = setup.idmap["account01"]
		}
		if v := setup.idmap["payment_iframe_id"]; v != nil {
			iframeInstanceRef01MatchDt0["payment_iframe_id"] = v
		} else {
			iframeInstanceRef01MatchDt0["payment_iframe_id"] = setup.idmap["payment_iframe01"]
		}
		iframeInstanceRef01DataDt0Loaded, err := iframeInstanceRef01Ent.Load(iframeInstanceRef01MatchDt0, nil)
		if err != nil {
			t.Fatalf("load failed: %v", err)
		}
		iframeInstanceRef01DataDt0LoadResult := core.ToMapAny(entityData(iframeInstanceRef01DataDt0Loaded))
		if iframeInstanceRef01DataDt0LoadResult == nil {
			t.Fatal("expected load result to be a map")
		}
		if !setup.live && !liveSameId(iframeInstanceRef01DataDt0LoadResult["id"], iframeInstanceRef01Data["id"]) {
			t.Fatal("expected load result id to match")
		}

	})
}

func iframe_instanceBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "iframe_instance", "IframeInstanceTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read iframe_instance test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse iframe_instance test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, extra)

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"iframe_instance01", "iframe_instance02", "iframe_instance03", "account01", "account02", "account03", "payment_iframe01"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID": idmap,
		"BLUEFIN_PAYCONEX_TEST_LIVE":      "FALSE",
		"BLUEFIN_PAYCONEX_TEST_EXPLAIN":   "FALSE",
		"BLUEFIN_PAYCONEX_APIKEY":         "",
		"BLUEFIN_PAYCONEX_SECRET":         "",
	})

	idmapResolved := core.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID"])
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
