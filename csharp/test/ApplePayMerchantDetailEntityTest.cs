// apple_pay_merchant_detail entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using BluefinPayconexSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace BluefinPayconexSdk.Test;

public class ApplePayMerchantDetailEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public ApplePayMerchantDetailEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = BluefinPayconexSDK.TestSDK(null, null);
        var ent = testsdk.ApplePayMerchantDetail();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = ApplePayMerchantDetailBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "create", "load" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "apple_pay_merchant_detail." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"apple_pay_merchant_detail.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/applePay/enrollment\"}");
            BasicGetOnly(setup);
            return;
        }

        if (setup.Live)
        {
            foreach (var liveKey in new[] { "account01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID");
                    return;
                }
            }
        }
        var client = setup.Client;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // CREATE
        var applePayMerchantDetailRef01Ent = client.ApplePayMerchantDetail();
        var applePayMerchantDetailRef01Data = Helpers.ToMapAny(StructUtils.GetProp(
            StructUtils.GetPath(setup.Data, StructUtils.Jt("new", "apple_pay_merchant_detail")),
            "apple_pay_merchant_detail_ref01"));
        applePayMerchantDetailRef01Data!["account_id"] = setup.Idmap["account01"];

        var applePayMerchantDetailRef01DataResult = applePayMerchantDetailRef01Ent.Create(applePayMerchantDetailRef01Data, null);
        applePayMerchantDetailRef01Data = Helpers.ToMapAny(applePayMerchantDetailRef01DataResult is IEntity applePayMerchantDetailRef01DataEntity ? applePayMerchantDetailRef01DataEntity.Data() : applePayMerchantDetailRef01DataResult);
        Assert.True(applePayMerchantDetailRef01Data != null, "expected create result to be a map");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var applePayMerchantDetailRef01MatchDt0 = new Dictionary<string, object?>();
        var applePayMerchantDetailRef01DataDt0Loaded = applePayMerchantDetailRef01Ent.Load(applePayMerchantDetailRef01MatchDt0, null);
        Assert.True(applePayMerchantDetailRef01DataDt0Loaded != null, "expected load result to be non-null");

    }

    private static void BasicGetOnly(EntityTestSetup setup)
    {
        var client = setup.Client;

        // Bootstrap entity data from existing test data (no create step in flow).
        var applePayMerchantDetailRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.apple_pay_merchant_detail")));
        var applePayMerchantDetailRef01Data = applePayMerchantDetailRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(applePayMerchantDetailRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var applePayMerchantDetailRef01Ent = client.ApplePayMerchantDetail();
        var applePayMerchantDetailRef01MatchDt0 = new Dictionary<string, object?>();
        var applePayMerchantDetailRef01DataDt0Loaded = applePayMerchantDetailRef01Ent.Load(applePayMerchantDetailRef01MatchDt0, null);
        Assert.True(applePayMerchantDetailRef01DataDt0Loaded != null, "expected load result to be non-null");

    }

    [Fact]
    public void Validate()
    {
        if (!Fh.HasFeature("validate"))
        {
            Console.WriteLine("skip: feature not present in this SDK: validate");
            return;
        }
        var client = BluefinPayconexSDK.TestSDK(null,
            new Dictionary<string, object?> { ["feature"] = new Dictionary<string, object?> { ["validate"] = new Dictionary<string, object?> { ["active"] = true } } });
        var err = Assert.ThrowsAny<BluefinPayconexError>(() => client.ApplePayMerchantDetail().Load(
            new Dictionary<string, object?> { ["account_id"] = "x" }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup ApplePayMerchantDetailBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "apple_pay_merchant_detail",
            "ApplePayMerchantDetailTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse apple_pay_merchant_detail test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = BluefinPayconexSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "apple_pay_merchant_detail01", "apple_pay_merchant_detail02", "apple_pay_merchant_detail03", "account01", "account02", "account03" },
            new Dictionary<string, object?>
            {
                ["`$PACK`"] = new List<object?>
                {
                    "",
                    new Dictionary<string, object?>
                    {
                        ["`$KEY`"] = "`$COPY`",
                        ["`$VAL`"] = new List<object?> { "`$FORMAT`", "upper", "`$COPY`" },
                    },
                },
            });

        // Whether *_ENTID supplied the idmap, read before EnvOverride consumes
        // it: without it, the ids a live flow binds are the fixture's synthetic ones.
        var entidEnvRaw = Environment.GetEnvironmentVariable(
            "BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID"] = idmap,
            ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
            ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
            ["BLUEFIN_PAYCONEX_APIKEY"] = "",
            ["BLUEFIN_PAYCONEX_SECRET"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID"])
            ?? Helpers.ToMapAny(idmap)
            ?? new Dictionary<string, object?>();

        if (Equals(env["BLUEFIN_PAYCONEX_TEST_LIVE"], "TRUE"))
        {
            // 'extra ?? new ...', not a bare 'extra': Merge returns null when
            // the last entry is null, and BasicSetup is normally called with no
            // argument at all - so a bare 'extra' silently discarded the apikey
            // and server values above and handed the SDK null.
            var extraOpts = extra ?? new Dictionary<string, object?>();
            var mergedOpts = StructUtils.Merge(new List<object?>
            {
                // FIRST, so the generated fields below win: sdk-test-control.json's
                // test.client.options adds to the live client, it does not redirect it.
                TestRunner.LiveClientOptions(),
                new Dictionary<string, object?>
                {
                    ["apikey"] = env["BLUEFIN_PAYCONEX_APIKEY"],
                    ["secret"] = env["BLUEFIN_PAYCONEX_SECRET"],
                },
                extraOpts,
            });
            client = new BluefinPayconexSDK(Helpers.ToMapAny(mergedOpts));
        }

        var live = Equals(env["BLUEFIN_PAYCONEX_TEST_LIVE"], "TRUE");
        return new EntityTestSetup
        {
            Client = client,
            Data = entityData,
            Idmap = idmapResolved,
            Env = env,
            Explain = Equals(env["BLUEFIN_PAYCONEX_TEST_EXPLAIN"], "TRUE"),
            Live = live,
            SyntheticOnly = live && !idmapOverridden,
            Now = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(),
        };
    }
}
