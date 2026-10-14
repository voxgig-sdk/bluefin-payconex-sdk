// account_updater_update entity test - basic flow (generated from the API model).

using System.Text.Json;

using BluefinPayconexSdk.Feature;
using Voxgig.Struct;
using Xunit;

namespace BluefinPayconexSdk.Test;

public class AccountUpdaterUpdateEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    [Fact]
    public void Instance()
    {
        var testsdk = BluefinPayconexSDK.TestSDK(null, null);
        var ent = testsdk.AccountUpdaterUpdate();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = AccountUpdaterUpdateBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "load" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "account_updater_update." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live)
        {
            TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: " + "the flow loads a account_updater_update record it has no list to find");
            return;
        }
        var client = setup.Client;

        // Bootstrap entity data from existing test data (no create step in flow).
        var accountUpdaterUpdateRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.account_updater_update")));
        var accountUpdaterUpdateRef01Data = accountUpdaterUpdateRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(accountUpdaterUpdateRef01DataRaw[0][1])
            : null;

        // LOAD
        var accountUpdaterUpdateRef01Ent = client.AccountUpdaterUpdate();
        var accountUpdaterUpdateRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = accountUpdaterUpdateRef01Data!["id"],
        };
        accountUpdaterUpdateRef01MatchDt0["account_id"] = StructUtils.GetProp(setup.Idmap, "account_id") ?? StructUtils.GetProp(setup.Idmap, "account01");
        var accountUpdaterUpdateRef01DataDt0Loaded = accountUpdaterUpdateRef01Ent.Load(accountUpdaterUpdateRef01MatchDt0, null);
        var accountUpdaterUpdateRef01DataDt0LoadResult = Helpers.ToMapAny(accountUpdaterUpdateRef01DataDt0Loaded is IEntity le ? le.Data() : accountUpdaterUpdateRef01DataDt0Loaded);
        Assert.True(accountUpdaterUpdateRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(StructRunner.DeepEqual(accountUpdaterUpdateRef01DataDt0LoadResult!["id"], accountUpdaterUpdateRef01Data["id"]),
            "expected load result id to match");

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
        var err = Assert.ThrowsAny<BluefinPayconexError>(() => client.AccountUpdaterUpdate().Load(
            new Dictionary<string, object?> { ["account_id"] = 1, ["id"] = "x" }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup AccountUpdaterUpdateBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "account_updater_update",
            "AccountUpdaterUpdateTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse account_updater_update test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = BluefinPayconexSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "account_updater_update01", "account_updater_update02", "account_updater_update03", "account01" },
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
            "BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID"] = idmap,
            ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
            ["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] = "FALSE",
            ["BLUEFIN_PAYCONEX_APIKEY"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID"])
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
