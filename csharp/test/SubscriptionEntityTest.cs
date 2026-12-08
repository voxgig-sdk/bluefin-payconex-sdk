// subscription entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using BluefinPayconexSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace BluefinPayconexSdk.Test;

public class SubscriptionEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public SubscriptionEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = BluefinPayconexSDK.TestSDK(null, null);
        var ent = testsdk.Subscription();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = SubscriptionBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "update", "load" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "subscription." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"subscription.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}\"}");
            BasicGetOnly(setup);
            return;
        }

        if (setup.Live)
        {
            foreach (var liveKey in new[] { "account01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID");
                    return;
                }
            }
        }
        if (setup.Live)
        {
            TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: " + "the flow updates a subscription record it did not create");
            return;
        }
        var client = setup.Client;

        // Bootstrap entity data from existing test data (no create step in flow).
        var subscriptionRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.subscription")));
        var subscriptionRef01Data = subscriptionRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(subscriptionRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // UPDATE
        var subscriptionRef01Ent = client.Subscription();
        var subscriptionRef01DataUp0Up = new Dictionary<string, object?>
        {
            ["id"] = subscriptionRef01Data!["id"],
            ["account_id"] = setup.Idmap["account_id"],
        };

        var subscriptionRef01MarkdefUp0Name = "createdAt";
        var subscriptionRef01MarkdefUp0Value = $"Mark01-subscription_ref01_{setup.Now}";
        subscriptionRef01DataUp0Up[subscriptionRef01MarkdefUp0Name] = subscriptionRef01MarkdefUp0Value;

        var subscriptionRef01ResdataUp0Result = subscriptionRef01Ent.Update(subscriptionRef01DataUp0Up, null);
        var subscriptionRef01ResdataUp0 = Helpers.ToMapAny(subscriptionRef01ResdataUp0Result is IEntity subscriptionRef01ResdataUp0Entity ? subscriptionRef01ResdataUp0Entity.Data() : subscriptionRef01ResdataUp0Result);
        Assert.True(subscriptionRef01ResdataUp0 != null, "expected update result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(subscriptionRef01ResdataUp0, "id"), subscriptionRef01DataUp0Up["id"]), "expected update result id to match");
        Assert.True(Equals(subscriptionRef01ResdataUp0![subscriptionRef01MarkdefUp0Name], subscriptionRef01MarkdefUp0Value),
            $"expected {subscriptionRef01MarkdefUp0Name} to be updated, got {subscriptionRef01ResdataUp0[subscriptionRef01MarkdefUp0Name]}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var subscriptionRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = subscriptionRef01Data!["id"],
        };
        subscriptionRef01MatchDt0["account_id"] = StructUtils.GetProp(setup.Idmap, "account_id") ?? StructUtils.GetProp(setup.Idmap, "account01");
        var subscriptionRef01DataDt0Loaded = subscriptionRef01Ent.Load(subscriptionRef01MatchDt0, null);
        var subscriptionRef01DataDt0LoadResult = Helpers.ToMapAny(subscriptionRef01DataDt0Loaded is IEntity subscriptionRef01DataDt0LoadedEntity ? subscriptionRef01DataDt0LoadedEntity.Data() : subscriptionRef01DataDt0Loaded);
        Assert.True(subscriptionRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(subscriptionRef01DataDt0LoadResult, "id"), StructUtils.GetProp(subscriptionRef01Data, "id")), "expected load result id to match");

    }

    private static void BasicGetOnly(EntityTestSetup setup)
    {
        if (setup.Live && (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, "account01") == null))
        {
            setup.Idmap["account01"] = 120615523104L;
        }
        if (setup.Live && (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, "subscription01") == null))
        {
            setup.Idmap["subscription01"] = "css_42ffe2fd59e74d719970f1c966430323";
        }
        var client = setup.Client;
        if (setup.Live && !TestRunner.LiveExisting(setup.Data, LIVE_STRICT, "subscription",
            "id", StructUtils.GetProp(setup.Idmap, "subscription01"),
            () => new List<object?> { new Dictionary<string, object?> { ["id"] = StructUtils.GetProp(setup.Idmap, "subscription01") } }))
        {
            return;
        }

        // Bootstrap entity data from existing test data (no create step in flow).
        var subscriptionRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.subscription")));
        var subscriptionRef01Data = subscriptionRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(subscriptionRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var subscriptionRef01Ent = client.Subscription();
        var subscriptionRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = subscriptionRef01Data!["id"],
        };
        subscriptionRef01MatchDt0["account_id"] = StructUtils.GetProp(setup.Idmap, "account_id") ?? StructUtils.GetProp(setup.Idmap, "account01");
        var subscriptionRef01DataDt0Loaded = subscriptionRef01Ent.Load(subscriptionRef01MatchDt0, null);
        var subscriptionRef01DataDt0LoadResult = Helpers.ToMapAny(subscriptionRef01DataDt0Loaded is IEntity subscriptionRef01DataDt0LoadedEntity ? subscriptionRef01DataDt0LoadedEntity.Data() : subscriptionRef01DataDt0Loaded);
        Assert.True(subscriptionRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(subscriptionRef01DataDt0LoadResult, "id"), StructUtils.GetProp(subscriptionRef01Data, "id")), "expected load result id to match");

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
        var err = Assert.ThrowsAny<BluefinPayconexError>(() => client.Subscription().Load(
            new Dictionary<string, object?> { ["account_id"] = 1, ["id"] = "x" }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup SubscriptionBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "subscription",
            "SubscriptionTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse subscription test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = BluefinPayconexSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "subscription01", "subscription02", "subscription03", "account01", "account02", "account03" },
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
            "BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"] = idmap,
            ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
            ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
            ["BLUEFIN_PAYCONEX_APIKEY"] = "",
            ["BLUEFIN_PAYCONEX_SECRET"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"])
            ?? Helpers.ToMapAny(idmap)
            ?? new Dictionary<string, object?>();

        // Add account_id alias for the update test.
        if (StructUtils.GetProp(idmapResolved, "account_id") == null)
        {
            idmapResolved["account_id"] = StructUtils.GetProp(idmapResolved, "account01");
        }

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
