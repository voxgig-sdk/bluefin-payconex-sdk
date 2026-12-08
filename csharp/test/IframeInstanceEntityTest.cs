// iframe_instance entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using BluefinPayconexSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace BluefinPayconexSdk.Test;

public class IframeInstanceEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public IframeInstanceEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = BluefinPayconexSDK.TestSDK(null, null);
        var ent = testsdk.IframeInstance();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = IframeInstanceBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "create", "load" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "iframe_instance." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"iframe_instance.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"iframe_instance.load.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: reads a record only iframe_instance.create.0 gives\"}");
            Console.WriteLine("skip: Live coverage incomplete: iframe_instance.create.0 excluded (GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init); iframe_instance.load.1 excluded (GET-only live run: reads a record only iframe_instance.create.0 gives)");
            return;
        }

        if (setup.Live)
        {
            foreach (var liveKey in new[] { "account01", "payment_iframe01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID");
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
        var iframeInstanceRef01Ent = client.IframeInstance();
        var iframeInstanceRef01Data = Helpers.ToMapAny(StructUtils.GetProp(
            StructUtils.GetPath(setup.Data, StructUtils.Jt("new", "iframe_instance")),
            "iframe_instance_ref01"));
        iframeInstanceRef01Data!["account_id"] = setup.Idmap["account01"];
        iframeInstanceRef01Data!["payment_iframe_id"] = setup.Idmap["payment_iframe01"];

        var iframeInstanceRef01DataResult = iframeInstanceRef01Ent.Create(iframeInstanceRef01Data, null);
        iframeInstanceRef01Data = Helpers.ToMapAny(iframeInstanceRef01DataResult is IEntity iframeInstanceRef01DataEntity ? iframeInstanceRef01DataEntity.Data() : iframeInstanceRef01DataResult);
        Assert.True(iframeInstanceRef01Data != null, "expected create result to be a map");
        Assert.True(iframeInstanceRef01Data!["id"] != null, "expected created entity to have an id");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var iframeInstanceRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = iframeInstanceRef01Data!["id"],
        };
        iframeInstanceRef01MatchDt0["account_id"] = StructUtils.GetProp(setup.Idmap, "account_id") ?? StructUtils.GetProp(setup.Idmap, "account01");
        iframeInstanceRef01MatchDt0["payment_iframe_id"] = StructUtils.GetProp(setup.Idmap, "payment_iframe_id") ?? StructUtils.GetProp(setup.Idmap, "payment_iframe01");
        var iframeInstanceRef01DataDt0Loaded = iframeInstanceRef01Ent.Load(iframeInstanceRef01MatchDt0, null);
        var iframeInstanceRef01DataDt0LoadResult = Helpers.ToMapAny(iframeInstanceRef01DataDt0Loaded is IEntity iframeInstanceRef01DataDt0LoadedEntity ? iframeInstanceRef01DataDt0LoadedEntity.Data() : iframeInstanceRef01DataDt0Loaded);
        Assert.True(iframeInstanceRef01DataDt0LoadResult != null, "expected load result to be a map");
        if (!setup.Live)
        {
            Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(iframeInstanceRef01DataDt0LoadResult, "id"), StructUtils.GetProp(iframeInstanceRef01Data, "id")), "expected load result id to match");
        }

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
        var err = Assert.ThrowsAny<BluefinPayconexError>(() => client.IframeInstance().Load(
            new Dictionary<string, object?> { ["account_id"] = 1, ["id"] = "x", ["payment_iframe_id"] = "x" }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup IframeInstanceBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "iframe_instance",
            "IframeInstanceTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse iframe_instance test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = BluefinPayconexSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "iframe_instance01", "iframe_instance02", "iframe_instance03", "account01", "account02", "account03", "payment_iframe01" },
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
            "BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID"] = idmap,
            ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
            ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
            ["BLUEFIN_PAYCONEX_APIKEY"] = "",
            ["BLUEFIN_PAYCONEX_SECRET"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID"])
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
