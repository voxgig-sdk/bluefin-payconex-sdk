// Typed reference models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels (source of truth: @voxgig/apidef VALID_CANON). Do
// not edit by hand.
//
// These records are documentation/DX reference shapes ONLY. The SDK ops take
// and return the loose object model (Dictionary<string, object?> / object?) at
// runtime, so these types are not wired into the op signatures — use them to
// describe a payload before converting it to a dictionary. Optional (req:false)
// keys are modelled as nullable properties.

namespace BluefinPayconexSdk.Types;

public record AccountUpdater();

public record AccountUpdaterRemoveMatch
{
    public string account_id { get; init; }
    public string? record_id { get; init; }
    public string subscription_id { get; init; }
}

public record AccountUpdaterSchedule
{
    public bool? enabled { get; init; }
    public string? periodDate { get; init; }
    public string periodId { get; init; }
    public string? responseFormat { get; init; }
    public List<object?> tokens { get; init; }
}

public record AccountUpdaterScheduleCreateData
{
    public string account_id { get; init; }
    public bool? enabled { get; init; }
    public string? periodDate { get; init; }
    public string periodId { get; init; }
    public string? responseFormat { get; init; }
    public List<object?> tokens { get; init; }
}

public record AccountUpdaterScheduleWithResult
{
    public List<object?> cards { get; init; }
    public string createdAt { get; init; }
    public bool? enabled { get; init; }
    public string? expiry { get; init; }
    public string id { get; init; }
    public Dictionary<string, object?>? mostRecentUpdate { get; init; }
    public string? periodDate { get; init; }
    public string periodId { get; init; }
    public string? responseFormat { get; init; }
    public string token { get; init; }
    public List<object?> tokens { get; init; }
    public string type { get; init; }
    public string updatedAt { get; init; }
}

public record AccountUpdaterScheduleWithResultListMatch
{
    public string account_id { get; init; }
    public string schedule_id { get; init; }
}

public record AccountUpdaterScheduleWithResultCreateData
{
    public string account_id { get; init; }
    public List<object?> cards { get; init; }
    public string createdAt { get; init; }
    public bool? enabled { get; init; }
    public string? expiry { get; init; }
    public string id { get; init; }
    public Dictionary<string, object?>? mostRecentUpdate { get; init; }
    public string? periodDate { get; init; }
    public string periodId { get; init; }
    public string? responseFormat { get; init; }
    public string token { get; init; }
    public List<object?> tokens { get; init; }
    public string type { get; init; }
    public string updatedAt { get; init; }
}

public record AccountUpdaterSubscriptionWithResult
{
    public List<object?>? account_updater_pan_updates { get; init; }
    public List<object?>? account_updater_shieldconex_updates { get; init; }
    public List<object?>? account_updater_token_updates { get; init; }
    public string? createdAt { get; init; }
    public bool? enabled { get; init; }
    public string? id { get; init; }
    public string? periodDate { get; init; }
    public string? periodId { get; init; }
    public List<object?>? records { get; init; }
    public string? responseFormat { get; init; }
    public string? templateRef { get; init; }
    public string? updatedAt { get; init; }
}

public record AccountUpdaterSubscriptionWithResultLoadMatch
{
    public string account_id { get; init; }
    public string subscription_id { get; init; }
}

public record AccountUpdaterSubscriptionWithResultCreateData
{
    public string account_id { get; init; }
    public string subscription_id { get; init; }
    public List<object?>? account_updater_pan_updates { get; init; }
    public List<object?>? account_updater_shieldconex_updates { get; init; }
    public List<object?>? account_updater_token_updates { get; init; }
    public string? createdAt { get; init; }
    public bool? enabled { get; init; }
    public string? id { get; init; }
    public string? periodDate { get; init; }
    public string? periodId { get; init; }
    public List<object?>? records { get; init; }
    public string? responseFormat { get; init; }
    public string? templateRef { get; init; }
    public string? updatedAt { get; init; }
}

public record AccountUpdaterSubscriptionWithResultUpdateData
{
    public string account_id { get; init; }
    public string subscription_id { get; init; }
    public List<object?>? account_updater_pan_updates { get; init; }
    public List<object?>? account_updater_shieldconex_updates { get; init; }
    public List<object?>? account_updater_token_updates { get; init; }
    public string? createdAt { get; init; }
    public bool? enabled { get; init; }
    public string? id { get; init; }
    public string? periodDate { get; init; }
    public string? periodId { get; init; }
    public List<object?>? records { get; init; }
    public string? responseFormat { get; init; }
    public string? templateRef { get; init; }
    public string? updatedAt { get; init; }
}

