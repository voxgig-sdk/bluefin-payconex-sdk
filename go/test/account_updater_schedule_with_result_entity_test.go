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

func TestAccountUpdaterScheduleWithResultEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.AccountUpdaterScheduleWithResult(nil)
		if ent == nil {
			t.Fatal("expected non-nil AccountUpdaterScheduleWithResultEntity")
		}
	})

	// Feature #4: the entity Stream(action, ...) method runs the op pipeline and
	// returns a channel over result items. With the streaming feature active it
	// yields the feature's incremental output; otherwise it falls back to the
	// materialised list so Stream always yields.
	t.Run("stream", func(t *testing.T) {
		seed := map[string]any{
			"entity": map[string]any{
				"account_updater_schedule_with_result": map[string]any{
					"s1": map[string]any{"id": "s1"},
					"s2": map[string]any{"id": "s2"},
					"s3": map[string]any{"id": "s3"},
				},
			},
		}

		// Fallback: streaming inactive -> yields the materialised list items.
		base := sdk.TestSDK(seed, nil)
		var seen []any
		for item := range base.AccountUpdaterScheduleWithResult(nil).Stream("list", nil, nil) {
			seen = append(seen, item)
		}
		if len(seen) != 3 {
			t.Fatalf("expected 3 streamed items, got %d", len(seen))
		}

		// Inbound: streaming active -> yields each item from the feature iterator.
		hasStreaming := false
		if fm, ok := core.SharedConfig()["feature"].(map[string]any); ok {
			_, hasStreaming = fm["streaming"]
		}
		if hasStreaming {
			streamSdk := sdk.TestSDK(seed, map[string]any{
				"feature": map[string]any{"streaming": map[string]any{"active": true}},
			})
			var got []any
			for item := range streamSdk.AccountUpdaterScheduleWithResult(nil).Stream("list", nil, nil) {
				if sub, ok := item.([]any); ok {
					got = append(got, sub...)
				} else {
					got = append(got, item)
				}
			}
			if len(got) != 3 {
				t.Fatalf("expected 3 items via streaming feature, got %d", len(got))
			}
		}
	})

	t.Run("basic", func(t *testing.T) {
		setup := account_updater_schedule_with_resultBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"create", "list"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "account_updater_schedule_with_result." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		// The basic flow consumes synthetic IDs from the fixture. In live mode
		// without an *_ENTID env override, those IDs hit the live API and 4xx.
		if setup.syntheticOnly {
			t.Skip("live entity test uses synthetic IDs from fixture — set BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_WITH_RESULT_ENTID JSON to run live")
			return
		}
		client := setup.client

		// CREATE
		accountUpdaterScheduleWithResultRef01Ent := client.AccountUpdaterScheduleWithResult(nil)
		accountUpdaterScheduleWithResultRef01Data := core.ToMapAny(vs.GetProp(
			vs.GetPath(setup.data, []any{"new", "account_updater_schedule_with_result"}), "account_updater_schedule_with_result_ref01"))
		accountUpdaterScheduleWithResultRef01Data["account_id"] = setup.idmap["account01"]
		accountUpdaterScheduleWithResultRef01Data["schedule_id"] = setup.idmap["schedule01"]

		accountUpdaterScheduleWithResultRef01DataResult, err := accountUpdaterScheduleWithResultRef01Ent.Create(accountUpdaterScheduleWithResultRef01Data, nil)
		if err != nil {
			t.Fatalf("create failed: %v", err)
		}
		accountUpdaterScheduleWithResultRef01Data = core.ToMapAny(entityData(accountUpdaterScheduleWithResultRef01DataResult))
		if accountUpdaterScheduleWithResultRef01Data == nil {
			t.Fatal("expected create result to be a map")
		}
		if accountUpdaterScheduleWithResultRef01Data["id"] == nil {
			t.Fatal("expected created entity to have an id")
		}

		// LIST
		accountUpdaterScheduleWithResultRef01Match := map[string]any{
			"account_id": setup.idmap["account01"],
			"schedule_id": setup.idmap["schedule01"],
		}

		accountUpdaterScheduleWithResultRef01ListResult, err := accountUpdaterScheduleWithResultRef01Ent.List(accountUpdaterScheduleWithResultRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		accountUpdaterScheduleWithResultRef01List, accountUpdaterScheduleWithResultRef01ListOk := accountUpdaterScheduleWithResultRef01ListResult.([]any)
		if !accountUpdaterScheduleWithResultRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", accountUpdaterScheduleWithResultRef01ListResult)
		}

		foundItem := vs.Select(entityListToData(accountUpdaterScheduleWithResultRef01List), map[string]any{"id": accountUpdaterScheduleWithResultRef01Data["id"]})
		if vs.IsEmpty(foundItem) {
			t.Fatal("expected to find created entity in list")
		}

	})
}

func account_updater_schedule_with_resultBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "account_updater_schedule_with_result", "AccountUpdaterScheduleWithResultTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read account_updater_schedule_with_result test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse account_updater_schedule_with_result test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, extra)

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"account_updater_schedule_with_result01", "account_updater_schedule_with_result02", "account_updater_schedule_with_result03", "account01", "account02", "account03", "schedule01", "schedule02", "schedule03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Detect ENTID env override before envOverride consumes it. When live
	// mode is on without a real override, the basic test runs against synthetic
	// IDs from the fixture and 4xx's. Surface this so the test can skip.
	entidEnvRaw := os.Getenv("BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_WITH_RESULT_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_WITH_RESULT_ENTID": idmap,
		"BLUEFIN_PAYCONEX_TEST_LIVE":      "FALSE",
		"BLUEFIN_PAYCONEX_TEST_EXPLAIN":   "FALSE",
		"BLUEFIN_PAYCONEX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_WITH_RESULT_ENTID"])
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
			},
			extraOpts,
		})
		client = sdk.NewBluefinPayconexSDK(core.ToMapAny(mergedOpts))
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
