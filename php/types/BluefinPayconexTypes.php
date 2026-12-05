<?php
declare(strict_types=1);

// Typed models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
// @voxgig/apidef VALID_CANON). Do not edit by hand.
//
// These are documentation-grade value objects (PHP 8 typed properties),
// registered on the composer classmap autoload. The SDK boundary exchanges
// assoc-arrays; these classes name the shapes for tooling and typed callers.

/** Account entity data model. */
class Account
{
    public ?string $id = null;
}

/** Request payload for Account#create. */
class AccountCreateData
{
    public string $id;
    public mixed $cards = null;
    public mixed $enabled = null;
    public mixed $periodDate = null;
    public mixed $periodId = null;
    public mixed $responseFormat = null;
    public mixed $tokens = null;
}

/** AccountUpdaterScheduleWithResult entity data model. */
class AccountUpdaterScheduleWithResult
{
    public string $createdAt;
    public bool $enabled;
    public ?string $expiry = null;
    public string $id;
    public ?array $mostRecentUpdate = null;
    public string $token;
    public string $type;
    public string $updatedAt;
}

/** Request payload for AccountUpdaterScheduleWithResult#list. */
class AccountUpdaterScheduleWithResultListMatch
{
    public string $account_id;
    public string $schedule_id;
}

/** AccountUpdaterSubscriptionWithResult entity data model. */
class AccountUpdaterSubscriptionWithResult
{
    public ?array $account_updater_pan_updates = null;
    public ?string $createdAt = null;
    public ?bool $enabled = null;
    public ?string $id = null;
    public ?string $periodDate = null;
    public ?string $periodId = null;
    public ?array $records = null;
    public ?string $responseFormat = null;
    public ?string $templateRef = null;
    public ?string $updatedAt = null;
}

/** Request payload for AccountUpdaterSubscriptionWithResult#create. */
class AccountUpdaterSubscriptionWithResultCreateData
{
    public string $account_id;
    public string $subscription_id;
    public ?array $account_updater_pan_updates = null;
}

/** AccountUpdaterUpdate entity data model. */
class AccountUpdaterUpdate
{
    public ?string $accountUpdaterScheduleRecordId = null;
    public ?string $format = null;
    public ?string $id = null;
    public ?string $newExpiry = null;
    public ?string $newToken = null;
    public ?string $oldExpiry = null;
    public ?string $oldToken = null;
    public ?array $recurringSchedules = null;
    public ?string $status = null;
    public ?string $updateId = null;
    public ?string $updatedAt = null;
}

/** Request payload for AccountUpdaterUpdate#list. */
class AccountUpdaterUpdateListMatch
{
    public string $account_id;
    public string $update_id;
}

/** ApiKey entity data model. */
class ApiKey
{
    public ?array $accounts = null;
    public ?bool $enabled = null;
    public ?string $expiresAt = null;
    public ?string $expiresIn = null;
    public ?string $id = null;
    public ?string $label = null;
    public ?array $methods = null;
    public ?array $scopes = null;
    public ?string $secret = null;
}

/** Request payload for ApiKey#load. */
class ApiKeyLoadMatch
{
    public string $account_id;
    public string $id;
}

/** Request payload for ApiKey#list. */
class ApiKeyListMatch
{
    public string $account_id;
    public ?int $limit = null;
    public ?int $page = null;
    public ?string $query = null;
}

/** Request payload for ApiKey#create. */
class ApiKeyCreateData
{
    public string $account_id;
    public ?array $accounts = null;
    public ?bool $enabled = null;
    public ?string $expiresAt = null;
    public ?string $expiresIn = null;
    public string $label;
    public ?array $methods = null;
    public array $scopes;
}

/** Request payload for ApiKey#update. */
class ApiKeyUpdateData
{
    public string $account_id;
    public string $id;
    public ?array $accounts = null;
    public ?bool $enabled = null;
    public ?string $expiresAt = null;
    public ?string $expiresIn = null;
    public ?string $label = null;
    public ?array $methods = null;
    public ?array $scopes = null;
}

/** Request payload for ApiKey#remove. */
class ApiKeyRemoveMatch
{
    public string $account_id;
    public string $id;
}

/** ApiKeyScope entity data model. */
class ApiKeyScope
{
    public ?string $category = null;
    public ?string $description = null;
    public ?bool $enabled = null;
    public ?int $level = null;
    public ?string $scope = null;
}

/** Request payload for ApiKeyScope#list. */
class ApiKeyScopeListMatch
{
    public ?string $category = null;
    public ?string $description = null;
    public ?bool $enabled = null;
    public ?int $level = null;
    public ?string $scope = null;
}

/** ApplePayMerchantDetail entity data model. */
class ApplePayMerchantDetail
{
    public array $domains;
    public string $merchantUrl;
    public ?string $partnerMerchantName = null;
    public string $payconexAccountId;
}

/** Request payload for ApplePayMerchantDetail#load. */
class ApplePayMerchantDetailLoadMatch
{
    public int $account_id;
}

