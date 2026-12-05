<?php
declare(strict_types=1);

// ApplePayMerchantDetail entity test

require_once __DIR__ . '/../bluefinpayconex_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class ApplePayMerchantDetailEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = BluefinPayconexSDK::test(null, null);
        $ent = $testsdk->ApplePayMerchantDetail(null);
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
            $client->ApplePayMerchantDetail(null)->load(["account_id" => 'x'], null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertSame('validate_failed', $err->sdk_code ?? null);
    }

    public function test_create_route(): void
    {
        $client = BluefinPayconexSDK::test(null, null);
        $dflt = BluefinPayconexSDK::test(null, ["params" => ["account_id" => 101]]);
        foreach ([[$client->ApplePayMerchantDetail(["account_id" => 101]), []], [$client->ApplePayMerchantDetail(null), ["account_id" => 101]],
            [$dflt->ApplePayMerchantDetail(null), []]] as [$ent, $data]) {
            $this->assertSame($ent, $ent->create($data, null));
        }
    }

    public function test_direct_route(): void
    {
        $given = ["account_id" => 101];
        $fetchdef = BluefinPayconexSDK::test(null, ["params" => $given])
            ->prepare(["path" => '/api/v4/accounts/{accountId}/applePay/enrollment', "method" => "GET"]);
        foreach ($given as $val) {
            $this->assertStringContainsString((string) $val, $fetchdef["url"]);
        }
    }

    public function test_basic_flow(): void
    {
        $setup = apple_pay_merchant_detail_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["create", "load"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "apple_pay_merchant_detail." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"apple_pay_merchant_detail.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /api/v4/accounts/{accountId}/applePay/enrollment"}' . "\n");
        $client = $setup["client"];

        // Bootstrap entity data from existing test data.
        $apple_pay_merchant_detail_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.apple_pay_merchant_detail")));
        $apple_pay_merchant_detail_ref01_data = null;
        if (count($apple_pay_merchant_detail_ref01_data_raw) > 0) {
            $apple_pay_merchant_detail_ref01_data = Helpers::to_map($apple_pay_merchant_detail_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $apple_pay_merchant_detail_ref01_ent = $client->ApplePayMerchantDetail(null);
        $apple_pay_merchant_detail_ref01_match_dt0 = [];
        $apple_pay_merchant_detail_ref01_data_dt0_loaded = $apple_pay_merchant_detail_ref01_ent->load($apple_pay_merchant_detail_ref01_match_dt0, null);
        $this->assertNotNull($apple_pay_merchant_detail_ref01_data_dt0_loaded);

            return;
        }

        if (!empty($setup["live"])) {
            foreach (["account01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID");
                }
            }
        }
        $client = $setup["client"];

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // CREATE
        $apple_pay_merchant_detail_ref01_ent = $client->ApplePayMerchantDetail(null);
        $apple_pay_merchant_detail_ref01_data = Helpers::to_map(Vs::getprop(
            Vs::getpath($setup["data"], "new.apple_pay_merchant_detail"), "apple_pay_merchant_detail_ref01"));
        $apple_pay_merchant_detail_ref01_data["account_id"] = $setup["idmap"]["account01"];

        $apple_pay_merchant_detail_ref01_data_result = $apple_pay_merchant_detail_ref01_ent->create($apple_pay_merchant_detail_ref01_data, null);
        $apple_pay_merchant_detail_ref01_data = Helpers::to_map(is_object($apple_pay_merchant_detail_ref01_data_result) && method_exists($apple_pay_merchant_detail_ref01_data_result, 'data_get') ? $apple_pay_merchant_detail_ref01_data_result->data_get() : $apple_pay_merchant_detail_ref01_data_result);
        $this->assertNotNull($apple_pay_merchant_detail_ref01_data);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $apple_pay_merchant_detail_ref01_match_dt0 = [];
        $apple_pay_merchant_detail_ref01_data_dt0_loaded = $apple_pay_merchant_detail_ref01_ent->load($apple_pay_merchant_detail_ref01_match_dt0, null);
        $this->assertNotNull($apple_pay_merchant_detail_ref01_data_dt0_loaded);

    }
}

function apple_pay_merchant_detail_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/apple_pay_merchant_detail/ApplePayMerchantDetailTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = BluefinPayconexSDK::test($options, $extra);

    // Generate idmap.
    $idmap = [];
    foreach (["apple_pay_merchant_detail01", "apple_pay_merchant_detail02", "apple_pay_merchant_detail03", "account01", "account02", "account03"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID" => $idmap,
        "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
        "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY" => "",
        "BLUEFIN_PAYCONEX_SECRET" => "",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID"]);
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
