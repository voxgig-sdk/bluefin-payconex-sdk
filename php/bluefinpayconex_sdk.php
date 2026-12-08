<?php
declare(strict_types=1);

// BluefinPayconex SDK

require_once __DIR__ . '/utility/struct/Struct.php';
require_once __DIR__ . '/core/UtilityType.php';
require_once __DIR__ . '/core/Spec.php';
require_once __DIR__ . '/core/Helpers.php';

// Load utility registration
require_once __DIR__ . '/utility/Register.php';
require_once __DIR__ . '/utility/Binary.php';

// Load config and features
require_once __DIR__ . '/config.php';
require_once __DIR__ . '/feature/BaseFeature.php';
require_once __DIR__ . '/features.php';

use Voxgig\Struct\Struct;

// Features record diagnostic state on the client as dynamic properties
// (_retry, _cache, _metrics, ...); allow them explicitly (PHP 8.2+
// deprecates implicit dynamic properties).
#[\AllowDynamicProperties]
class BluefinPayconexSDK implements \JsonSerializable
{
    public string $mode;
    public array $features;
    public ?array $options;

    private $_utility;

    // The active binary feature, set by its init; null without it.
    public mixed $_binary = null;
    private ?BluefinPayconexBinaryMaker $_binaryMaker = null;
    private $_rootctx;

    public function __construct(array $options = [])
    {
        $this->mode = "live";
        $this->features = [];
        $this->options = null;

        $utility = new BluefinPayconexUtility();
        $this->_utility = $utility;

        $config = BluefinPayconexConfig::shared_config();

        $this->_rootctx = ($utility->make_context)([
            "client" => $this,
            "utility" => $utility,
            "config" => $config,
            "options" => $options ?? [],
            "shared" => [],
        ], null);

        $this->options = ($utility->make_options)($this->_rootctx);

        if (Struct::getpath($this->options, "feature.test.active") === true) {
            $this->mode = "test";
        }

        $this->_rootctx->options = $this->options;

        // Feature INSTANCES supplied at construction (the station adopt
        // path) are read from the RAW construction options - extend is
        // consumed exactly once, here; make_options strips it from the
        // processed map so options_map() stays clean data.
        $extend_val = is_array($options["extend"] ?? null) ? $options["extend"] : [];

        // Add features in the resolved order (make_options puts an explicit
        // list order first, else defaults to test-first). Ordering matters: the
        // `test` feature installs the base mock transport and the features
        // whose model declares `transport: 'wrap'` wrap whatever is
        // current, so `test` must be added before them to sit at the base.
        $feature_opts = BluefinPayconexHelpers::to_map(Struct::getprop($this->options, "feature"));
        $placed = [];
        if ($feature_opts) {
            $featureorder = Struct::getpath($this->options, "__derived__.featureorder");
            if (is_array($featureorder)) {
                foreach ($featureorder as $fname) {
                    $fopts = BluefinPayconexHelpers::to_map($feature_opts[$fname] ?? null);
                    if ($fopts && isset($fopts["active"]) && $fopts["active"] === true) {
                        // An active name with no generated feature class is
                        // legal when an extend-supplied instance carries that
                        // name (station's adopt path): the instance takes the
                        // slot the order gives its name.
                        if (!BluefinPayconexFeatures::has_feature($fname)) {
                            foreach ($extend_val as $ef) {
                                if (is_object($ef) && method_exists($ef, 'get_name')
                                    && $fname === $ef->get_name()) {
                                    $placed[] = $ef;
                                    ($utility->feature_add)($this->_rootctx, $ef);
                                    continue 2;
                                }
                            }
                        }
                        ($utility->feature_add)($this->_rootctx, BluefinPayconexFeatures::make_feature($fname));
                    }
                }
            }
        }

        // An extend feature is active by its option, else by its own flag.
        foreach ($extend_val as $f) {
            if (!is_object($f) || !method_exists($f, 'get_name') || in_array($f, $placed, true)) {
                continue;
            }
            $fopts = BluefinPayconexHelpers::to_map($feature_opts[$f->get_name()] ?? null);
            $fa = $fopts ? ($fopts["active"] ?? null) : null;
            $own = method_exists($f, 'get_active') ? $f->get_active() : ($f->active ?? null);
            if (true === $fa || (null === $fa && true === $own)) {
                ($utility->feature_add)($this->_rootctx, $f);
            }
        }

        // A signer wraps the base transport wherever it sits in the order: it
        // inits after the last base feature and before every wrapping one.
        $role = fn ($f) => method_exists($f, 'get_name')
            ? Struct::getpath($config, ['feature', $f->get_name(), 'transport']) : null;
        $signers = array_values(array_filter($this->features, fn ($f) => 'sign' === $role($f)));
        $rest = array_values(array_filter($this->features, fn ($f) => 'sign' !== $role($f)));
        $at = 0;
        foreach ($rest as $i => $f) {
            if ('base' === $role($f)) {
                $at = $i + 1;
            }
        }
        array_splice($rest, $at, 0, $signers);
        foreach ($rest as $f) {
            ($utility->feature_init)($this->_rootctx, $f);
        }

        ($utility->feature_hook)($this->_rootctx, "PostConstruct");
    }

