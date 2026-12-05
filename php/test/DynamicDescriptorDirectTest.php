<?php
declare(strict_types=1);

// DynamicDescriptor direct test

require_once __DIR__ . '/../bluefinpayconex_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;

class DynamicDescriptorDirectTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    private static function liveOk(array $result): bool
    {
        $status = Helpers::to_int($result["status"] ?? 0);
        return empty($result["err"]) && !empty($result["ok"]) && $status >= 200 && $status < 300;
    }

    public function test_direct_list_dynamic_descriptor(): void
    {
        $setup = dynamic_descriptor_direct_setup([
            ["id" => "direct01"],
            ["id" => "direct02"],
        ]);
        [$_shouldSkip, $_reason] = Runner::is_control_skipped("direct", "direct-list-dynamic_descriptor", $setup["live"] ? "live" : "unit");
        if ($_shouldSkip) {
            $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
            return;
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE" && null === ($setup["idmap"]['account01'] ?? null)) {
            fwrite(STDOUT, 'LIVE STEP {"id":"direct-list-dynamic_descriptor","state":"excluded","attempted":false,"reason":"GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives"}' . "\n");
            $this->markTestSkipped('Live coverage incomplete: direct-list-dynamic_descriptor excluded (GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives)');
        }
        if ($setup["live"]) {
            foreach (["account01"] as $_liveKey) {
                if (null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live test blocked: needs " . $_liveKey . " via BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID");
                }
            }
        }
        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        $client = $setup["client"];

        $params = [];
        $query = [];
        $params["account_id"] = $setup["live"] ? ($setup["idmap"]["account01"] ?? null) : "direct01";

        $result = $client->direct([
            "path" => "api/v4/accounts/{account_id}/dynamic_descriptors",
            "method" => "GET",
            "params" => $params,
            "query" => $query,
        ]);
        if ($setup["live"]) {
            if (!self::liveOk($result)) {
                Runner::live_miss(self::LIVE_STRICT, "Live list failed: " . Runner::live_describe($result));
            }
            if (null === Runner::live_list($result["data"] ?? null)) {
                Runner::live_miss(self::LIVE_STRICT, "Live list returned no list: " . Runner::live_describe($result));
            }
            $this->assertIsArray(Runner::live_list($result["data"]));
        } else {
            $this->assertArrayNotHasKey("err", $result);
            $this->assertTrue($result["ok"]);
            $this->assertEquals(200, Helpers::to_int($result["status"]));
            $this->assertIsArray($result["data"]);
            $this->assertCount(2, $result["data"]);
            $this->assertSame($setup["body"], $result["text"]);
            $this->assertCount(1, $setup["calls"]);
        }
    }

    public function test_direct_load_dynamic_descriptor(): void
    {
        $setup = dynamic_descriptor_direct_setup(["id" => "direct01"]);
        [$_shouldSkip, $_reason] = Runner::is_control_skipped("direct", "direct-load-dynamic_descriptor", $setup["live"] ? "live" : "unit");
        if ($_shouldSkip) {
            $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
            return;
        }
        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        $client = $setup["client"];

        $params = [];
        $query = [];
        if ($setup["live"]) {
            $params["account_id"] = 180000027666;
            $params["id"] = "ddesc_1669911404412ae74cd5eef8f463495d6b";
        } else {
            $params["account_id"] = "direct01";
            $params["id"] = "direct02";
        }

        $result = $client->direct([
            "path" => "api/v4/accounts/{account_id}/dynamic_descriptors/{id}",
            "method" => "GET",
            "params" => $params,
            "query" => $query,
        ]);
        if ($setup["live"]) {
            if (!self::liveOk($result)) {
                Runner::live_miss(self::LIVE_STRICT, "Live load failed: " . Runner::live_describe($result));
            }
            if (null === ($result["data"] ?? null)) {
                Runner::live_miss(self::LIVE_STRICT, "Live load returned no data: " . Runner::live_describe($result));
            }
            $this->assertNotNull($result["data"]);
        } else {
            $this->assertArrayNotHasKey("err", $result);
            $this->assertTrue($result["ok"]);
            $this->assertEquals(200, Helpers::to_int($result["status"]));
            $this->assertNotNull($result["data"]);
            if (is_array($result["data"]) && isset($result["data"]["id"])) {
                $this->assertEquals("direct01", $result["data"]["id"]);
            }
            $this->assertSame($setup["body"], $result["text"]);
            $this->assertCount(1, $setup["calls"]);
        }
    }

}


function dynamic_descriptor_direct_setup($mockres)
{
    Runner::load_env_local();

    $calls = new \ArrayObject();

    $env = Runner::env_override([
        "BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID" => [],
        "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY" => "",
        "BLUEFIN_PAYCONEX_SECRET" => "",
    ]);

    $live = $env["BLUEFIN_PAYCONEX_TEST_LIVE"] === "TRUE";

    if ($live) {
        // Merged so the generated fields win: sdk-test-control.json's
        // test.client.options adds to the live client, it does not redirect it.
        $merged_opts = array_merge(Runner::live_client_options(), [
            "apikey" => $env["BLUEFIN_PAYCONEX_APIKEY"],
            "secret" => $env["BLUEFIN_PAYCONEX_SECRET"],
        ]);
        $client = new BluefinPayconexSDK($merged_opts);
        $idmap = $env["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"] ?? [];
        // A path parameter's example stands in for an id *_ENTID does not give.
        $idmap = array_merge(["account01" => 180000027666, "dynamic_descriptor01" => 'ddesc_1669911404412ae74cd5eef8f463495d6b'],
            is_array($idmap) ? $idmap : []);
        return [
            "client" => $client,
            "calls" => $calls,
            "live" => true,
            "idmap" => is_array($idmap) ? $idmap : [],
        ];
    }

    $mockres = $mockres ?? ["id" => "direct01"];
    $body = json_encode($mockres);

    $mock_fetch = function ($url, $init) use ($calls, $mockres, $body) {
        $calls[] = ["url" => $url, "init" => $init];
        return [
            [
                "status" => 200,
                "statusText" => "OK",
                "headers" => [],
                "json" => function () use ($mockres) {
                    return $mockres;
                },
                "body" => $body,
            ],
            null,
        ];
    };

    $client = new BluefinPayconexSDK([
        "auth" => null,
        "base" => "http://localhost:8080",
        "system" => [
            "fetch" => $mock_fetch,
        ],
    ]);

    return [
        "client" => $client,
        "calls" => $calls,
        "live" => false,
        "idmap" => [],
        "body" => $body,
    ];
}
