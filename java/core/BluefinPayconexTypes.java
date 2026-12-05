package voxgig.bluefinpayconexsdk.core;

// Typed reference models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels (source of truth: @voxgig/apidef VALID_CANON). Do
// not edit by hand.
//
// These records are documentation/DX reference shapes ONLY. The SDK ops take
// and return the loose object model (Map<String, Object> / Object) at runtime,
// so these types are not wired into the op signatures — use them to describe a
// payload before converting it to a map. Every component is a boxed (nullable)
// type, so an optional (req:false) key needs no distinct rendering.

import java.util.List;
import java.util.Map;

public final class BluefinPayconexTypes {

  private BluefinPayconexTypes() {}

  public record Account(String id) {}

  public record AccountCreateData(String id, Object cards, Object enabled, Object periodDate, Object periodId, Object responseFormat, Object tokens) {}

  public record AccountUpdaterScheduleWithResult(String createdAt, Boolean enabled, String expiry, String id, Map<String, Object> mostRecentUpdate, String token, String type, String updatedAt) {}

  public record AccountUpdaterScheduleWithResultListMatch(String account_id, String schedule_id) {}

  public record AccountUpdaterSubscriptionWithResult(List<Object> account_updater_pan_updates, String createdAt, Boolean enabled, String id, String periodDate, String periodId, List<Object> records, String responseFormat, String templateRef, String updatedAt) {}

  public record AccountUpdaterSubscriptionWithResultCreateData(String account_id, String subscription_id, List<Object> account_updater_pan_updates) {}

  public record AccountUpdaterUpdate(String accountUpdaterScheduleRecordId, String format, String id, String newExpiry, String newToken, String oldExpiry, String oldToken, List<Object> recurringSchedules, String status, String updateId, String updatedAt) {}

  public record AccountUpdaterUpdateListMatch(String account_id, String update_id) {}

  public record ApiKey(List<Object> accounts, Boolean enabled, String expiresAt, String expiresIn, String id, String label, List<Object> methods, List<Object> scopes, String secret) {}

  public record ApiKeyLoadMatch(String account_id, String id) {}

  public record ApiKeyListMatch(String account_id, Long limit, Long page, String query) {}

  public record ApiKeyCreateData(String account_id, List<Object> accounts, Boolean enabled, String expiresAt, String expiresIn, String label, List<Object> methods, List<Object> scopes) {}

  public record ApiKeyUpdateData(String account_id, String id, List<Object> accounts, Boolean enabled, String expiresAt, String expiresIn, String label, List<Object> methods, List<Object> scopes) {}

  public record ApiKeyRemoveMatch(String account_id, String id) {}

  public record ApiKeyScope(String category, String description, Boolean enabled, Long level, String scope) {}

  public record ApiKeyScopeListMatch(String category, String description, Boolean enabled, Long level, String scope) {}

  public record ApplePayMerchantDetail(List<Object> domains, String merchantUrl, String partnerMerchantName, String payconexAccountId) {}

  public record ApplePayMerchantDetailLoadMatch(Long account_id) {}

  public record ApplePayMerchantDetailCreateData(Long account_id, List<Object> domains, String merchantUrl) {}

  public record ApplePaySession(String displayName, String display_name, String domainName, Long epochTimestamp, Long expiresAt, String merchantIdentifier, String merchantSessionIdentifier, Long nonce, String operationalAnalyticsIdentifier, String referrer, Long retries, String signature) {}

  public record ApplePaySessionCreateData(Long account_id, String display_name, String referrer) {}

  public record DynamicDescriptor(String city, String descriptor, String id, String name, String state) {}

  public record DynamicDescriptorLoadMatch(String account_id, String id) {}

  public record DynamicDescriptorListMatch(String account_id, Long limit, Long page, String query) {}

  public record DynamicDescriptorCreateData(String account_id, String city, String descriptor, String name, String state) {}

  public record DynamicDescriptorUpdateData(String account_id, String id, String city, String descriptor, String name, String state) {}

  public record DynamicDescriptorRemoveMatch(String account_id, String id) {}

  public record Iframe(Map<String, Object> achSettings, List<Object> allowedParentDomains, List<Object> allowedPaymentMethods, Map<String, Object> cardSettings, Map<String, Object> clickToPaySettings, String currency, String id, String label, String language, Double timeout) {}