    public function options_map(): array
    {
        $out = Struct::clone($this->options);
        return is_array($out) ? $out : [];
    }

    // The options hold the credential, so the default print and json form
    // name the client and nothing more; options_map() is the way to read
    // them back.
    public function jsonSerialize(): array
    {
        return ['name' => 'BluefinPayconex'];
    }

    public function __debugInfo(): array
    {
        return $this->jsonSerialize();
    }

    public function get_utility()
    {
        return BluefinPayconexUtility::copy($this->_utility);
    }

    public function get_root_ctx()
    {
        return $this->_rootctx;
    }

    // Builds the file sources a binary field or a raw body takes.
    public function binary(): BluefinPayconexBinaryMaker
    {
        return $this->_binaryMaker ??= new BluefinPayconexBinaryMaker($this);
    }

    public function prepare(array $fetchargs = []): mixed
    {
        $utility = $this->_utility;
        $fetchargs = $fetchargs ?? [];

        $ctrl = BluefinPayconexHelpers::to_map(Struct::getprop($fetchargs, "ctrl")) ?? [];

        $ctx = ($utility->make_context)([
            "opname" => "prepare",
            "ctrl" => $ctrl,
        ], $this->_rootctx);

        $opts = $this->options;
        $path = Struct::getprop($fetchargs, "path") ?? "";
        $path = is_string($path) ? $path : "";
        $method_val = Struct::getprop($fetchargs, "method") ?? "GET";
        $method_val = strtoupper(is_string($method_val) && '' !== $method_val ? $method_val : "GET");
        $allow_method = Struct::getpath($opts, "allow.method");
        if (!BluefinPayconexPrepareMethod::allowed($allow_method, $method_val)) {
            return ($utility->make_error)($ctx, $ctx->make_error("spec_method_allow",
                "Method \"" . $method_val . "\" not allowed by SDK option allow.method value: \"" .
                (is_string($allow_method) ? $allow_method : "") . "\""));
        }
        $params = BluefinPayconexParam::directParams($ctx, $path,
            BluefinPayconexHelpers::to_map(Struct::getprop($fetchargs, "params")));
        $query = BluefinPayconexHelpers::to_map(Struct::getprop($fetchargs, "query")) ?? [];
        $headers = ($utility->prepare_headers)($ctx);

        $base = Struct::getprop($opts, "base") ?? "";
        $base = is_string($base) ? $base : "";
        $prefix = Struct::getprop($opts, "prefix") ?? "";
        $prefix = is_string($prefix) ? $prefix : "";
        $suffix = Struct::getprop($opts, "suffix") ?? "";
        $suffix = is_string($suffix) ? $suffix : "";

        $ctx->spec = new BluefinPayconexSpec([
            "base" => $base, "prefix" => $prefix, "suffix" => $suffix,
            "path" => $path, "method" => $method_val,
            "params" => $params, "query" => $query, "headers" => $headers,
            "body" => Struct::getprop($fetchargs, "body"),
            "step" => "start",
        ]);

        // Merge user-provided headers.
        $uh = Struct::getprop($fetchargs, "headers");
        if (is_array($uh)) {
            foreach ($uh as $k => $v) {
                $ctx->spec->headers[$k] = $v;
            }
        }

        // A raw request has no point to declare its response type, so it asks
        // for the JSON it reads: an API that negotiates on Accept otherwise
        // answers in its own default format. A caller's own accept wins.
        $has_accept = false;
        foreach (array_keys($ctx->spec->headers) as $k) {
            if (strtolower((string)$k) === 'accept') {
                $has_accept = true;
                break;
            }
        }
        if (!$has_accept) {
            $ctx->spec->headers['accept'] = 'application/json';
        }

        [$_, $err] = ($utility->prepare_auth)($ctx);
        if ($err) {
            return ($utility->make_error)($ctx, $err);
        }

        [$fetchdef, $fd_err] = ($utility->make_fetch_def)($ctx);
        if ($fd_err) {
            return ($utility->make_error)($ctx, $fd_err);
        }
        return $fetchdef;
    }