public record AccountUpdaterUpdate
{
    public string? accountUpdaterScheduleRecordId { get; init; }
    public string? format { get; init; }
    public string? id { get; init; }
    public string? newExpiry { get; init; }
    public string? newToken { get; init; }
    public string? oldExpiry { get; init; }
    public string? oldToken { get; init; }
    public List<object?>? recurringSchedules { get; init; }
    public string? status { get; init; }
    public string? updateId { get; init; }
    public string? updatedAt { get; init; }
}

public record AccountUpdaterUpdateLoadMatch
{
    public string account_id { get; init; }
    public string id { get; init; }
}

public record ApiKey
{
    public List<object?>? accounts { get; init; }
    public bool? enabled { get; init; }
    public string? expiresAt { get; init; }
    public string? expiresIn { get; init; }
    public string? id { get; init; }
    public string? label { get; init; }
    public List<object?>? methods { get; init; }
    public List<object?>? scopes { get; init; }
    public string? secret { get; init; }
}

public record ApiKeyLoadMatch
{
    public string account_id { get; init; }
    public string id { get; init; }
}

public record ApiKeyListMatch
{
    public string account_id { get; init; }
    public long? limit { get; init; }
    public long? page { get; init; }
    public string? query { get; init; }
}

public record ApiKeyCreateData
{
    public string account_id { get; init; }
    public List<object?>? accounts { get; init; }
    public bool? enabled { get; init; }
    public string? expiresAt { get; init; }
    public string? expiresIn { get; init; }
    public string? id { get; init; }
    public string? label { get; init; }
    public List<object?>? methods { get; init; }
    public List<object?>? scopes { get; init; }
    public string? secret { get; init; }
}

public record ApiKeyUpdateData
{
    public string account_id { get; init; }
    public string id { get; init; }
    public List<object?>? accounts { get; init; }
    public bool? enabled { get; init; }
    public string? expiresAt { get; init; }
    public string? expiresIn { get; init; }
    public string? label { get; init; }
    public List<object?>? methods { get; init; }
    public List<object?>? scopes { get; init; }
    public string? secret { get; init; }
}

public record ApiKeyRemoveMatch
{
    public string account_id { get; init; }
    public string id { get; init; }
}

public record ApplePayMerchantDetail
{
    public List<object?> domains { get; init; }
    public string merchantUrl { get; init; }
    public string? partnerMerchantName { get; init; }
    public string payconexAccountId { get; init; }
}

public record ApplePayMerchantDetailListMatch
{
    public long account_id { get; init; }
}

public record ApplePayMerchantDetailCreateData
{
    public long account_id { get; init; }
    public List<object?> domains { get; init; }
    public string merchantUrl { get; init; }
    public string? partnerMerchantName { get; init; }
    public string payconexAccountId { get; init; }
}

public record ApplePaySession
{
    public string? displayName { get; init; }
    public string? display_name { get; init; }
    public string? domainName { get; init; }
    public long? epochTimestamp { get; init; }
    public long? expiresAt { get; init; }
    public string? merchantIdentifier { get; init; }
    public string? merchantSessionIdentifier { get; init; }
    public long? nonce { get; init; }
    public string? operationalAnalyticsIdentifier { get; init; }
    public string referrer { get; init; }
    public long? retries { get; init; }
    public string? signature { get; init; }
}

public record ApplePaySessionCreateData
{
    public long account_id { get; init; }
    public string? displayName { get; init; }
    public string? display_name { get; init; }
    public string? domainName { get; init; }
    public long? epochTimestamp { get; init; }
    public long? expiresAt { get; init; }
    public string? merchantIdentifier { get; init; }
    public string? merchantSessionIdentifier { get; init; }
    public long? nonce { get; init; }
    public string? operationalAnalyticsIdentifier { get; init; }
    public string referrer { get; init; }
    public long? retries { get; init; }
    public string? signature { get; init; }
}

public record DynamicDescriptor
{
    public string? city { get; init; }
    public string? descriptor { get; init; }
    public string? id { get; init; }
    public string? name { get; init; }
    public string? state { get; init; }
}

public record DynamicDescriptorLoadMatch
{
    public string account_id { get; init; }
    public string id { get; init; }
}

public record DynamicDescriptorListMatch
{
    public string account_id { get; init; }
    public long? limit { get; init; }
    public long? page { get; init; }
    public string? query { get; init; }
}

public record DynamicDescriptorCreateData
{
    public string account_id { get; init; }
    public string? city { get; init; }
    public string? descriptor { get; init; }
    public string? id { get; init; }
    public string? name { get; init; }
    public string? state { get; init; }
}

public record DynamicDescriptorUpdateData
{
    public string account_id { get; init; }
    public string id { get; init; }
    public string? city { get; init; }
    public string? descriptor { get; init; }
    public string? name { get; init; }
    public string? state { get; init; }
}

public record DynamicDescriptorRemoveMatch
{
    public string account_id { get; init; }
    public string id { get; init; }
}

