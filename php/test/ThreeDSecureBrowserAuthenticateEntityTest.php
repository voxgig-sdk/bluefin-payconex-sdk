<?php
declare(strict_types=1);

// ThreeDSecureBrowserAuthenticate entity test

require_once __DIR__ . '/../bluefinpayconex_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class ThreeDSecureBrowserAuthenticateEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = BluefinPayconexSDK::test(null, null);
        $ent = $testsdk->ThreeDSecureBrowserAuthenticate(null);
        $this->assertNotNull($ent);
    }

    public function test_validate(): void
    {
        $cfg = BluefinPayconexConfig::shared_config();
        if (!isset($cfg["feature"]["validate"])) {
            $this->markTestSkipped('feature not present in this SDK: validate');
        }
        $client = BluefinPayconexSDK::test(null, ["feature" => ["validate" => ["active" => true]]]);
        $err = null;
        try {
            $client->ThreeDSecureBrowserAuthenticate(null)->create(["account_id" => 1, "resource_id" => 'x'], null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertSame('validate_failed', $err->sdk_code ?? null);
    }

    public function test_create_route(): void
    {
        $client = BluefinPayconexSDK::test(null, null);
        $dflt = BluefinPayconexSDK::test(null, ["params" => ["account_id" => 'route101', "resource_id" => 'route102']]);
        foreach ([[$client->ThreeDSecureBrowserAuthenticate(["account_id" => 'route101', "resource_id" => 'route102']), []], [$client->ThreeDSecureBrowserAuthenticate(null), ["account_id" => 'route101', "resource_id" => 'route102']],
            [$dflt->ThreeDSecureBrowserAuthenticate(null), []]] as [$ent, $data]) {
            $this->assertSame($ent, $ent->create($data, null));
        }
    }

    public function test_direct_route(): void
    {
        $given = ["account_id" => 'route101', "resource_id" => 'route102'];
        $fetchdef = BluefinPayconexSDK::test(null, ["params" => $given])
            ->prepare(["path" => '/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate', "method" => "GET"]);
        foreach ($given as $val) {
            $this->assertStringContainsString((string) $val, $fetchdef["url"]);
        }
    }

    public function test_basic_flow(): void
    {
        $setup = three_d_secure_browser_authenticate_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["create"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "three_d_secure_browser_authenticate." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"three_d_secure_browser_authenticate.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate"}' . "\n");
            $this->markTestSkipped('Live coverage incomplete: three_d_secure_browser_authenticate.create.0 excluded (GET-only live run: needs POST /api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate)');
        }

        if (!empty($setup["live"])) {
            foreach (["account01", "resource01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID");
                }
            }
        }
        $client = $setup["client"];

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // CREATE
        $three_d_secure_browser_authenticate_ref01_ent = $client->ThreeDSecureBrowserAuthenticate(null);
        $three_d_secure_browser_authenticate_ref01_data = Helpers::to_map(Vs::getprop(
            Vs::getpath($setup["data"], "new.three_d_secure_browser_authenticate"), "three_d_secure_browser_authenticate_ref01"));
        $three_d_secure_browser_authenticate_ref01_data["account_id"] = $setup["idmap"]["account01"];
        $three_d_secure_browser_authenticate_ref01_data["resource_id"] = $setup["idmap"]["resource01"];

        $three_d_secure_browser_authenticate_ref01_data_result = $three_d_secure_browser_authenticate_ref01_ent->create($three_d_secure_browser_authenticate_ref01_data, null);
        $three_d_secure_browser_authenticate_ref01_data = Helpers::to_map(is_object($three_d_secure_browser_authenticate_ref01_data_result) && method_exists($three_d_secure_browser_authenticate_ref01_data_result, 'data_get') ? $three_d_secure_browser_authenticate_ref01_data_result->data_get() : $three_d_secure_browser_authenticate_ref01_data_result);
        $this->assertNotNull($three_d_secure_browser_authenticate_ref01_data);

    }
}

function three_d_secure_browser_authenticate_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/three_d_secure_browser_authenticate/ThreeDSecureBrowserAuthenticateTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = BluefinPayconexSDK::test($options, $extra);

    // Generate idmap.
    $idmap = [];
    foreach (["three_d_secure_browser_authenticate01", "three_d_secure_browser_authenticate02", "three_d_secure_browser_authenticate03", "account01", "account02", "account03", "resource01"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID" => $idmap,
        "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
        "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY" => "",
        "BLUEFIN_PAYCONEX_SECRET" => "",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_AUTHENTICATE_ENTID"]);
    if ($idmap_resolved === null) {
        $idmap_resolved = Helpers::to_map($idmap);
    }

    if ($env["BLUEFIN_PAYCONEX_TEST_LIVE"] === "TRUE") {
        $merged_opts = Vs::merge([
            // FIRST, so the generated fields below win: sdk-test-control.json's
            // test.client.options adds to the live client, it does not redirect it.
            Runner::live_client_options(),
            [
                "apikey" => $env["BLUEFIN_PAYCONEX_APIKEY"],
                "secret" => $env["BLUEFIN_PAYCONEX_SECRET"],
            ],
            // ismap, not a plain "?? []" default: an empty PHP array is a
            // LIST, and a non-map later entry REPLACES the accumulated map in
            // merge - so the no-extras call discarded live_client_options()
            // and the apikey/server map above it.
            Vs::ismap($extra) ? $extra : new \stdClass(),
        ]);
        // "?? []" because merge legitimately answers with a stdClass when every
        // contributing entry is an EMPTY map - an SDK with no apikey and no
        // server variables generates an empty middle entry, so that is the
        // common case, not the edge one. to_map returns null for a non-array by
        // design, and the constructor takes a non-nullable array, so without the
        // fallback every such SDK died on "must be of type array, null given"
        // the moment live mode was switched on. Offline mode never reaches this
        // branch, which is why the offline suite stayed green.
        $client = new BluefinPayconexSDK(Helpers::to_map($merged_opts) ?? []);
    }

    $live = $env["BLUEFIN_PAYCONEX_TEST_LIVE"] === "TRUE";
    return [
        "client" => $client,
        "data" => $entity_data,
        "idmap" => $idmap_resolved,
        "env" => $env,
        "explain" => $env["BLUEFIN_PAYCONEX_TEST_EXPLAIN"] === "TRUE",
        "live" => $live,
        "synthetic_only" => $live && !$idmap_overridden,
        "now" => (int)(microtime(true) * 1000),
    ];
}
