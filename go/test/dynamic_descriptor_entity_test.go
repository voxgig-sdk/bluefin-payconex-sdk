package sdktest

import (
	"encoding/json"
	"fmt"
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
const dynamic_descriptorEntityLiveStrict = true


func TestDynamicDescriptorEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.DynamicDescriptor(nil)
		if ent == nil {
			t.Fatal("expected non-nil DynamicDescriptorEntity")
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
		_, err := client.DynamicDescriptor(nil).List(map[string]any{"account_id": 1}, nil)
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
		}{{client.DynamicDescriptor(given()), map[string]any{}}, {client.DynamicDescriptor(nil), given()},
			{dflt.DynamicDescriptor(nil), map[string]any{}}} {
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
		fetchdef, err := dflt.Prepare(map[string]any{"path": "/api/v4/accounts/{accountId}/dynamic_descriptors", "method": "GET"})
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
		setup := dynamic_descriptorBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"create", "list", "update", "load", "remove"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "dynamic_descriptor." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"dynamic_descriptor.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/dynamic_descriptors\"}")
			t.Log("LIVE STEP {\"id\":\"dynamic_descriptor.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}")
			t.Log("LIVE STEP {\"id\":\"dynamic_descriptor.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}")
			t.Log("LIVE STEP {\"id\":\"dynamic_descriptor.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}")
		if setup.live {
			for _liveKey, _liveEx := range map[string]any{"account01": float64(180000027666)} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					setup.idmap[_liveKey] = _liveEx
				}
			}
		}
		client := setup.client
		_ = client
		if setup.live {
			var _liveId any
			if !setup.syntheticOnly {
				_liveId = setup.idmap["dynamic_descriptor01"]
			}
			if _liveId == nil {
				_liveId = "ddesc_1669911404412ae74cd5eef8f463495d6b"
			}
			livePace()
			liveExisting(t, dynamic_descriptorEntityLiveStrict, setup.data, "dynamic_descriptor", "id", _liveId,
				func() (any, error) {
					return client.DynamicDescriptor(nil).List(map[string]any{"account_id": setup.idmap["account01"]}, nil)
				})
		}

		// Bootstrap entity data from existing test data (no create step in flow).
		dynamicDescriptorRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.dynamic_descriptor")))
		var dynamicDescriptorRef01Data map[string]any
		if len(dynamicDescriptorRef01DataRaw) > 0 {
			dynamicDescriptorRef01Data = core.ToMapAny(dynamicDescriptorRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = dynamicDescriptorRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		dynamicDescriptorRef01Ent := client.DynamicDescriptor(nil)
		dynamicDescriptorRef01Match := map[string]any{
			"account_id": setup.idmap["account01"],
		}

		dynamicDescriptorRef01ListResult, err := dynamicDescriptorRef01Ent.List(dynamicDescriptorRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, dynamicDescriptorRef01ListOk := dynamicDescriptorRef01ListResult.([]any)
		if !dynamicDescriptorRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", dynamicDescriptorRef01ListResult)
		}

		if setup.live {
			livePace()
		}
		// LOAD
		dynamicDescriptorRef01MatchDt0 := map[string]any{
			"id": dynamicDescriptorRef01Data["id"],
		}
		if v := setup.idmap["account_id"]; v != nil {
			dynamicDescriptorRef01MatchDt0["account_id"] = v
		} else {
			dynamicDescriptorRef01MatchDt0["account_id"] = setup.idmap["account01"]
		}
		dynamicDescriptorRef01DataDt0Loaded, err := dynamicDescriptorRef01Ent.Load(dynamicDescriptorRef01MatchDt0, nil)
		if err != nil {
			t.Fatalf("load failed: %v", err)
		}
		dynamicDescriptorRef01DataDt0LoadResult := core.ToMapAny(entityData(dynamicDescriptorRef01DataDt0Loaded))
		if dynamicDescriptorRef01DataDt0LoadResult == nil {
			t.Fatal("expected load result to be a map")
		}
		if !liveSameId(dynamicDescriptorRef01DataDt0LoadResult["id"], dynamicDescriptorRef01Data["id"]) {
			t.Fatal("expected load result id to match")
		}

		return
		}

		if setup.live {
			for _, _liveKey := range []string{"account01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, dynamic_descriptorEntityLiveStrict, "Live entity test blocked: needs %s via BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		if setup.live {
			livePace()
		}
		// CREATE
		dynamicDescriptorRef01Ent := client.DynamicDescriptor(nil)
		dynamicDescriptorRef01Data := core.ToMapAny(vs.GetProp(
			vs.GetPath(setup.data, []any{"new", "dynamic_descriptor"}), "dynamic_descriptor_ref01"))
		dynamicDescriptorRef01Data["account_id"] = setup.idmap["account01"]

		dynamicDescriptorRef01DataResult, err := dynamicDescriptorRef01Ent.Create(dynamicDescriptorRef01Data, nil)
		if err != nil {
			t.Fatalf("create failed: %v", err)
		}
		dynamicDescriptorRef01Data = core.ToMapAny(entityData(dynamicDescriptorRef01DataResult))
		if dynamicDescriptorRef01Data == nil {
			t.Fatal("expected create result to be a map")
		}
		if dynamicDescriptorRef01Data["id"] == nil {
			t.Fatal("expected created entity to have an id")
		}

		if setup.live {
			livePace()
		}
		// LIST
		dynamicDescriptorRef01Match := map[string]any{
			"account_id": setup.idmap["account01"],
		}

		dynamicDescriptorRef01ListResult, err := dynamicDescriptorRef01Ent.List(dynamicDescriptorRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		dynamicDescriptorRef01List, dynamicDescriptorRef01ListOk := dynamicDescriptorRef01ListResult.([]any)
		if !dynamicDescriptorRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", dynamicDescriptorRef01ListResult)
		}

		foundItem := vs.Select(entityListToData(dynamicDescriptorRef01List), map[string]any{"id": dynamicDescriptorRef01Data["id"]})
		if vs.IsEmpty(foundItem) {
			t.Fatal("expected to find created entity in list")
		}

		if setup.live {
			livePace()
		}
		// UPDATE
		dynamicDescriptorRef01DataUp0Up := map[string]any{
			"id": dynamicDescriptorRef01Data["id"],
			"account_id": setup.idmap["account_id"],
		}

		dynamicDescriptorRef01MarkdefUp0Name := "city"
		dynamicDescriptorRef01MarkdefUp0Value := fmt.Sprintf("Mark01-dynamic_descriptor_ref01_%d", setup.now)
		dynamicDescriptorRef01DataUp0Up[dynamicDescriptorRef01MarkdefUp0Name] = dynamicDescriptorRef01MarkdefUp0Value

		dynamicDescriptorRef01ResdataUp0Result, err := dynamicDescriptorRef01Ent.Update(dynamicDescriptorRef01DataUp0Up, nil)
		if err != nil {
			t.Fatalf("update failed: %v", err)
		}
		dynamicDescriptorRef01ResdataUp0 := core.ToMapAny(entityData(dynamicDescriptorRef01ResdataUp0Result))
		if dynamicDescriptorRef01ResdataUp0 == nil {
			t.Fatal("expected update result to be a map")
		}
		if !liveSameId(dynamicDescriptorRef01ResdataUp0["id"], dynamicDescriptorRef01DataUp0Up["id"]) {
			t.Fatal("expected update result id to match")
		}
		if dynamicDescriptorRef01ResdataUp0[dynamicDescriptorRef01MarkdefUp0Name] != dynamicDescriptorRef01MarkdefUp0Value {
			t.Fatalf("expected %s to be updated, got %v", dynamicDescriptorRef01MarkdefUp0Name, dynamicDescriptorRef01ResdataUp0[dynamicDescriptorRef01MarkdefUp0Name])
		}

		if setup.live {
			livePace()
		}
		// LOAD
		dynamicDescriptorRef01MatchDt0 := map[string]any{
			"id": dynamicDescriptorRef01Data["id"],
		}
		if v := setup.idmap["account_id"]; v != nil {
			dynamicDescriptorRef01MatchDt0["account_id"] = v
		} else {
			dynamicDescriptorRef01MatchDt0["account_id"] = setup.idmap["account01"]
		}
		dynamicDescriptorRef01DataDt0Loaded, err := dynamicDescriptorRef01Ent.Load(dynamicDescriptorRef01MatchDt0, nil)
		if err != nil {
			t.Fatalf("load failed: %v", err)
		}
		dynamicDescriptorRef01DataDt0LoadResult := core.ToMapAny(entityData(dynamicDescriptorRef01DataDt0Loaded))
		if dynamicDescriptorRef01DataDt0LoadResult == nil {
			t.Fatal("expected load result to be a map")
		}
		if !liveSameId(dynamicDescriptorRef01DataDt0LoadResult["id"], dynamicDescriptorRef01Data["id"]) {
			t.Fatal("expected load result id to match")
		}

		if setup.live {
			livePace()
		}
		// REMOVE
		dynamicDescriptorRef01MatchRm0 := map[string]any{
			"id": dynamicDescriptorRef01Data["id"],
		}
		if v := setup.idmap["account_id"]; v != nil {
			dynamicDescriptorRef01MatchRm0["account_id"] = v
		} else {
			dynamicDescriptorRef01MatchRm0["account_id"] = setup.idmap["account01"]
		}
		_, err = dynamicDescriptorRef01Ent.Remove(dynamicDescriptorRef01MatchRm0, nil)
		if err != nil {
			t.Fatalf("remove failed: %v", err)
		}

		if setup.live {
			livePace()
		}
		// LIST
		dynamicDescriptorRef01MatchRt0 := map[string]any{
			"account_id": setup.idmap["account01"],
		}

		dynamicDescriptorRef01ListRt0Result, err := dynamicDescriptorRef01Ent.List(dynamicDescriptorRef01MatchRt0, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		dynamicDescriptorRef01ListRt0, dynamicDescriptorRef01ListRt0Ok := dynamicDescriptorRef01ListRt0Result.([]any)
		if !dynamicDescriptorRef01ListRt0Ok {
			t.Fatalf("expected list result to be an array, got %T", dynamicDescriptorRef01ListRt0Result)
		}

		notFoundItem := vs.Select(entityListToData(dynamicDescriptorRef01ListRt0), map[string]any{"id": dynamicDescriptorRef01Data["id"]})
		if !vs.IsEmpty(notFoundItem) {
			t.Fatal("expected removed entity to not be in list")
		}

	})
}

func dynamic_descriptorBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "dynamic_descriptor", "DynamicDescriptorTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read dynamic_descriptor test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse dynamic_descriptor test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, extra)

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"dynamic_descriptor01", "dynamic_descriptor02", "dynamic_descriptor03", "account01", "account02", "account03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID": idmap,
		"BLUEFIN_PAYCONEX_TEST_LIVE":      "FALSE",
		"BLUEFIN_PAYCONEX_TEST_EXPLAIN":   "FALSE",
		"BLUEFIN_PAYCONEX_APIKEY":         "",
		"BLUEFIN_PAYCONEX_SECRET":         "",
	})

	idmapResolved := core.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"])
	if idmapResolved == nil {
		idmapResolved = core.ToMapAny(idmap)
	}
	// Add account_id alias for update test.
	if idmapResolved["account_id"] == nil {
		idmapResolved["account_id"] = idmapResolved["account01"]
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