public record IFrameCreateInstance
{
    public string? amount { get; init; }
    public string? currency { get; init; }
    public Dictionary<string, object?>? customer { get; init; }
    public bool? initializeTransaction { get; init; }
    public string label { get; init; }
    public string? language { get; init; }
    public string? reference { get; init; }
    public double? timeout { get; init; }
    public List<object?>? tokens { get; init; }
}

public record IFrameCreateInstanceCreateData
{
    public string account_id { get; init; }
    public string payment_iframe_id { get; init; }
    public string? amount { get; init; }
    public string? currency { get; init; }
    public Dictionary<string, object?>? customer { get; init; }
    public bool? initializeTransaction { get; init; }
    public string label { get; init; }
    public string? language { get; init; }
    public string? reference { get; init; }
    public double? timeout { get; init; }
    public List<object?>? tokens { get; init; }
}

public record IFrameInstance
{
    public string? id { get; init; }
}

public record IFrameInstanceLoadMatch
{
    public string account_id { get; init; }
    public string id { get; init; }
    public string payment_iframe_id { get; init; }
}

public record Iframe
{
    public Dictionary<string, object?>? achSettings { get; init; }
    public List<object?> allowedParentDomains { get; init; }
    public List<object?> allowedPaymentMethods { get; init; }
    public Dictionary<string, object?>? cardSettings { get; init; }
    public Dictionary<string, object?>? clickToPaySettings { get; init; }
    public string? currency { get; init; }
    public string? id { get; init; }
    public string label { get; init; }
    public string? language { get; init; }
    public double? timeout { get; init; }
}

public record IframeLoadMatch
{
    public string account_id { get; init; }
    public string iframe_id { get; init; }
}

public record IframeListMatch
{
    public string account_id { get; init; }
}

public record IframeCreateData
{
    public string account_id { get; init; }
    public Dictionary<string, object?>? achSettings { get; init; }
    public List<object?> allowedParentDomains { get; init; }
    public List<object?> allowedPaymentMethods { get; init; }
    public Dictionary<string, object?>? cardSettings { get; init; }
    public Dictionary<string, object?>? clickToPaySettings { get; init; }
    public string? currency { get; init; }
    public string? id { get; init; }
    public string label { get; init; }
    public string? language { get; init; }
    public double? timeout { get; init; }
}

public record IframeUpdateData
{
    public string account_id { get; init; }
    public string iframe_id { get; init; }
    public Dictionary<string, object?>? achSettings { get; init; }
    public List<object?>? allowedParentDomains { get; init; }
    public List<object?>? allowedPaymentMethods { get; init; }
    public Dictionary<string, object?>? cardSettings { get; init; }
    public Dictionary<string, object?>? clickToPaySettings { get; init; }
    public string? currency { get; init; }
    public string? id { get; init; }
    public string? label { get; init; }
    public string? language { get; init; }
    public double? timeout { get; init; }
}

public record Init
{
    public Dictionary<string, object?>? customer { get; init; }
    public string? description { get; init; }
    public List<object?>? items { get; init; }
    public Dictionary<string, object?>? level2 { get; init; }
    public Dictionary<string, object?>? level3 { get; init; }
    public Dictionary<string, object?> shippingAddress { get; init; }
    public Dictionary<string, object?>? trace { get; init; }
}

public record InitCreateData
{
    public string account_id { get; init; }
    public Dictionary<string, object?>? customer { get; init; }
    public string? description { get; init; }
    public List<object?>? items { get; init; }
    public Dictionary<string, object?>? level2 { get; init; }
    public Dictionary<string, object?>? level3 { get; init; }
    public Dictionary<string, object?> shippingAddress { get; init; }
    public Dictionary<string, object?>? trace { get; init; }
}

public record ListApiKeyScopesEntry
{
    public string? category { get; init; }
    public string? description { get; init; }
    public bool? enabled { get; init; }
    public long? level { get; init; }
    public string? scope { get; init; }
}

public record ListApiKeyScopesEntryListMatch
{
    public string? category { get; init; }
    public string? description { get; init; }
    public bool? enabled { get; init; }
    public long? level { get; init; }
    public string? scope { get; init; }
}

public record PaymentIframe
{
    public string? id { get; init; }
}

public record PaymentIframeRemoveMatch
{
    public string account_id { get; init; }
    public string id { get; init; }
}

public record ThreeDSecureAuth
{
    public Dictionary<string, object?> browser { get; init; }
    public Dictionary<string, object?> card { get; init; }
    public Dictionary<string, object?>? challenge { get; init; }
    public Dictionary<string, object?>? customer { get; init; }
    public Dictionary<string, object?> purchase { get; init; }
    public string? serverTransactionID { get; init; }
    public Dictionary<string, object?> shipping { get; init; }
    public string? status { get; init; }
    public string? threeDSecureChallengeIndicator { get; init; }
    public string? threeDSecureId { get; init; }
    public Dictionary<string, object?>? trace { get; init; }
}