  public record IframeLoadMatch(String account_id, String iframe_id) {}

  public record IframeListMatch(String account_id) {}

  public record IframeCreateData(String account_id, Map<String, Object> achSettings, List<Object> allowedParentDomains, List<Object> allowedPaymentMethods, Map<String, Object> cardSettings, Map<String, Object> clickToPaySettings, String currency, String label, String language, Double timeout) {}

  public record IframeUpdateData(String account_id, String iframe_id, Map<String, Object> achSettings, List<Object> allowedParentDomains, List<Object> allowedPaymentMethods, Map<String, Object> cardSettings, Map<String, Object> clickToPaySettings, String currency, String label, String language, Double timeout) {}

  public record IframeRemoveMatch(String account_id, String iframe_id) {}

  public record IframeInstance(String amount, String currency, Map<String, Object> customer, String id, Boolean initializeTransaction, String label, String language, String reference, Double timeout, List<Object> tokens) {}

  public record IframeInstanceLoadMatch(String account_id, String id, String payment_iframe_id) {}

  public record IframeInstanceCreateData(String account_id, String payment_iframe_id, String amount, String currency, Map<String, Object> customer, Boolean initializeTransaction, String label, String language, String reference, Double timeout, List<Object> tokens) {}

  public record N3D() {}

  public record N3DLoadMatch(String account_id, String resource_id) {}

  public record Record(String id) {}

  public record RecordRemoveMatch(String account_id, String id, String subscription_id) {}

  public record Subscription(String createdAt, Boolean enabled, String id, String periodDate, String periodId, List<Object> records, String responseFormat, String templateRef, String updatedAt) {}

  public record SubscriptionLoadMatch(String account_id, String id) {}

  public record SubscriptionUpdateData(String account_id, String id, Boolean enabled, String periodDate, String periodId, String responseFormat) {}

  public record SubscriptionRemoveMatch(String account_id, String id) {}

  public record ThreeDSecureBrowserAuthenticate(Map<String, Object> browser, Map<String, Object> card, Map<String, Object> challenge, Object customer, Map<String, Object> purchase, String serverTransactionID, Map<String, Object> shipping, String status, String threeDSecureChallengeIndicator, String threeDSecureId, Map<String, Object> trace) {}

  public record ThreeDSecureBrowserAuthenticateCreateData(String account_id, String resource_id, Map<String, Object> browser, Map<String, Object> card, Object customer, Map<String, Object> purchase, Map<String, Object> shipping, String threeDSecureChallengeIndicator, Map<String, Object> trace) {}

  public record ThreeDSecureBrowserInit(Object acsResultUrl, Object acsUrl, String cvv, String expiry, String pan, String paymentDetailsReference, String serverTransactionID, String status, String threeDSecureData, String threeDSecureId) {}

  public record ThreeDSecureBrowserInitCreateData(String account_id, String cvv, String expiry, String pan) {}

  public record TransactionDetail(Map<String, Object> amounts, Map<String, Object> auth, Map<String, Object> card, Map<String, Object> customer, String description, String id, List<Object> items, Map<String, Object> level2, Map<String, Object> level3, Map<String, Object> overrides, Map<String, Object> shippingAddress, String status, String timestamp, Map<String, Object> trace) {}

  public record TransactionDetailLoadMatch(String account_id, String transaction_id) {}

  public record TransactionDetailUpdateData(String account_id, String transaction_id, Map<String, Object> customer, String description, List<Object> items, Map<String, Object> level3, Map<String, Object> overrides, Map<String, Object> shippingAddress) {}

  public record TransactionMeta(Map<String, Object> customer, String description, List<Object> items, Map<String, Object> level2, Map<String, Object> level3, Map<String, Object> shippingAddress, Map<String, Object> trace) {}

  public record TransactionMetaCreateData(String account_id, Map<String, Object> customer, String description, List<Object> items, Map<String, Object> level2, Map<String, Object> level3, Map<String, Object> shippingAddress, Map<String, Object> trace) {}

  public record Webhook(String event, String id, String url) {}

  public record WebhookLoadMatch(String account_id, String id) {}

  public record WebhookListMatch(String account_id) {}

  public record WebhookCreateData(String account_id, String event, String url) {}

  public record WebhookUpdateData(String account_id, String id, String event, String url) {}

  public record WebhookRemoveMatch(String account_id, String id) {}

}