/** Request payload for ApplePayMerchantDetail#create. */
class ApplePayMerchantDetailCreateData
{
    public int $account_id;
    public array $domains;
    public ?string $merchantUrl = null;
}

/** ApplePaySession entity data model. */
class ApplePaySession
{
    public ?string $displayName = null;
    public ?string $display_name = null;
    public ?string $domainName = null;
    public ?int $epochTimestamp = null;
    public ?int $expiresAt = null;
    public ?string $merchantIdentifier = null;
    public ?string $merchantSessionIdentifier = null;
    public ?int $nonce = null;
    public ?string $operationalAnalyticsIdentifier = null;
    public string $referrer;
    public ?int $retries = null;
    public ?string $signature = null;
}

/** Request payload for ApplePaySession#create. */
class ApplePaySessionCreateData
{
    public int $account_id;
    public ?string $display_name = null;
    public string $referrer;
}

/** DynamicDescriptor entity data model. */
class DynamicDescriptor
{
    public ?string $city = null;
    public ?string $descriptor = null;
    public ?string $id = null;
    public ?string $name = null;
    public ?string $state = null;
}

/** Request payload for DynamicDescriptor#load. */
class DynamicDescriptorLoadMatch
{
    public string $account_id;
    public string $id;
}

/** Request payload for DynamicDescriptor#list. */
class DynamicDescriptorListMatch
{
    public string $account_id;
    public ?int $limit = null;
    public ?int $page = null;
    public ?string $query = null;
}

/** Request payload for DynamicDescriptor#create. */
class DynamicDescriptorCreateData
{
    public string $account_id;
    public string $city;
    public string $descriptor;
    public string $name;
    public string $state;
}

/** Request payload for DynamicDescriptor#update. */
class DynamicDescriptorUpdateData
{
    public string $account_id;
    public string $id;
    public ?string $city = null;
    public ?string $descriptor = null;
    public ?string $name = null;
    public ?string $state = null;
}

/** Request payload for DynamicDescriptor#remove. */
class DynamicDescriptorRemoveMatch
{
    public string $account_id;
    public string $id;
}

/** Iframe entity data model. */
class Iframe
{
    public ?array $achSettings = null;
    public array $allowedParentDomains;
    public array $allowedPaymentMethods;
    public ?array $cardSettings = null;
    public ?array $clickToPaySettings = null;
    public ?string $currency = null;
    public ?string $id = null;
    public string $label;
    public ?string $language = null;
    public ?float $timeout = null;
}

/** Request payload for Iframe#load. */
class IframeLoadMatch
{
    public string $account_id;
    public string $iframe_id;
}

/** Request payload for Iframe#list. */
class IframeListMatch
{
    public string $account_id;
}

/** Request payload for Iframe#create. */
class IframeCreateData
{
    public string $account_id;
    public ?array $achSettings = null;
    public array $allowedParentDomains;
    public array $allowedPaymentMethods;
    public ?array $cardSettings = null;
    public ?array $clickToPaySettings = null;
    public ?string $currency = null;
    public string $label;
    public ?string $language = null;
    public ?float $timeout = null;
}

/** Request payload for Iframe#update. */
class IframeUpdateData
{
    public string $account_id;
    public string $iframe_id;
    public ?array $achSettings = null;
    public ?array $allowedParentDomains = null;
    public ?array $allowedPaymentMethods = null;
    public ?array $cardSettings = null;
    public ?array $clickToPaySettings = null;
    public ?string $currency = null;
    public ?string $label = null;
    public ?string $language = null;
    public ?float $timeout = null;
}

/** Request payload for Iframe#remove. */
class IframeRemoveMatch
{
    public string $account_id;
    public string $iframe_id;
}

/** IframeInstance entity data model. */
class IframeInstance
{
    public ?string $amount = null;
    public ?string $currency = null;
    public ?array $customer = null;
    public ?string $id = null;
    public ?bool $initializeTransaction = null;
    public string $label;
    public ?string $language = null;
    public ?string $reference = null;
    public ?float $timeout = null;
    public ?array $tokens = null;
}

/** Request payload for IframeInstance#load. */
class IframeInstanceLoadMatch
{
    public string $account_id;
    public string $id;
    public string $payment_iframe_id;
}

/** Request payload for IframeInstance#create. */
class IframeInstanceCreateData
{
    public string $account_id;
    public string $payment_iframe_id;
    public ?string $amount = null;
    public ?string $currency = null;
    public ?array $customer = null;
    public ?bool $initializeTransaction = null;
    public string $label;
    public ?string $language = null;
    public ?string $reference = null;
    public ?float $timeout = null;
    public ?array $tokens = null;
}

/** N3D entity data model. */
class N3D
{
}

/** Request payload for N3D#load. */
class N3DLoadMatch
{
    public string $account_id;
    public string $resource_id;
}

/** Record entity data model. */
class Record
{
    public ?string $id = null;
}

