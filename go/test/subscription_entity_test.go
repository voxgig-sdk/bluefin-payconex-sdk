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
const subscriptionEntityLiveStrict = true


func TestSubscriptionEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.Subscription(nil)
		if ent == nil {
			t.Fatal("expected non-nil SubscriptionEntity")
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
		_, err := client.Subscription(nil).Load(map[string]any{"account_id": 1, "id": "x"}, nil)
		if sdkerr, ok := err.(*core.BluefinPayconexError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := subscriptionBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"update", "load"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "subscription." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"subscription.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}\"}")
		if setup.live {
			for _liveKey, _liveEx := range map[string]any{"account01": float64(120615523104), "subscription01": "css_42ffe2fd59e74d719970f1c966430323"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					setup.idmap[_liveKey] = _liveEx
				}
			}
		}
		client := setup.client
		_ = client
		if setup.live {
			liveExisting(t, subscriptionEntityLiveStrict, setup.data, "subscription", "id", setup.idmap["subscription01"],
				func() (any, error) {
					return []any{map[string]any{"id": setup.idmap["subscription01"]}}, nil
				})
		}

		// Bootstrap entity data from existing test data (no create step in flow).
		subscriptionRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.subscription")))
		var subscriptionRef01Data map[string]any
		if len(subscriptionRef01DataRaw) > 0 {
			subscriptionRef01Data = core.ToMapAny(subscriptionRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = subscriptionRef01Data

		if setup.live {
			livePace()
		}
		// LOAD
		subscriptionRef01Ent := client.Subscription(nil)
		subscriptionRef01MatchDt0 := map[string]any{
			"id": subscriptionRef01Data["id"],
		}
		if v := setup.idmap["account_id"]; v != nil {
			subscriptionRef01MatchDt0["account_id"] = v
		} else {
			subscriptionRef01MatchDt0["account_id"] = setup.idmap["account01"]
		}
		subscriptionRef01DataDt0Loaded, err := subscriptionRef01Ent.Load(subscriptionRef01MatchDt0, nil)
		if err != nil {
			t.Fatalf("load failed: %v", err)
		}
		subscriptionRef01DataDt0LoadResult := core.ToMapAny(entityData(subscriptionRef01DataDt0Loaded))
		if subscriptionRef01DataDt0LoadResult == nil {
			t.Fatal("expected load result to be a map")
		}
		if !liveSameId(subscriptionRef01DataDt0LoadResult["id"], subscriptionRef01Data["id"]) {
			t.Fatal("expected load result id to match")
		}

		return
		}

		if setup.live {
			for _, _liveKey := range []string{"account01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, subscriptionEntityLiveStrict, "Live entity test blocked: needs %s via BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID", _liveKey)
				}
			}
		}
		if setup.live {
			liveMiss(t, subscriptionEntityLiveStrict, "Live entity test blocked: %s", "the flow updates a subscription record it did not create")
		}
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		subscriptionRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.subscription")))
		var subscriptionRef01Data map[string]any
		if len(subscriptionRef01DataRaw) > 0 {
			subscriptionRef01Data = core.ToMapAny(subscriptionRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = subscriptionRef01Data

		if setup.live {
			livePace()
		}
		// UPDATE
		subscriptionRef01Ent := client.Subscription(nil)
		subscriptionRef01DataUp0Up := map[string]any{
			"id": subscriptionRef01Data["id"],
			"account_id": setup.idmap["account_id"],
		}

		subscriptionRef01MarkdefUp0Name := "createdAt"
		subscriptionRef01MarkdefUp0Value := fmt.Sprintf("Mark01-subscription_ref01_%d", setup.now)
		subscriptionRef01DataUp0Up[subscriptionRef01MarkdefUp0Name] = subscriptionRef01MarkdefUp0Value

		subscriptionRef01ResdataUp0Result, err := subscriptionRef01Ent.Update(subscriptionRef01DataUp0Up, nil)
		if err != nil {
			t.Fatalf("update failed: %v", err)
		}
		subscriptionRef01ResdataUp0 := core.ToMapAny(entityData(subscriptionRef01ResdataUp0Result))
		if subscriptionRef01ResdataUp0 == nil {
			t.Fatal("expected update result to be a map")
		}
		if !liveSameId(subscriptionRef01ResdataUp0["id"], subscriptionRef01DataUp0Up["id"]) {
			t.Fatal("expected update result id to match")
		}
		if subscriptionRef01ResdataUp0[subscriptionRef01MarkdefUp0Name] != subscriptionRef01MarkdefUp0Value {
			t.Fatalf("expected %s to be updated, got %v", subscriptionRef01MarkdefUp0Name, subscriptionRef01ResdataUp0[subscriptionRef01MarkdefUp0Name])
		}

		if setup.live {
			livePace()
		}
		// LOAD
		subscriptionRef01MatchDt0 := map[string]any{
			"id": subscriptionRef01Data["id"],
		}
		if v := setup.idmap["account_id"]; v != nil {
			subscriptionRef01MatchDt0["account_id"] = v
		} else {
			subscriptionRef01MatchDt0["account_id"] = setup.idmap["account01"]
		}
		subscriptionRef01DataDt0Loaded, err := subscriptionRef01Ent.Load(subscriptionRef01MatchDt0, nil)
		if err != nil {
			t.Fatalf("load failed: %v", err)
		}
		subscriptionRef01DataDt0LoadResult := core.ToMapAny(entityData(subscriptionRef01DataDt0Loaded))
		if subscriptionRef01DataDt0LoadResult == nil {
			t.Fatal("expected load result to be a map")
		}
		if !liveSameId(subscriptionRef01DataDt0LoadResult["id"], subscriptionRef01Data["id"]) {
			t.Fatal("expected load result id to match")
		}

	})
}

func subscriptionBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "subscription", "SubscriptionTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read subscription test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse subscription test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, extra)

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"subscription01", "subscription02", "subscription03", "account01", "account02", "account03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID": idmap,
		"BLUEFIN_PAYCONEX_TEST_LIVE":      "FALSE",
		"BLUEFIN_PAYCONEX_TEST_EXPLAIN":   "FALSE",
		"BLUEFIN_PAYCONEX_APIKEY":         "",
		"BLUEFIN_PAYCONEX_SECRET":         "",
	})

	idmapResolved := core.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"])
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
