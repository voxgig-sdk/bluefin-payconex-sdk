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
const apple_pay_merchant_detailEntityLiveStrict = true


func TestApplePayMerchantDetailEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.ApplePayMerchantDetail(nil)
		if ent == nil {
			t.Fatal("expected non-nil ApplePayMerchantDetailEntity")
		}
	})

	t.Run("validate", func(t *testing.T) {
		if !fhHasFeature("validate") {
			t.Skip("feature not present in this SDK: validate")
		}
		client := sdk.TestSDK(nil, map[string]any{
			"feature": map[string]any{"validate": map[string]any{"active": true}},
		})
		_, err := client.ApplePayMerchantDetail(nil).List(map[string]any{"account_id": "x"}, nil)
		if sdkerr, ok := err.(*core.BluefinPayconexError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := apple_pay_merchant_detailBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"create", "list"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "apple_pay_merchant_detail." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live {
			for _, _liveKey := range []string{"account01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, apple_pay_merchant_detailEntityLiveStrict, "Live entity test blocked: needs %s via BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		// CREATE
		applePayMerchantDetailRef01Ent := client.ApplePayMerchantDetail(nil)
		applePayMerchantDetailRef01Data := core.ToMapAny(vs.GetProp(
			vs.GetPath(setup.data, []any{"new", "apple_pay_merchant_detail"}), "apple_pay_merchant_detail_ref01"))
		applePayMerchantDetailRef01Data["account_id"] = setup.idmap["account01"]

		applePayMerchantDetailRef01DataResult, err := applePayMerchantDetailRef01Ent.Create(applePayMerchantDetailRef01Data, nil)
		if err != nil {
			t.Fatalf("create failed: %v", err)
		}
		applePayMerchantDetailRef01Data = core.ToMapAny(entityData(applePayMerchantDetailRef01DataResult))
		if applePayMerchantDetailRef01Data == nil {
			t.Fatal("expected create result to be a map")
		}

		// LIST
		applePayMerchantDetailRef01Match := map[string]any{
			"account_id": setup.idmap["account01"],
		}

		applePayMerchantDetailRef01ListResult, err := applePayMerchantDetailRef01Ent.List(applePayMerchantDetailRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, applePayMerchantDetailRef01ListOk := applePayMerchantDetailRef01ListResult.([]any)
		if !applePayMerchantDetailRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", applePayMerchantDetailRef01ListResult)
		}

	})
}

func apple_pay_merchant_detailBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "apple_pay_merchant_detail", "ApplePayMerchantDetailTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read apple_pay_merchant_detail test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse apple_pay_merchant_detail test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, extra)

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"apple_pay_merchant_detail01", "apple_pay_merchant_detail02", "apple_pay_merchant_detail03", "account01"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID": idmap,
		"BLUEFIN_PAYCONEX_TEST_LIVE":      "FALSE",
		"BLUEFIN_PAYCONEX_TEST_EXPLAIN":   "FALSE",
		"BLUEFIN_PAYCONEX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID"])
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
