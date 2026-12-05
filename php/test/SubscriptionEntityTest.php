<?php
declare(strict_types=1);

// Subscription entity test

require_once __DIR__ . '/../bluefinpayconex_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class SubscriptionEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = BluefinPayconexSDK::test(null, null);
        $ent = $testsdk->Subscription(null);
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
            $client->Subscription(null)->load(["account_id" => 1, "id" => 'x'], null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertSame('validate_failed', $err->sdk_code ?? null);
    }

    public function test_basic_flow(): void
    {
        $setup = subscription_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["update", "load"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "subscription." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"subscription.update.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}"}' . "\n");
        if (!empty($setup["live"])) {
            foreach (["account01" => 120615523104, "subscription01" => 'css_42ffe2fd59e74d719970f1c966430323'] as $_liveKey => $_liveEx) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    $setup["idmap"][$_liveKey] = $_liveEx;
                }
            }
        }
        $client = $setup["client"];
        if (!empty($setup["live"])) {
            Runner::live_existing($setup, self::LIVE_STRICT, "subscription",
                fn() => [["id" => $setup["idmap"]["subscription01"] ?? null]], "id", $setup["idmap"]["subscription01"] ?? null);
        }

        // Bootstrap entity data from existing test data.
        $subscription_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.subscription")));
        $subscription_ref01_data = null;
        if (count($subscription_ref01_data_raw) > 0) {
            $subscription_ref01_data = Helpers::to_map($subscription_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $subscription_ref01_ent = $client->Subscription(null);
        $subscription_ref01_match_dt0 = [
            "id" => $subscription_ref01_data["id"],
        ];
        $subscription_ref01_match_dt0["account_id"] = $setup["idmap"]["account_id"] ?? $setup["idmap"]["account01"] ?? null;
        $subscription_ref01_data_dt0_loaded = $subscription_ref01_ent->load($subscription_ref01_match_dt0, null);
        $subscription_ref01_data_dt0_load_result = Helpers::to_map(is_object($subscription_ref01_data_dt0_loaded) && method_exists($subscription_ref01_data_dt0_loaded, 'data_get') ? $subscription_ref01_data_dt0_loaded->data_get() : $subscription_ref01_data_dt0_loaded);
        $this->assertNotNull($subscription_ref01_data_dt0_load_result);
        $this->assertTrue(Runner::live_same_id($subscription_ref01_data_dt0_load_result["id"] ?? null, $subscription_ref01_data["id"]));

            return;
        }

        if (!empty($setup["live"])) {
            foreach (["account01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID");
                }
            }
        }
        if (!empty($setup["live"])) {
            Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: " . "the flow updates a subscription record it did not create");
        }
        $client = $setup["client"];

        // Bootstrap entity data from existing test data.
        $subscription_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.subscription")));
        $subscription_ref01_data = null;
        if (count($subscription_ref01_data_raw) > 0) {
            $subscription_ref01_data = Helpers::to_map($subscription_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // UPDATE
        $subscription_ref01_ent = $client->Subscription(null);
        $subscription_ref01_data_up0_up = [
            "id" => $subscription_ref01_data["id"],
            "account_id" => $setup["idmap"]["account_id"],
        ];

        $subscription_ref01_markdef_up0_name = "createdAt";
        $subscription_ref01_markdef_up0_value = "Mark01-subscription_ref01_" . $setup["now"];
        $subscription_ref01_data_up0_up[$subscription_ref01_markdef_up0_name] = $subscription_ref01_markdef_up0_value;

        $subscription_ref01_resdata_up0_result = $subscription_ref01_ent->update($subscription_ref01_data_up0_up, null);
        $subscription_ref01_resdata_up0 = Helpers::to_map(is_object($subscription_ref01_resdata_up0_result) && method_exists($subscription_ref01_resdata_up0_result, 'data_get') ? $subscription_ref01_resdata_up0_result->data_get() : $subscription_ref01_resdata_up0_result);
        $this->assertNotNull($subscription_ref01_resdata_up0);
        $this->assertTrue(Runner::live_same_id($subscription_ref01_resdata_up0["id"] ?? null, $subscription_ref01_data_up0_up["id"]));
        $this->assertEquals($subscription_ref01_resdata_up0[$subscription_ref01_markdef_up0_name], $subscription_ref01_markdef_up0_value);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $subscription_ref01_match_dt0 = [
            "id" => $subscription_ref01_data["id"],
        ];
        $subscription_ref01_match_dt0["account_id"] = $setup["idmap"]["account_id"] ?? $setup["idmap"]["account01"] ?? null;
        $subscription_ref01_data_dt0_loaded = $subscription_ref01_ent->load($subscription_ref01_match_dt0, null);
        $subscription_ref01_data_dt0_load_result = Helpers::to_map(is_object($subscription_ref01_data_dt0_loaded) && method_exists($subscription_ref01_data_dt0_loaded, 'data_get') ? $subscription_ref01_data_dt0_loaded->data_get() : $subscription_ref01_data_dt0_loaded);
        $this->assertNotNull($subscription_ref01_data_dt0_load_result);
        $this->assertTrue(Runner::live_same_id($subscription_ref01_data_dt0_load_result["id"] ?? null, $subscription_ref01_data["id"]));

    }
}

function subscription_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/subscription/SubscriptionTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = BluefinPayconexSDK::test($options, $extra);

    // Generate idmap.
    $idmap = [];
    foreach (["subscription01", "subscription02", "subscription03", "account01", "account02", "account03"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID" => $idmap,
        "BLUEFIN_PAYCONEX_TEST_LIVE" => "FALSE",
        "BLUEFIN_PAYCONEX_TEST_EXPLAIN" => "FALSE",
        "BLUEFIN_PAYCONEX_APIKEY" => "",
        "BLUEFIN_PAYCONEX_SECRET" => "",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID"]);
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
