<?php
declare(strict_types=1);

// Iframe entity test

require_once __DIR__ . '/../bluefinpayconex_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class IframeEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = BluefinPayconexSDK::test(null, null);
        $ent = $testsdk->Iframe(null);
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
            $client->Iframe(null)->list(["account_id" => 1], null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertSame('validate_failed', $err->sdk_code ?? null);
    }

    public function test_create_route(): void
    {
        $client = BluefinPayconexSDK::test(null, null);
        $dflt = BluefinPayconexSDK::test(null, ["params" => ["account_id" => 'route101']]);
        foreach ([[$client->Iframe(["account_id" => 'route101']), []], [$client->Iframe(null), ["account_id" => 'route101']],
            [$dflt->Iframe(null), []]] as [$ent, $data]) {
            $this->assertSame($ent, $ent->create($data, null));
        }
    }

    public function test_direct_route(): void
    {
        $given = ["account_id" => 'route101'];
        $fetchdef = BluefinPayconexSDK::test(null, ["params" => $given])
            ->prepare(["path" => '/api/v4/accounts/{accountId}/payment-iframe', "method" => "GET"]);
        foreach ($given as $val) {
            $this->assertStringContainsString((string) $val, $fetchdef["url"]);
        }
    }

    public function test_basic_flow(): void
    {
        $setup = iframe_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["create", "list"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "iframe." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"iframe.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"iframe.update.2","state":"excluded","attempted":false,"reason":"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/payment-iframe/{iframeId}"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"iframe.remove.4","state":"excluded","attempted":false,"reason":"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/payment-iframe/{iframeId}"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"iframe.list.5","state":"excluded","attempted":false,"reason":"GET-only live run: checks a removal this run does not make"}' . "\n");
        if (!empty($setup["live"])) {
            foreach (["account01" => '120615523104'] as $_liveKey => $_liveEx) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    $setup["idmap"][$_liveKey] = $_liveEx;
                }
            }
        }
        $client = $setup["client"];

        // Bootstrap entity data from existing test data.
        $iframe_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.iframe")));
        $iframe_ref01_data = null;
        if (count($iframe_ref01_data_raw) > 0) {
            $iframe_ref01_data = Helpers::to_map($iframe_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $iframe_ref01_ent = $client->Iframe(null);
        $iframe_ref01_match = [
            "account_id" => $setup["idmap"]["account01"],
        ];

        $iframe_ref01_list_result = $iframe_ref01_ent->list($iframe_ref01_match, null);
        $this->assertIsArray($iframe_ref01_list_result);

            return;
        }

        if (!empty($setup["live"])) {
            foreach (["account01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID");
                }
            }
        }
        $client = $setup["client"];

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // CREATE
        $iframe_ref01_ent = $client->Iframe(null);
        $iframe_ref01_data = Helpers::to_map(Vs::getprop(
            Vs::getpath($setup["data"], "new.iframe"), "iframe_ref01"));
        $iframe_ref01_data["account_id"] = $setup["idmap"]["account01"];

        $iframe_ref01_data_result = $iframe_ref01_ent->create($iframe_ref01_data, null);
        $iframe_ref01_data = Helpers::to_map(is_object($iframe_ref01_data_result) && method_exists($iframe_ref01_data_result, 'data_get') ? $iframe_ref01_data_result->data_get() : $iframe_ref01_data_result);
        $this->assertNotNull($iframe_ref01_data);
        $this->assertNotNull($iframe_ref01_data["id"]);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $iframe_ref01_match = [
            "account_id" => $setup["idmap"]["account01"],
        ];

        $iframe_ref01_list_result = $iframe_ref01_ent->list($iframe_ref01_match, null);
        $this->assertIsArray($iframe_ref01_list_result);

        $found_item = sdk_select(
            Runner::entity_list_to_data($iframe_ref01_list_result),
            ["id" => $iframe_ref01_data["id"]]);
        $this->assertNotEmpty($found_item);

    }
}

function iframe_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/iframe/IframeTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = BluefinPayconexSDK::test($options, $extra);

    // Generate idmap.
    $idmap = [];
    foreach (["iframe01", "iframe02", "iframe03", "account01", "account02", "account03"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID" => $idmap,
        "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
        "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY" => "",
        "BLUEFIN_PAYCONEX_SECRET" => "",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID"]);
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