    // Raw endpoint access is operator-controllable, like every entity op.
    // Blocking it means denying BOTH the 'direct' and 'graphql' tokens,
    // since either one reaches the same endpoint.
    public function direct(array $fetchargs = []): mixed
    {
        if (!$this->op_allowed("direct")) {
            return $this->op_denied("direct");
        }

        return $this->raw_request($fetchargs);
    }

    // Is this raw-access op permitted by the SDK's allow.op option?
    private function op_allowed(string $op): bool
    {
        return BluefinPayconexPrepareMethod::allowed(Struct::getpath($this->options, "allow.op"), $op);
    }

    private function op_denied(string $op): array
    {
        $allow_op = Struct::getpath($this->options, "allow.op");
        return [
            "ok" => false,
            "err" => new BluefinPayconexError($op . "_allow",
                "BluefinPayconexSDK: " . $op . ": operation not allowed by" .
                " SDK option allow.op value: \"" . (string)$allow_op . "\""),
        ];
    }

    // Ungated request path shared by direct and graphql, each of which
    // checks its own allow.op token first. Private, rather than a flag on
    // fetchargs: a caller-supplied marker would let anyone opt straight back
    // out of the gate by passing it.
    private function raw_request(array $fetchargs = []): mixed
    {
        $utility = $this->_utility;

        // direct() is the raw-HTTP escape hatch: it never throws, it returns
        // an {ok, err, ...} dict. prepare() now raises on error, so catch it
        // and surface the failure through the dict instead.
        try {
            $fetchdef = $this->prepare($fetchargs);
        } catch (\Throwable $err) {
            return ["ok" => false, "err" => $err];
        }

        $fetchargs = $fetchargs ?? [];
        $ctrl = BluefinPayconexHelpers::to_map(Struct::getprop($fetchargs, "ctrl")) ?? [];

        $ctx = ($utility->make_context)([
            "opname" => "direct",
            "ctrl" => $ctrl,
        ], $this->_rootctx);

        $url = $fetchdef["url"] ?? "";
        [$fetched, $fetch_err] = ($utility->fetcher)($ctx, $url, $fetchdef);

        if ($fetch_err) {
            return ["ok" => false, "err" => ($utility->clean)($ctx, $fetch_err)];
        }

        if ($fetched === null) {
            return [
                "ok" => false,
                "err" => $ctx->make_error("direct_no_response", "response: undefined"),
            ];
        }

        if (is_array($fetched)) {
            $status = BluefinPayconexHelpers::to_int(Struct::getprop($fetched, "status"));
            $headers = Struct::getprop($fetched, "headers") ?? [];

            // No-body responses (204, 304) and explicit zero content-length
            // must skip JSON parsing — calling json() on an empty body errors.
            $content_length = is_array($headers) ? ($headers["content-length"] ?? null) : null;
            $no_body = $status === 204 || $status === 304 || (string)$content_length === "0";

            $json_data = null;
            $body_err = null;
            if (!$no_body) {
                $jf = Struct::getprop($fetched, "json");
                if (is_callable($jf)) {
                    try {
                        $json_data = $jf();
                    } catch (\Throwable $e) {
                        // Non-JSON body — leave data null but keep status/ok.
                        $json_data = null;
                    }
                }
                if (true === Struct::getprop($fetched, "unreadable")) {
                    $failed = ($status >= 200 && $status < 300) ? null : $ctx->make_error(
                        "request_status",
                        "request: {$status}: " . (string)Struct::getprop($fetched, "statusText"));
                    $sent = $fetchdef["headers"] ?? [];
                    if (BluefinPayconexFetcher::usesDefault($ctx)) {
                        $sent = BluefinPayconexFetcher::sentHeaders($sent);
                    }
                    $body_err = BluefinPayconexResultBody::unreadable($ctx, $status, $headers,
                        Struct::getprop($fetched, "body"), $sent, $failed);
                }
            }

            $out = [
                "ok" => null === $body_err && $status >= 200 && $status < 300,
                "status" => $status,
                "headers" => Struct::getprop($fetched, "headers"),
                "data" => $json_data,
            ];
            // Bytes are not text: decoding them would invent characters.
            $text = $no_body ? "" : Struct::getprop($fetched, "body");
            if (is_string($text) && !BluefinPayconexMedia::isBinaryResponse(null,
                BluefinPayconexMedia::headerValue($headers, "content-type"))) {
                $out["text"] = $text;
            }
            if (null !== $body_err) {
                $out["err"] = ($utility->clean)($ctx, $body_err);
            }
            return $out;
        }

        return [
            "ok" => false,
            "err" => $ctx->make_error("direct_invalid", "invalid response type"),
        ];
    }

