// iframe_instance direct API tests (generated from the API model).

using System.Text.Json;

using Voxgig.Struct;
using Xunit;

namespace BluefinPayconexSdk.Test;

public class IframeInstanceDirectTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    [Fact]
    public void DirectLoad()
    {
        var setup = IframeInstanceDirectSetup(
            new Dictionary<string, object?> { ["id"] = "direct01" });
        var _mode = setup.Live ? "live" : "unit";
        var (_shouldSkip, _) = TestRunner.IsControlSkipped(
            "direct", "direct-load-iframe_instance", _mode);
        if (_shouldSkip)
        {
            return; // skipped via sdk-test-control.json
        }
        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        var client = setup.Client;

        var pathParams = new Dictionary<string, object?>();
        var query = new Dictionary<string, object?>();
        if (setup.Live)
        {
            pathParams["account_id"] = 120615523104L;
            pathParams["id"] = "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9";
            pathParams["payment_iframe_id"] = "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9";
        }
        else
        {
            pathParams["account_id"] = "direct01";
            pathParams["id"] = "direct02";
            pathParams["payment_iframe_id"] = "direct03";
        }

        var result = client.Direct(new Dictionary<string, object?>
        {
            ["path"] = "api/v4/accounts/{account_id}/payment-iframe/{payment_iframe_id}/instance/{id}",
            ["method"] = "GET",
            ["params"] = pathParams,
            ["query"] = query,
        });
        if (setup.Live)
        {
            if (!TestRunner.LiveOk(result))
            {
                TestRunner.LiveMiss(LIVE_STRICT, "Live load failed: " + TestRunner.LiveDescribe(result));
                return;
            }
            if (result["data"] == null)
            {
                TestRunner.LiveMiss(LIVE_STRICT, "Live load returned no data: " + TestRunner.LiveDescribe(result));
                return;
            }
        }
        else
        {
            Assert.True(Equals(result["ok"], true),
                $"expected ok to be true, got {result.GetValueOrDefault("err")}");
            Assert.Equal(200, Helpers.ToInt(result["status"]));
            Assert.NotNull(result["data"]);
        }

        if (!setup.Live)
        {
            if (result["data"] is Dictionary<string, object?> dataMap)
            {
                Assert.True(Equals(dataMap["id"], "direct01"),
                    $"expected data.id to be direct01, got {dataMap["id"]}");
            }
            Assert.Equal(setup.Body, result.GetValueOrDefault("text") as string);

            Assert.True(setup.Calls.Count == 1,
                $"expected 1 call, got {setup.Calls.Count}");
            var call = setup.Calls[0];
            var init = call["init"] as Dictionary<string, object?>;
            Assert.Equal("GET", init?["method"]);
            var url = call["url"] as string ?? "";
            Assert.Contains("direct01", url);
            Assert.Contains("direct02", url);
            Assert.Contains("direct03", url);
        }
    }

    private class IframeInstanceDirectSetupResult
    {
        public BluefinPayconexSDK Client = null!;
        public List<Dictionary<string, object?>> Calls = new();
        public bool Live;
        public Dictionary<string, object?> Idmap = new();
        public string Body = "";
    }

    private static IframeInstanceDirectSetupResult IframeInstanceDirectSetup(object? mockres)
    {
        TestRunner.LoadEnvLocal();

        var calls = new List<Dictionary<string, object?>>();

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID"] = new Dictionary<string, object?>(),
            ["BLUEFIN_PAYCONEX_TEST_LIVE"] = "FALSE",
            ["BLUEFIN_PAYCONEX_APIKEY"] = "",
            ["BLUEFIN_PAYCONEX_SECRET"] = "",
        });

        var live = Equals(env["BLUEFIN_PAYCONEX_TEST_LIVE"], "TRUE");

        if (live)
        {
            // sdk-test-control.json's test.client.options goes UNDER the
            // generated fields: it adds to the live client, it does not
            // redirect it, so the generated entries overwrite it here.
            var liveOpts = TestRunner.LiveClientOptions();
            foreach (var _kv in new Dictionary<string, object?>
            {
                ["apikey"] = env["BLUEFIN_PAYCONEX_APIKEY"],
                ["secret"] = env["BLUEFIN_PAYCONEX_SECRET"],
            })
            {
                liveOpts[_kv.Key] = _kv.Value;
            }
            var liveClient = new BluefinPayconexSDK(liveOpts);

            var idmap = new Dictionary<string, object?>();
            var entidRaw = env["BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID"];
            if (entidRaw is string entidStr && entidStr.StartsWith("{"))
            {
                try
                {
                    var el = JsonSerializer.Deserialize<JsonElement>(entidStr);
                    idmap = StructRunner.ConvertElement(el)
                        as Dictionary<string, object?> ?? idmap;
                }
                catch (JsonException)
                {
                }
            }
            else if (entidRaw is Dictionary<string, object?> entidMap)
            {
                idmap = entidMap;
            }
            // A path parameter's example stands in for an id *_ENTID does not give.
            idmap = new Dictionary<string, object?>(idmap);
            idmap.TryAdd("account01", 120615523104L);
            idmap.TryAdd("iframe_instance01", "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9");
            idmap.TryAdd("payment_iframe01", "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9");

            return new IframeInstanceDirectSetupResult
            {
                Client = liveClient,
                Calls = calls,
                Live = true,
                Idmap = idmap,
            };
        }

        var mockdata = mockres ?? new Dictionary<string, object?> { ["id"] = "direct01" };
        var body = JsonSerializer.Serialize(mockdata);

        Func<string, Dictionary<string, object?>, Dictionary<string, object?>> mockFetch =
            (url, init) =>
            {
                calls.Add(new Dictionary<string, object?>
                {
                    ["url"] = url,
                    ["init"] = init,
                });
                return new Dictionary<string, object?>
                {
                    ["status"] = 200,
                    ["statusText"] = "OK",
                    ["headers"] = new Dictionary<string, object?>(),
                    ["json"] = (Func<object?>)(() => mockdata),
                    ["body"] = body,
                };
            };

        var client = new BluefinPayconexSDK(new Dictionary<string, object?>
        {
            ["auth"] = null,
            ["base"] = "http://localhost:8080",
            ["system"] = new Dictionary<string, object?>
            {
                ["fetch"] = mockFetch,
            },
        });

        return new IframeInstanceDirectSetupResult
        {
            Client = client,
            Calls = calls,
            Live = false,
            Idmap = new Dictionary<string, object?>(),
            Body = body,
        };
    }
}