/** Request payload for Record#remove. */
class RecordRemoveMatch
{
    public string $account_id;
    public string $id;
    public string $subscription_id;
}

/** Subscription entity data model. */
class Subscription
{
    public ?string $createdAt = null;
    public ?bool $enabled = null;
    public ?string $id = null;
    public ?string $periodDate = null;
    public ?string $periodId = null;
    public ?array $records = null;
    public ?string $responseFormat = null;
    public ?string $templateRef = null;
    public ?string $updatedAt = null;
}

/** Request payload for Subscription#load. */
class SubscriptionLoadMatch
{
    public string $account_id;
    public string $id;
}

/** Request payload for Subscription#update. */
class SubscriptionUpdateData
{
    public string $account_id;
    public string $id;
    public ?bool $enabled = null;
    public ?string $periodDate = null;
    public ?string $periodId = null;
    public ?string $responseFormat = null;
}

/** Request payload for Subscription#remove. */
class SubscriptionRemoveMatch
{
    public string $account_id;
    public string $id;
}

/** ThreeDSecureBrowserAuthenticate entity data model. */
class ThreeDSecureBrowserAuthenticate
{
    public ?array $browser = null;
    public ?array $card = null;
    public ?array $challenge = null;
    public mixed $customer = null;
    public ?array $purchase = null;
    public ?string $serverTransactionID = null;
    public ?array $shipping = null;
    public ?string $status = null;
    public ?string $threeDSecureChallengeIndicator = null;
    public ?string $threeDSecureId = null;
    public ?array $trace = null;
}

/** Request payload for ThreeDSecureBrowserAuthenticate#create. */
class ThreeDSecureBrowserAuthenticateCreateData
{
    public string $account_id;
    public string $resource_id;
    public ?array $browser = null;
    public ?array $card = null;
    public mixed $customer = null;
    public ?array $purchase = null;
    public ?array $shipping = null;
    public ?string $threeDSecureChallengeIndicator = null;
    public ?array $trace = null;
}

/** ThreeDSecureBrowserInit entity data model. */
class ThreeDSecureBrowserInit
{
    public mixed $acsResultUrl = null;
    public mixed $acsUrl = null;
    public ?string $cvv = null;
    public string $expiry;
    public string $pan;
    public ?string $paymentDetailsReference = null;
    public ?string $serverTransactionID = null;
    public ?string $status = null;
    public ?string $threeDSecureData = null;
    public ?string $threeDSecureId = null;
}

/** Request payload for ThreeDSecureBrowserInit#create. */
class ThreeDSecureBrowserInitCreateData
{
    public string $account_id;
    public ?string $cvv = null;
    public string $expiry;
    public string $pan;
}

/** TransactionDetail entity data model. */
class TransactionDetail
{
    public ?array $amounts = null;
    public ?array $auth = null;
    public ?array $card = null;
    public ?array $customer = null;
    public ?string $description = null;
    public ?string $id = null;
    public ?array $items = null;
    public ?array $level2 = null;
    public ?array $level3 = null;
    public ?array $overrides = null;
    public ?array $shippingAddress = null;
    public string $status;
    public ?string $timestamp = null;
    public ?array $trace = null;
}

/** Request payload for TransactionDetail#load. */
class TransactionDetailLoadMatch
{
    public string $account_id;
    public string $transaction_id;
}

/** Request payload for TransactionDetail#update. */
class TransactionDetailUpdateData
{
    public string $account_id;
    public string $transaction_id;
    public ?array $customer = null;
    public ?string $description = null;
    public ?array $items = null;
    public ?array $level3 = null;
    public ?array $overrides = null;
    public ?array $shippingAddress = null;
}

/** TransactionMeta entity data model. */
class TransactionMeta
{
    public ?array $customer = null;
    public ?string $description = null;
    public ?array $items = null;
    public ?array $level2 = null;
    public ?array $level3 = null;
    public ?array $shippingAddress = null;
    public ?array $trace = null;
}

/** Request payload for TransactionMeta#create. */
class TransactionMetaCreateData
{
    public string $account_id;
    public ?array $customer = null;
    public ?string $description = null;
    public ?array $items = null;
    public ?array $level2 = null;
    public ?array $level3 = null;
    public ?array $shippingAddress = null;
    public ?array $trace = null;
}

/** Webhook entity data model. */
class Webhook
{
    public string $event;
    public ?string $id = null;
    public string $url;
}

/** Request payload for Webhook#load. */
class WebhookLoadMatch
{
    public string $account_id;
    public string $id;
}

/** Request payload for Webhook#list. */
class WebhookListMatch
{
    public string $account_id;
}

/** Request payload for Webhook#create. */
class WebhookCreateData
{
    public string $account_id;
    public string $event;
    public string $url;
}

/** Request payload for Webhook#update. */
class WebhookUpdateData
{
    public string $account_id;
    public string $id;
    public ?string $event = null;
    public ?string $url = null;
}

/** Request payload for Webhook#remove. */
class WebhookRemoveMatch
{
    public string $account_id;
    public string $id;
}