    // Raw GraphQL access: the pressure valve that makes the generated
    // surface's deliberate omissions (per-call selection sets, typed filter
    // builders, batching, subscriptions) livable — the whole schema stays
    // reachable.
    //
    // Thin wrapper over the same prepare/fetch path direct uses, with the
    // one thing raw direct cannot do for GraphQL: a GraphQL failure rides
    // HTTP 200 as a top-level `errors` array, so status alone would report
    // a failed query as ok.
    //
    // NOTE: like direct, this bypasses the feature pipeline: no feature
    // hook runs on this path.
    public function graphql(string $query, ?array $variables = null, ?array $ctrl = null): mixed
    {
        if (!$this->op_allowed("graphql")) {
            return $this->op_denied("graphql");
        }

        $res = $this->raw_request([
            "method" => "POST",
            "headers" => ["content-type" => "application/json"],
            "body" => ["query" => $query, "variables" => $variables ?? []],
            "ctrl" => $ctrl ?? [],
        ]);

        if (!is_array($res)) {
            return $res;
        }

        // Errors are read BEFORE any status check: a GraphQL parse or
        // validation failure comes back as HTTP 400 carrying the standard
        // { errors: [...] } body, and the raw path represents a non-2xx as
        // ok:false with no err — so returning early on status would discard
        // the server's own diagnostics, which are the only useful part of
        // that response.
        $errors = Struct::getpath($res, "data.errors");

        if (is_array($errors) && 0 < count($errors)) {
            $first = is_array($errors[0]) ? $errors[0] : [];
            $msg = $first["message"] ?? "";
            if (!is_string($msg) || "" === $msg) {
                $msg = "graphql error";
            }
            $res["ok"] = false;
            $res["err"] = new BluefinPayconexError("graphql_error",
                "BluefinPayconexSDK: graphql: " . $msg);
            $res["graphql"] = $errors;
        }

        return $res;
    }


    private $_account = null;

    // Canonical facade: $client->Account()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->account()
    // resolves here too.
    public function Account($data = null)
    {
        require_once __DIR__ . '/entity/account_entity.php';
        if ($data === null) {
            if ($this->_account === null) {
                $this->_account = new AccountEntity($this, null);
            }
            return $this->_account;
        }
        return new AccountEntity($this, $data);
    }


    private $_account_updater_schedule_with_result = null;

    // Canonical facade: $client->AccountUpdaterScheduleWithResult()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->account_updater_schedule_with_result()
    // resolves here too.
    public function AccountUpdaterScheduleWithResult($data = null)
    {
        require_once __DIR__ . '/entity/account_updater_schedule_with_result_entity.php';
        if ($data === null) {
            if ($this->_account_updater_schedule_with_result === null) {
                $this->_account_updater_schedule_with_result = new AccountUpdaterScheduleWithResultEntity($this, null);
            }
            return $this->_account_updater_schedule_with_result;
        }
        return new AccountUpdaterScheduleWithResultEntity($this, $data);
    }


    private $_account_updater_subscription_with_result = null;

    // Canonical facade: $client->AccountUpdaterSubscriptionWithResult()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->account_updater_subscription_with_result()
    // resolves here too.
    public function AccountUpdaterSubscriptionWithResult($data = null)
    {
        require_once __DIR__ . '/entity/account_updater_subscription_with_result_entity.php';
        if ($data === null) {
            if ($this->_account_updater_subscription_with_result === null) {
                $this->_account_updater_subscription_with_result = new AccountUpdaterSubscriptionWithResultEntity($this, null);
            }
            return $this->_account_updater_subscription_with_result;
        }
        return new AccountUpdaterSubscriptionWithResultEntity($this, $data);
    }


    private $_account_updater_update = null;

