// api_key entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using BluefinPayconexSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace BluefinPayconexSdk.Test;

public class ApiKeyEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public ApiKeyEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = BluefinPayconexSDK.TestSDK(null, null);
        var ent = testsdk.ApiKey();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = ApiKeyBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "create", "list", "update", "load", "remove" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "api_key." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"api_key.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/v4/accounts/{accountId}/api-keys\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"api_key.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/api-keys/{resourceId}\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"api_key.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/api-keys/{resourceId}\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"api_key.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}");
            BasicGetOnly(setup);
            return;
        }

        if (setup.Live)
        {
            foreach (var liveKey in new[] { "account01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID");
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
        var apiKeyRef01Ent = client.ApiKey();
        var apiKeyRef01Data = Helpers.ToMapAny(StructUtils.GetProp(
            StructUtils.GetPath(setup.Data, StructUtils.Jt("new", "api_key")),
            "api_key_ref01"));
        apiKeyRef01Data!["account_id"] = setup.Idmap["account01"];

        var apiKeyRef01DataResult = apiKeyRef01Ent.Create(apiKeyRef01Data, null);
        apiKeyRef01Data = Helpers.ToMapAny(apiKeyRef01DataResult is IEntity apiKeyRef01DataEntity ? apiKeyRef01DataEntity.Data() : apiKeyRef01DataResult);
        Assert.True(apiKeyRef01Data != null, "expected create result to be a map");
        Assert.True(apiKeyRef01Data!["id"] != null, "expected created entity to have an id");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var apiKeyRef01Match = new Dictionary<string, object?>
        {
            ["account_id"] = setup.Idmap["account01"],
        };

        var apiKeyRef01ListResult = apiKeyRef01Ent.List(apiKeyRef01Match, null);
        var apiKeyRef01List = apiKeyRef01ListResult as List<object?>;
        Assert.True(apiKeyRef01List != null,
            $"expected list result to be a list, got {apiKeyRef01ListResult?.GetType()}");

        var apiKeyRef01ListFound = StructUtils.Select(
            TestRunner.EntityListToData(apiKeyRef01List!),
            new Dictionary<string, object?> { ["id"] = apiKeyRef01Data!["id"] });
        Assert.False(StructUtils.IsEmpty(apiKeyRef01ListFound),
            "expected to find created entity in list");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // UPDATE
        var apiKeyRef01DataUp0Up = new Dictionary<string, object?>
        {
            ["id"] = apiKeyRef01Data!["id"],
            ["account_id"] = setup.Idmap["account_id"],
        };

        var apiKeyRef01MarkdefUp0Name = "expiresAt";
        var apiKeyRef01MarkdefUp0Value = $"Mark01-api_key_ref01_{setup.Now}";
        apiKeyRef01DataUp0Up[apiKeyRef01MarkdefUp0Name] = apiKeyRef01MarkdefUp0Value;

        var apiKeyRef01ResdataUp0Result = apiKeyRef01Ent.Update(apiKeyRef01DataUp0Up, null);
        var apiKeyRef01ResdataUp0 = Helpers.ToMapAny(apiKeyRef01ResdataUp0Result is IEntity apiKeyRef01ResdataUp0Entity ? apiKeyRef01ResdataUp0Entity.Data() : apiKeyRef01ResdataUp0Result);
        Assert.True(apiKeyRef01ResdataUp0 != null, "expected update result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(apiKeyRef01ResdataUp0, "id"), apiKeyRef01DataUp0Up["id"]), "expected update result id to match");
        Assert.True(Equals(apiKeyRef01ResdataUp0![apiKeyRef01MarkdefUp0Name], apiKeyRef01MarkdefUp0Value),
            $"expected {apiKeyRef01MarkdefUp0Name} to be updated, got {apiKeyRef01ResdataUp0[apiKeyRef01MarkdefUp0Name]}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var apiKeyRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = apiKeyRef01Data!["id"],
        };
        apiKeyRef01MatchDt0["account_id"] = StructUtils.GetProp(setup.Idmap, "account_id") ?? StructUtils.GetProp(setup.Idmap, "account01");
        var apiKeyRef01DataDt0Loaded = apiKeyRef01Ent.Load(apiKeyRef01MatchDt0, null);
        var apiKeyRef01DataDt0LoadResult = Helpers.ToMapAny(apiKeyRef01DataDt0Loaded is IEntity apiKeyRef01DataDt0LoadedEntity ? apiKeyRef01DataDt0LoadedEntity.Data() : apiKeyRef01DataDt0Loaded);
        Assert.True(apiKeyRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(apiKeyRef01DataDt0LoadResult, "id"), StructUtils.GetProp(apiKeyRef01Data, "id")), "expected load result id to match");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // REMOVE
        var apiKeyRef01MatchRm0 = new Dictionary<string, object?>
        {
            ["id"] = apiKeyRef01Data!["id"],
        };
        apiKeyRef01MatchRm0["account_id"] = StructUtils.GetProp(setup.Idmap, "account_id") ?? StructUtils.GetProp(setup.Idmap, "account01");
        apiKeyRef01Ent.Remove(apiKeyRef01MatchRm0, null);

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var apiKeyRef01MatchRt0 = new Dictionary<string, object?>
        {
            ["account_id"] = setup.Idmap["account01"],
        };

        var apiKeyRef01ListRt0Result = apiKeyRef01Ent.List(apiKeyRef01MatchRt0, null);
        var apiKeyRef01ListRt0 = apiKeyRef01ListRt0Result as List<object?>;
        Assert.True(apiKeyRef01ListRt0 != null,
            $"expected list result to be a list, got {apiKeyRef01ListRt0Result?.GetType()}");

        var apiKeyRef01ListRt0NotFound = StructUtils.Select(
            TestRunner.EntityListToData(apiKeyRef01ListRt0!),
            new Dictionary<string, object?> { ["id"] = apiKeyRef01Data!["id"] });
        Assert.True(StructUtils.IsEmpty(apiKeyRef01ListRt0NotFound),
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
            var liveId = setup.SyntheticOnly ? null : StructUtils.GetProp(setup.Idmap, "api_key01");
            liveId ??= "api_d193148ac2624de7b43a191682a8822f";
            TestRunner.LivePace();
            if (!TestRunner.LiveExisting(setup.Data, LIVE_STRICT, "api_key",
                "id", liveId,
                () => client.ApiKey().List(new Dictionary<string, object?> { ["account_id"] = setup.Idmap["account01"], }, null)))
            {
                return;
            }
        }

        // Bootstrap entity data from existing test data (no create step in flow).
        var apiKeyRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.api_key")));
        var apiKeyRef01Data = apiKeyRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(apiKeyRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var apiKeyRef01Ent = client.ApiKey();
        var apiKeyRef01Match = new Dictionary<string, object?>
        {
            ["account_id"] = setup.Idmap["account01"],
        };

        var apiKeyRef01ListResult = apiKeyRef01Ent.List(apiKeyRef01Match, null);
        var apiKeyRef01List = apiKeyRef01ListResult as List<object?>;
        Assert.True(apiKeyRef01List != null,
            $"expected list result to be a list, got {apiKeyRef01ListResult?.GetType()}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var apiKeyRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = apiKeyRef01Data!["id"],
        };
        apiKeyRef01MatchDt0["account_id"] = StructUtils.GetProp(setup.Idmap, "account_id") ?? StructUtils.GetProp(setup.Idmap, "account01");
        var apiKeyRef01DataDt0Loaded = apiKeyRef01Ent.Load(apiKeyRef01MatchDt0, null);
        var apiKeyRef01DataDt0LoadResult = Helpers.ToMapAny(apiKeyRef01DataDt0Loaded is IEntity apiKeyRef01DataDt0LoadedEntity ? apiKeyRef01DataDt0LoadedEntity.Data() : apiKeyRef01DataDt0Loaded);
        Assert.True(apiKeyRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(apiKeyRef01DataDt0LoadResult, "id"), StructUtils.GetProp(apiKeyRef01Data, "id")), "expected load result id to match");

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
        var err = Assert.ThrowsAny<BluefinPayconexError>(() => client.ApiKey().List(
            new Dictionary<string, object?> { ["account_id"] = 1 }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup ApiKeyBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "api_key",
            "ApiKeyTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse api_key test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = BluefinPayconexSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "api_key01", "api_key02", "api_key03", "account01", "account02", "account03" },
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
            "BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID"] = idmap,
            ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
            ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
            ["BLUEFIN_PAYCONEX_APIKEY"] = "",
            ["BLUEFIN_PAYCONEX_SECRET"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_API_KEY_ENTID"])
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