public record ThreeDSecureAuthCreateData
{
    public string account_id { get; init; }
    public string resource_id { get; init; }
    public Dictionary<string, object?> browser { get; init; }
    public Dictionary<string, object?> card { get; init; }
    public Dictionary<string, object?>? challenge { get; init; }
    public Dictionary<string, object?>? customer { get; init; }
    public Dictionary<string, object?> purchase { get; init; }
    public string? serverTransactionID { get; init; }
    public Dictionary<string, object?> shipping { get; init; }
    public string? status { get; init; }
    public string? threeDSecureChallengeIndicator { get; init; }
    public string? threeDSecureId { get; init; }
    public Dictionary<string, object?>? trace { get; init; }
}

public record ThreeDSecureBrowserInit
{
    public string? acsResultUrl { get; init; }
    public string? acsUrl { get; init; }
    public string? cvv { get; init; }
    public string expiry { get; init; }
    public string pan { get; init; }
    public string? paymentDetailsReference { get; init; }
    public string? serverTransactionID { get; init; }
    public string? status { get; init; }
    public string? threeDSecureData { get; init; }
    public string? threeDSecureId { get; init; }
}

public record ThreeDSecureBrowserInitCreateData
{
    public string account_id { get; init; }
    public string? acsResultUrl { get; init; }
    public string? acsUrl { get; init; }
    public string? cvv { get; init; }
    public string expiry { get; init; }
    public string pan { get; init; }
    public string? paymentDetailsReference { get; init; }
    public string? serverTransactionID { get; init; }
    public string? status { get; init; }
    public string? threeDSecureData { get; init; }
    public string? threeDSecureId { get; init; }
}

public record ThreeDSecureStatus
{
    public Dictionary<string, object?>? error { get; init; }
    public Dictionary<string, object?>? info { get; init; }
    public string? serverTransactionID { get; init; }
    public string? status { get; init; }
    public Dictionary<string, object?>? threeDSecure { get; init; }
    public string? threeDSecureId { get; init; }
}

public record ThreeDSecureStatusLoadMatch
{
    public string account_id { get; init; }
    public string resource_id { get; init; }
}

public record TransactionDetail
{
    public Dictionary<string, object?> amounts { get; init; }
    public Dictionary<string, object?> auth { get; init; }
    public Dictionary<string, object?>? card { get; init; }
    public Dictionary<string, object?>? customer { get; init; }
    public string? description { get; init; }
    public string? id { get; init; }
    public List<object?>? items { get; init; }
    public Dictionary<string, object?>? level2 { get; init; }
    public Dictionary<string, object?>? level3 { get; init; }
    public Dictionary<string, object?>? overrides { get; init; }
    public Dictionary<string, object?> shippingAddress { get; init; }
    public string status { get; init; }
    public string? timestamp { get; init; }
    public Dictionary<string, object?>? trace { get; init; }
}

public record TransactionDetailLoadMatch
{
    public string account_id { get; init; }
    public string transaction_id { get; init; }
}

public record TransactionDetailUpdateData
{
    public string account_id { get; init; }
    public string transaction_id { get; init; }
    public Dictionary<string, object?>? amounts { get; init; }
    public Dictionary<string, object?>? auth { get; init; }
    public Dictionary<string, object?>? card { get; init; }
    public Dictionary<string, object?>? customer { get; init; }
    public string? description { get; init; }
    public string? id { get; init; }
    public List<object?>? items { get; init; }
    public Dictionary<string, object?>? level2 { get; init; }
    public Dictionary<string, object?>? level3 { get; init; }
    public Dictionary<string, object?>? overrides { get; init; }
    public Dictionary<string, object?>? shippingAddress { get; init; }
    public string? status { get; init; }
    public string? timestamp { get; init; }
    public Dictionary<string, object?>? trace { get; init; }
}

public record Webhook
{
    public string @event { get; init; }
    public string? id { get; init; }
    public string url { get; init; }
}

public record WebhookLoadMatch
{
    public string account_id { get; init; }
    public string id { get; init; }
}

public record WebhookListMatch
{
    public string account_id { get; init; }
}

public record WebhookCreateData
{
    public string account_id { get; init; }
    public string @event { get; init; }
    public string? id { get; init; }
    public string url { get; init; }
}

public record WebhookUpdateData
{
    public string account_id { get; init; }
    public string id { get; init; }
    public string? @event { get; init; }
    public string? url { get; init; }
}

public record WebhookRemoveMatch
{
    public string account_id { get; init; }
    public string id { get; init; }
}