    // Canonical facade: $client->AccountUpdaterUpdate()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->account_updater_update()
    // resolves here too.
    public function AccountUpdaterUpdate($data = null)
    {
        require_once __DIR__ . '/entity/account_updater_update_entity.php';
        if ($data === null) {
            if ($this->_account_updater_update === null) {
                $this->_account_updater_update = new AccountUpdaterUpdateEntity($this, null);
            }
            return $this->_account_updater_update;
        }
        return new AccountUpdaterUpdateEntity($this, $data);
    }


    private $_api_key = null;

    // Canonical facade: $client->ApiKey()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->api_key()
    // resolves here too.
    public function ApiKey($data = null)
    {
        require_once __DIR__ . '/entity/api_key_entity.php';
        if ($data === null) {
            if ($this->_api_key === null) {
                $this->_api_key = new ApiKeyEntity($this, null);
            }
            return $this->_api_key;
        }
        return new ApiKeyEntity($this, $data);
    }


    private $_api_key_scope = null;

    // Canonical facade: $client->ApiKeyScope()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->api_key_scope()
    // resolves here too.
    public function ApiKeyScope($data = null)
    {
        require_once __DIR__ . '/entity/api_key_scope_entity.php';
        if ($data === null) {
            if ($this->_api_key_scope === null) {
                $this->_api_key_scope = new ApiKeyScopeEntity($this, null);
            }
            return $this->_api_key_scope;
        }
        return new ApiKeyScopeEntity($this, $data);
    }


    private $_apple_pay_merchant_detail = null;

    // Canonical facade: $client->ApplePayMerchantDetail()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->apple_pay_merchant_detail()
    // resolves here too.
    public function ApplePayMerchantDetail($data = null)
    {
        require_once __DIR__ . '/entity/apple_pay_merchant_detail_entity.php';
        if ($data === null) {
            if ($this->_apple_pay_merchant_detail === null) {
                $this->_apple_pay_merchant_detail = new ApplePayMerchantDetailEntity($this, null);
            }
            return $this->_apple_pay_merchant_detail;
        }
        return new ApplePayMerchantDetailEntity($this, $data);
    }


    private $_apple_pay_session = null;

    // Canonical facade: $client->ApplePaySession()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->apple_pay_session()
    // resolves here too.
    public function ApplePaySession($data = null)
    {
        require_once __DIR__ . '/entity/apple_pay_session_entity.php';
        if ($data === null) {
            if ($this->_apple_pay_session === null) {
                $this->_apple_pay_session = new ApplePaySessionEntity($this, null);
            }
            return $this->_apple_pay_session;
        }
        return new ApplePaySessionEntity($this, $data);
    }


    private $_dynamic_descriptor = null;

    // Canonical facade: $client->DynamicDescriptor()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->dynamic_descriptor()
    // resolves here too.
    public function DynamicDescriptor($data = null)
    {
        require_once __DIR__ . '/entity/dynamic_descriptor_entity.php';
        if ($data === null) {
            if ($this->_dynamic_descriptor === null) {
                $this->_dynamic_descriptor = new DynamicDescriptorEntity($this, null);
            }
            return $this->_dynamic_descriptor;
        }
        return new DynamicDescriptorEntity($this, $data);
    }


    private $_iframe = null;

    // Canonical facade: $client->Iframe()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->iframe()
    // resolves here too.
    public function Iframe($data = null)
    {
        require_once __DIR__ . '/entity/iframe_entity.php';
        if ($data === null) {
            if ($this->_iframe === null) {
                $this->_iframe = new IframeEntity($this, null);
            }
            return $this->_iframe;
        }
        return new IframeEntity($this, $data);
    }


    private $_iframe_instance = null;

    // Canonical facade: $client->IframeInstance()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->iframe_instance()
    // resolves here too.
    public function IframeInstance($data = null)
    {
        require_once __DIR__ . '/entity/iframe_instance_entity.php';
        if ($data === null) {
            if ($this->_iframe_instance === null) {
                $this->_iframe_instance = new IframeInstanceEntity($this, null);
            }
            return $this->_iframe_instance;
        }
        return new IframeInstanceEntity($this, $data);
    }


    private $_n3_d = null;

    // Canonical facade: $client->N3D()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->n3_d()
    // resolves here too.
    public function N3D($data = null)
    {
        require_once __DIR__ . '/entity/n3_d_entity.php';
        if ($data === null) {
            if ($this->_n3_d === null) {
                $this->_n3_d = new N3DEntity($this, null);
            }
            return $this->_n3_d;
        }
        return new N3DEntity($this, $data);
    }


