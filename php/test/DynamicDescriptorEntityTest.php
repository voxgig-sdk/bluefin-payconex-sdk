<?php
declare(strict_types=1);

// DynamicDescriptor entity test

require_once __DIR__ . '/../bluefinpayconex_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class DynamicDescriptorEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = BluefinPayconexSDK::test(null, null);
        $ent = $testsdk->DynamicDescriptor(null);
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
            $client->DynamicDescriptor(null)->list(["account_id" => 1], null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertSame('validate_failed', $err->sdk_code ?? null);
    }

    public function test_create_route(): void
    {
        $client = BluefinPayconexSDK::test(null, null);
        $dflt = BluefinPayconexSDK::test(null, ["params" => ["account_id" => 'route101']]);
        foreach ([[$client->DynamicDescriptor(["account_id" => 'route101']), []], [$client->DynamicDescriptor(null), ["account_id" => 'route101']],
            [$dflt->DynamicDescriptor(null), []]] as [$ent, $data]) {
            $this->assertSame($ent, $ent->create($data, null));
        }
    }

    public function test_direct_route(): void
    {
        $given = ["account_id" => 'route101'];
        $fetchdef = BluefinPayconexSDK::test(null, ["params" => $given])
            ->prepare(["path" => '/api/v4/accounts/{accountId}/dynamic_descriptors', "method" => "GET"]);
        foreach ($given as $val) {
            $this->assertStringContainsString((string) $val, $fetchdef["url"]);
        }
    }

    public function test_basic_flow(): void
    {
        $setup = dynamic_descriptor_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["create", "list", "update", "load", "remove"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "dynamic_descriptor." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"dynamic_descriptor.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /api/v4/accounts/{accountId}/dynamic_descriptors"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"dynamic_descriptor.update.2","state":"excluded","attempted":false,"reason":"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/dynamic_descriptors/{id}"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"dynamic_descriptor.remove.4","state":"excluded","attempted":false,"reason":"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/dynamic_descriptors/{id}"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"dynamic_descriptor.list.5","state":"excluded","attempted":false,"reason":"GET-only live run: checks a removal this run does not make"}' . "\n");
        if (!empty($setup["live"])) {
            foreach (["account01" => 180000027666] as $_liveKey => $_liveEx) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    $setup["idmap"][$_liveKey] = $_liveEx;
                }
            }
        }
        $client = $setup["client"];
        if (!empty($setup["live"])) {
            $_liveId = empty($setup["synthetic_only"]) ? ($setup["idmap"]["dynamic_descriptor01"] ?? null) : null;
            $_liveId = $_liveId ?? 'ddesc_1669911404412ae74cd5eef8f463495d6b';
            Runner::live_pace();
            Runner::live_existing($setup, self::LIVE_STRICT, "dynamic_descriptor",
                fn() => $client->DynamicDescriptor(null)->list(["account_id" => $setup["idmap"]["account01"] ?? null], null), "id", $_liveId);
        }

        // Bootstrap entity data from existing test data.
        $dynamic_descriptor_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.dynamic_descriptor")));
        $dynamic_descriptor_ref01_data = null;
        if (count($dynamic_descriptor_ref01_data_raw) > 0) {
            $dynamic_descriptor_ref01_data = Helpers::to_map($dynamic_descriptor_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $dynamic_descriptor_ref01_ent = $client->DynamicDescriptor(null);
        $dynamic_descriptor_ref01_match = [
            "account_id" => $setup["idmap"]["account01"],
        ];

        $dynamic_descriptor_ref01_list_result = $dynamic_descriptor_ref01_ent->list($dynamic_descriptor_ref01_match, null);
        $this->assertIsArray($dynamic_descriptor_ref01_list_result);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $dynamic_descriptor_ref01_match_dt0 = [
            "id" => $dynamic_descriptor_ref01_data["id"],
        ];
        $dynamic_descriptor_ref01_match_dt0["account_id"] = $setup["idmap"]["account_id"] ?? $setup["idmap"]["account01"] ?? null;
        $dynamic_descriptor_ref01_data_dt0_loaded = $dynamic_descriptor_ref01_ent->load($dynamic_descriptor_ref01_match_dt0, null);
        $dynamic_descriptor_ref01_data_dt0_load_result = Helpers::to_map(is_object($dynamic_descriptor_ref01_data_dt0_loaded) && method_exists($dynamic_descriptor_ref01_data_dt0_loaded, 'data_get') ? $dynamic_descriptor_ref01_data_dt0_loaded->data_get() : $dynamic_descriptor_ref01_data_dt0_loaded);
        $this->assertNotNull($dynamic_descriptor_ref01_data_dt0_load_result);
        $this->assertTrue(Runner::live_same_id($dynamic_descriptor_ref01_data_dt0_load_result["id"] ?? null, $dynamic_descriptor_ref01_data["id"]));

            return;
        }

        if (!empty($setup["live"])) {
            foreach (["account01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID");
                }
            }
        }
        $client = $setup["client"];

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // CREATE
        $dynamic_descriptor_ref01_ent = $client->DynamicDescriptor(null);
        $dynamic_descriptor_ref01_data = Helpers::to_map(Vs::getprop(
            Vs::getpath($setup["data"], "new.dynamic_descriptor"), "dynamic_descriptor_ref01"));
        $dynamic_descriptor_ref01_data["account_id"] = $setup["idmap"]["account01"];

        $dynamic_descriptor_ref01_data_result = $dynamic_descriptor_ref01_ent->create($dynamic_descriptor_ref01_data, null);
        $dynamic_descriptor_ref01_data = Helpers::to_map(is_object($dynamic_descriptor_ref01_data_result) && method_exists($dynamic_descriptor_ref01_data_result, 'data_get') ? $dynamic_descriptor_ref01_data_result->data_get() : $dynamic_descriptor_ref01_data_result);
        $this->assertNotNull($dynamic_descriptor_ref01_data);
        $this->assertNotNull($dynamic_descriptor_ref01_data["id"]);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $dynamic_descriptor_ref01_match = [
            "account_id" => $setup["idmap"]["account01"],
        ];

        $dynamic_descriptor_ref01_list_result = $dynamic_descriptor_ref01_ent->list($dynamic_descriptor_ref01_match, null);
        $this->assertIsArray($dynamic_descriptor_ref01_list_result);

        $found_item = sdk_select(
            Runner::entity_list_to_data($dynamic_descriptor_ref01_list_result),
            ["id" => $dynamic_descriptor_ref01_data["id"]]);
        $this->assertNotEmpty($found_item);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // UPDATE
        $dynamic_descriptor_ref01_data_up0_up = [
            "id" => $dynamic_descriptor_ref01_data["id"],
            "account_id" => $setup["idmap"]["account_id"],
        ];

        $dynamic_descriptor_ref01_markdef_up0_name = "city";
        $dynamic_descriptor_ref01_markdef_up0_value = "Mark01-dynamic_descriptor_ref01_" . $setup["now"];
        $dynamic_descriptor_ref01_data_up0_up[$dynamic_descriptor_ref01_markdef_up0_name] = $dynamic_descriptor_ref01_markdef_up0_value;

        $dynamic_descriptor_ref01_resdata_up0_result = $dynamic_descriptor_ref01_ent->update($dynamic_descriptor_ref01_data_up0_up, null);
        $dynamic_descriptor_ref01_resdata_up0 = Helpers::to_map(is_object($dynamic_descriptor_ref01_resdata_up0_result) && method_exists($dynamic_descriptor_ref01_resdata_up0_result, 'data_get') ? $dynamic_descriptor_ref01_resdata_up0_result->data_get() : $dynamic_descriptor_ref01_resdata_up0_result);
        $this->assertNotNull($dynamic_descriptor_ref01_resdata_up0);
        $this->assertTrue(Runner::live_same_id($dynamic_descriptor_ref01_resdata_up0["id"] ?? null, $dynamic_descriptor_ref01_data_up0_up["id"]));
        $this->assertEquals($dynamic_descriptor_ref01_resdata_up0[$dynamic_descriptor_ref01_markdef_up0_name], $dynamic_descriptor_ref01_markdef_up0_value);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $dynamic_descriptor_ref01_match_dt0 = [
            "id" => $dynamic_descriptor_ref01_data["id"],
        ];
        $dynamic_descriptor_ref01_match_dt0["account_id"] = $setup["idmap"]["account_id"] ?? $setup["idmap"]["account01"] ?? null;
        $dynamic_descriptor_ref01_data_dt0_loaded = $dynamic_descriptor_ref01_ent->load($dynamic_descriptor_ref01_match_dt0, null);
        $dynamic_descriptor_ref01_data_dt0_load_result = Helpers::to_map(is_object($dynamic_descriptor_ref01_data_dt0_loaded) && method_exists($dynamic_descriptor_ref01_data_dt0_loaded, 'data_get') ? $dynamic_descriptor_ref01_data_dt0_loaded->data_get() : $dynamic_descriptor_ref01_data_dt0_loaded);
        $this->assertNotNull($dynamic_descriptor_ref01_data_dt0_load_result);
        $this->assertTrue(Runner::live_same_id($dynamic_descriptor_ref01_data_dt0_load_result["id"] ?? null, $dynamic_descriptor_ref01_data["id"]));

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // REMOVE
        $dynamic_descriptor_ref01_match_rm0 = [
            "id" => $dynamic_descriptor_ref01_data["id"],
        ];
        $dynamic_descriptor_ref01_match_rm0["account_id"] = $setup["idmap"]["account_id"] ?? $setup["idmap"]["account01"] ?? null;
        $dynamic_descriptor_ref01_ent->remove($dynamic_descriptor_ref01_match_rm0, null);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $dynamic_descriptor_ref01_match_rt0 = [
            "account_id" => $setup["idmap"]["account01"],
        ];

        $dynamic_descriptor_ref01_list_rt0_result = $dynamic_descriptor_ref01_ent->list($dynamic_descriptor_ref01_match_rt0, null);
        $this->assertIsArray($dynamic_descriptor_ref01_list_rt0_result);

        $not_found_item = sdk_select(
            Runner::entity_list_to_data($dynamic_descriptor_ref01_list_rt0_result),
            ["id" => $dynamic_descriptor_ref01_data["id"]]);
        $this->assertEmpty($not_found_item);

    }
}

function dynamic_descriptor_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/dynamic_descriptor/DynamicDescriptorTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = BluefinPayconexSDK::test($options, $extra);

    // Generate idmap.
    $idmap = [];
    foreach (["dynamic_descriptor01", "dynamic_descriptor02", "dynamic_descriptor03", "account01", "account02", "account03"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID" => $idmap,
        "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
        "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY" => "",
        "BLUEFIN_PAYCONEX_SECRET" => "",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID"]);
    if ($idmap_resolved === null) {
        $idmap_resolved = Helpers::to_map($idmap);
    }
    if (!isset($idmap_resolved["account_id"])) {
        $idmap_resolved["account_id"] = $idmap_resolved["account01"];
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
