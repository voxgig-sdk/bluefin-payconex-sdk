// dynamic_descriptor entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using BluefinPayconexSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace BluefinPayconexSdk.Test;

public class DynamicDescriptorEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public DynamicDescriptorEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = BluefinPayconexSDK.TestSDK(null, null);
        var ent = testsdk.DynamicDescriptor();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = DynamicDescriptorBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "create", "list", "update", "load", "remove" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "dynamic_descriptor." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"dynamic_descriptor.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/dynamic_descriptors\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"dynamic_descriptor.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"dynamic_descriptor.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/dynamic_descriptors/{id}\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"dynamic_descriptor.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}");
            BasicGetOnly(setup);
            return;
        }

        if (setup.Live)
        {
            foreach (var liveKey in new[] { "account01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID");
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
        var dynamicDescriptorRef01Ent = client.DynamicDescriptor();
        var dynamicDescriptorRef01Data = Helpers.ToMapAny(StructUtils.GetProp(
            StructUtils.GetPath(setup.Data, StructUtils.Jt("new", "dynamic_descriptor")),
            "dynamic_descriptor_ref01"));
        dynamicDescriptorRef01Data!["account_id"] = setup.Idmap["account01"];

        var dynamicDescriptorRef01DataResult = dynamicDescriptorRef01Ent.Create(dynamicDescriptorRef01Data, null);
        dynamicDescriptorRef01Data = Helpers.ToMapAny(dynamicDescriptorRef01DataResult is IEntity dynamicDescriptorRef01DataEntity ? dynamicDescriptorRef01DataEntity.Data() : dynamicDescriptorRef01DataResult);
        Assert.True(dynamicDescriptorRef01Data != null, "expected create result to be a map");
        Assert.True(dynamicDescriptorRef01Data!["id"] != null, "expected created entity to have an id");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var dynamicDescriptorRef01Match = new Dictionary<string, object?>
        {
            ["account_id"] = setup.Idmap["account01"],
        };

        var dynamicDescriptorRef01ListResult = dynamicDescriptorRef01Ent.List(dynamicDescriptorRef01Match, null);
        var dynamicDescriptorRef01List = dynamicDescriptorRef01ListResult as List<object?>;
        Assert.True(dynamicDescriptorRef01List != null,
            $"expected list result to be a list, got {dynamicDescriptorRef01ListResult?.GetType()}");

        var dynamicDescriptorRef01ListFound = StructUtils.Select(
            TestRunner.EntityListToData(dynamicDescriptorRef01List!),
            new Dictionary<string, object?> { ["id"] = dynamicDescriptorRef01Data!["id"] });
        Assert.False(StructUtils.IsEmpty(dynamicDescriptorRef01ListFound),
            "expected to find created entity in list");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // UPDATE
        var dynamicDescriptorRef01DataUp0Up = new Dictionary<string, object?>
        {
            ["id"] = dynamicDescriptorRef01Data!["id"],
            ["account_id"] = setup.Idmap["account_id"],
        };

        var dynamicDescriptorRef01MarkdefUp0Name = "city";
        var dynamicDescriptorRef01MarkdefUp0Value = $"Mark01-dynamic_descriptor_ref01_{setup.Now}";
        dynamicDescriptorRef01DataUp0Up[dynamicDescriptorRef01MarkdefUp0Name] = dynamicDescriptorRef01MarkdefUp0Value;

        var dynamicDescriptorRef01ResdataUp0Result = dynamicDescriptorRef01Ent.Update(dynamicDescriptorRef01DataUp0Up, null);
        var dynamicDescriptorRef01ResdataUp0 = Helpers.ToMapAny(dynamicDescriptorRef01ResdataUp0Result is IEntity dynamicDescriptorRef01ResdataUp0Entity ? dynamicDescriptorRef01ResdataUp0Entity.Data() : dynamicDescriptorRef01ResdataUp0Result);
        Assert.True(dynamicDescriptorRef01ResdataUp0 != null, "expected update result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(dynamicDescriptorRef01ResdataUp0, "id"), dynamicDescriptorRef01DataUp0Up["id"]), "expected update result id to match");
        Assert.True(Equals(dynamicDescriptorRef01ResdataUp0![dynamicDescriptorRef01MarkdefUp0Name], dynamicDescriptorRef01MarkdefUp0Value),
            $"expected {dynamicDescriptorRef01MarkdefUp0Name} to be updated, got {dynamicDescriptorRef01ResdataUp0[dynamicDescriptorRef01MarkdefUp0Name]}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var dynamicDescriptorRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = dynamicDescriptorRef01Data!["id"],
        };
        dynamicDescriptorRef01MatchDt0["account_id"] = StructUtils.GetProp(setup.Idmap, "account_id") ?? StructUtils.GetProp(setup.Idmap, "account01");
        var dynamicDescriptorRef01DataDt0Loaded = dynamicDescriptorRef01Ent.Load(dynamicDescriptorRef01MatchDt0, null);
        var dynamicDescriptorRef01DataDt0LoadResult = Helpers.ToMapAny(dynamicDescriptorRef01DataDt0Loaded is IEntity dynamicDescriptorRef01DataDt0LoadedEntity ? dynamicDescriptorRef01DataDt0LoadedEntity.Data() : dynamicDescriptorRef01DataDt0Loaded);
        Assert.True(dynamicDescriptorRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(dynamicDescriptorRef01DataDt0LoadResult, "id"), StructUtils.GetProp(dynamicDescriptorRef01Data, "id")), "expected load result id to match");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // REMOVE
        var dynamicDescriptorRef01MatchRm0 = new Dictionary<string, object?>
        {
            ["id"] = dynamicDescriptorRef01Data!["id"],
        };
        dynamicDescriptorRef01MatchRm0["account_id"] = StructUtils.GetProp(setup.Idmap, "account_id") ?? StructUtils.GetProp(setup.Idmap, "account01");
        dynamicDescriptorRef01Ent.Remove(dynamicDescriptorRef01MatchRm0, null);

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var dynamicDescriptorRef01MatchRt0 = new Dictionary<string, object?>
        {
            ["account_id"] = setup.Idmap["account01"],
        };

        var dynamicDescriptorRef01ListRt0Result = dynamicDescriptorRef01Ent.List(dynamicDescriptorRef01MatchRt0, null);
        var dynamicDescriptorRef01ListRt0 = dynamicDescriptorRef01ListRt0Result as List<object?>;
        Assert.True(dynamicDescriptorRef01ListRt0 != null,
            $"expected list result to be a list, got {dynamicDescriptorRef01ListRt0Result?.GetType()}");

        var dynamicDescriptorRef01ListRt0NotFound = StructUtils.Select(
            TestRunner.EntityListToData(dynamicDescriptorRef01ListRt0!),
            new Dictionary<string, object?> { ["id"] = dynamicDescriptorRef01Data!["id"] });
        Assert.True(StructUtils.IsEmpty(dynamicDescriptorRef01ListRt0NotFound),
            "expected removed entity to not be in list");

    }

    private static void BasicGetOnly(EntityTestSetup setup)
    {
        if (setup.Live && (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, "account01") == null))
        {
            setup.Idmap["account01"] = 180000027666L;
        }
        var client = setup.Client;
        if (setup.Live)
        {
            var liveId = setup.SyntheticOnly ? null : StructUtils.GetProp(setup.Idmap, "dynamic_descriptor01");
            liveId ??= "ddesc_1669911404412ae74cd5eef8f463495d6b";
            TestRunner.LivePace();
            if (!TestRunner.LiveExisting(setup.Data, LIVE_STRICT, "dynamic_descriptor",
                "id", liveId,
                () => client.DynamicDescriptor().List(new Dictionary<string, object?> { ["account_id"] = setup.Idmap["account01"], }, null)))
            {
                return;
            }
        }

        // Bootstrap entity data from existing test data (no create step in flow).
        var dynamicDescriptorRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.dynamic_descriptor")));
        var dynamicDescriptorRef01Data = dynamicDescriptorRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(dynamicDescriptorRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var dynamicDescriptorRef01Ent = client.DynamicDescriptor();
        var dynamicDescriptorRef01Match = new Dictionary<string, object?>
        {
            ["account_id"] = setup.Idmap["account01"],
        };

        var dynamicDescriptorRef01ListResult = dynamicDescriptorRef01Ent.List(dynamicDescriptorRef01Match, null);
        var dynamicDescriptorRef01List = dynamicDescriptorRef01ListResult as List<object?>;
        Assert.True(dynamicDescriptorRef01List != null,
            $"expected list result to be a list, got {dynamicDescriptorRef01ListResult?.GetType()}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var dynamicDescriptorRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = dynamicDescriptorRef01Data!["id"],
        };
        dynamicDescriptorRef01MatchDt0["account_id"] = StructUtils.GetProp(setup.Idmap, "account_id") ?? StructUtils.GetProp(setup.Idmap, "account01");
        var dynamicDescriptorRef01DataDt0Loaded = dynamicDescriptorRef01Ent.Load(dynamicDescriptorRef01MatchDt0, null);
        var dynamicDescriptorRef01DataDt0LoadResult = Helpers.ToMapAny(dynamicDescriptorRef01DataDt0Loaded is IEntity dynamicDescriptorRef01DataDt0LoadedEntity ? dynamicDescriptorRef01DataDt0LoadedEntity.Data() : dynamicDescriptorRef01DataDt0Loaded);
        Assert.True(dynamicDescriptorRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(dynamicDescriptorRef01DataDt0LoadResult, "id"), StructUtils.GetProp(dynamicDescriptorRef01Data, "id")), "expected load result id to match");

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
        var err = Assert.ThrowsAny<BluefinPayconexError>(() => client.DynamicDescriptor().List(
            new Dictionary<string, object?> { ["account_id"] = 1 }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup DynamicDescriptorBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "dynamic_descriptor",
            "DynamicDescriptorTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse dynamic_descriptor test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = BluefinPayconexSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "dynamic_descriptor01", "dynamic_descriptor02", "dynamic_descriptor03", "account01", "account02", "account03" },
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
            "BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"] = idmap,
            ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
            ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
            ["BLUEFIN_PAYCONEX_APIKEY"] = "",
            ["BLUEFIN_PAYCONEX_SECRET"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"])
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