    private $_record = null;

    // Canonical facade: $client->Record()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->record()
    // resolves here too.
    public function Record($data = null)
    {
        require_once __DIR__ . '/entity/record_entity.php';
        if ($data === null) {
            if ($this->_record === null) {
                $this->_record = new RecordEntity($this, null);
            }
            return $this->_record;
        }
        return new RecordEntity($this, $data);
    }


    private $_subscription = null;

    // Canonical facade: $client->Subscription()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->subscription()
    // resolves here too.
    public function Subscription($data = null)
    {
        require_once __DIR__ . '/entity/subscription_entity.php';
        if ($data === null) {
            if ($this->_subscription === null) {
                $this->_subscription = new SubscriptionEntity($this, null);
            }
            return $this->_subscription;
        }
        return new SubscriptionEntity($this, $data);
    }


    private $_three_d_secure_browser_authenticate = null;

    // Canonical facade: $client->ThreeDSecureBrowserAuthenticate()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->three_d_secure_browser_authenticate()
    // resolves here too.
    public function ThreeDSecureBrowserAuthenticate($data = null)
    {
        require_once __DIR__ . '/entity/three_d_secure_browser_authenticate_entity.php';
        if ($data === null) {
            if ($this->_three_d_secure_browser_authenticate === null) {
                $this->_three_d_secure_browser_authenticate = new ThreeDSecureBrowserAuthenticateEntity($this, null);
            }
            return $this->_three_d_secure_browser_authenticate;
        }
        return new ThreeDSecureBrowserAuthenticateEntity($this, $data);
    }


    private $_three_d_secure_browser_init = null;

    // Canonical facade: $client->ThreeDSecureBrowserInit()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->three_d_secure_browser_init()
    // resolves here too.
    public function ThreeDSecureBrowserInit($data = null)
    {
        require_once __DIR__ . '/entity/three_d_secure_browser_init_entity.php';
        if ($data === null) {
            if ($this->_three_d_secure_browser_init === null) {
                $this->_three_d_secure_browser_init = new ThreeDSecureBrowserInitEntity($this, null);
            }
            return $this->_three_d_secure_browser_init;
        }
        return new ThreeDSecureBrowserInitEntity($this, $data);
    }


    private $_transaction_detail = null;

    // Canonical facade: $client->TransactionDetail()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->transaction_detail()
    // resolves here too.
    public function TransactionDetail($data = null)
    {
        require_once __DIR__ . '/entity/transaction_detail_entity.php';
        if ($data === null) {
            if ($this->_transaction_detail === null) {
                $this->_transaction_detail = new TransactionDetailEntity($this, null);
            }
            return $this->_transaction_detail;
        }
        return new TransactionDetailEntity($this, $data);
    }


    private $_transaction_meta = null;

    // Canonical facade: $client->TransactionMeta()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->transaction_meta()
    // resolves here too.
    public function TransactionMeta($data = null)
    {
        require_once __DIR__ . '/entity/transaction_meta_entity.php';
        if ($data === null) {
            if ($this->_transaction_meta === null) {
                $this->_transaction_meta = new TransactionMetaEntity($this, null);
            }
            return $this->_transaction_meta;
        }
        return new TransactionMetaEntity($this, $data);
    }


    private $_webhook = null;

    // Canonical facade: $client->Webhook()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->webhook()
    // resolves here too.
    public function Webhook($data = null)
    {
        require_once __DIR__ . '/entity/webhook_entity.php';
        if ($data === null) {
            if ($this->_webhook === null) {
                $this->_webhook = new WebhookEntity($this, null);
            }
            return $this->_webhook;
        }
        return new WebhookEntity($this, $data);
    }



    public static function test(?array $testopts = null, ?array $sdkopts = null): self
    {
        $sdkopts = $sdkopts ?? [];
        $sdkopts = Struct::clone($sdkopts);
        $sdkopts = is_array($sdkopts) ? $sdkopts : [];

        $testopts = $testopts ?? [];
        $testopts = Struct::clone($testopts);
        $testopts = is_array($testopts) ? $testopts : [];
        $testopts["active"] = true;

        if (!isset($sdkopts["feature"])) {
            $sdkopts["feature"] = [];
        }
        $sdkopts["feature"]["test"] = $testopts;

        $sdk = new BluefinPayconexSDK($sdkopts);
        $sdk->mode = "test";
        return $sdk;
    }
}
