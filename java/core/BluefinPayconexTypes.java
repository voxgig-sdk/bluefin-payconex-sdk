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

  public record AccountUpdater() {}

  public record AccountUpdaterRemoveMatch(String account_id, String record_id, String subscription_id) {}

  public record AccountUpdaterSchedule(Boolean enabled, String periodDate, String periodId, String responseFormat, List<Object> tokens) {}

  public record AccountUpdaterScheduleCreateData(String account_id, Boolean enabled, String periodDate, String periodId, String responseFormat, List<Object> tokens) {}

  public record AccountUpdaterScheduleWithResult(List<Object> cards, String createdAt, Boolean enabled, String expiry, String id, Map<String, Object> mostRecentUpdate, String periodDate, String periodId, String responseFormat, String token, List<Object> tokens, String type, String updatedAt) {}

  public record AccountUpdaterScheduleWithResultListMatch(String account_id, String schedule_id) {}

  public record AccountUpdaterScheduleWithResultCreateData(String account_id, List<Object> cards, String createdAt, Boolean enabled, String expiry, String id, Map<String, Object> mostRecentUpdate, String periodDate, String periodId, String responseFormat, String token, List<Object> tokens, String type, String updatedAt) {}

  public record AccountUpdaterSubscriptionWithResult(List<Object> account_updater_pan_updates, List<Object> account_updater_shieldconex_updates, List<Object> account_updater_token_updates, String createdAt, Boolean enabled, String id, String periodDate, String periodId, List<Object> records, String responseFormat, String templateRef, String updatedAt) {}

  public record AccountUpdaterSubscriptionWithResultLoadMatch(String account_id, String subscription_id) {}

  public record AccountUpdaterSubscriptionWithResultCreateData(String account_id, String subscription_id, List<Object> account_updater_pan_updates, List<Object> account_updater_shieldconex_updates, List<Object> account_updater_token_updates, String createdAt, Boolean enabled, String id, String periodDate, String periodId, List<Object> records, String responseFormat, String templateRef, String updatedAt) {}

  public record AccountUpdaterSubscriptionWithResultUpdateData(String account_id, String subscription_id, List<Object> account_updater_pan_updates, List<Object> account_updater_shieldconex_updates, List<Object> account_updater_token_updates, String createdAt, Boolean enabled, String id, String periodDate, String periodId, List<Object> records, String responseFormat, String templateRef, String updatedAt) {}

  public record AccountUpdaterUpdate(String accountUpdaterScheduleRecordId, String format, String id, String newExpiry, String newToken, String oldExpiry, String oldToken, List<Object> recurringSchedules, String status, String updateId, String updatedAt) {}

  public record AccountUpdaterUpdateLoadMatch(String account_id, String id) {}

  public record ApiKey(List<Object> accounts, Boolean enabled, String expiresAt, String expiresIn, String id, String label, List<Object> methods, List<Object> scopes, String secret) {}

  public record ApiKeyLoadMatch(String account_id, String id) {}

  public record ApiKeyListMatch(String account_id, Long limit, Long page, String query) {}

  public record ApiKeyCreateData(String account_id, List<Object> accounts, Boolean enabled, String expiresAt, String expiresIn, String id, String label, List<Object> methods, List<Object> scopes, String secret) {}

  public record ApiKeyUpdateData(String account_id, String id, List<Object> accounts, Boolean enabled, String expiresAt, String expiresIn, String label, List<Object> methods, List<Object> scopes, String secret) {}

  public record ApiKeyRemoveMatch(String account_id, String id) {}

  public record ApplePayMerchantDetail(List<Object> domains, String merchantUrl, String partnerMerchantName, String payconexAccountId) {}

  public record ApplePayMerchantDetailListMatch(Long account_id) {}

  public record ApplePayMerchantDetailCreateData(Long account_id, List<Object> domains, String merchantUrl, String partnerMerchantName, String payconexAccountId) {}

  public record ApplePaySession(String displayName, String display_name, String domainName, Long epochTimestamp, Long expiresAt, String merchantIdentifier, String merchantSessionIdentifier, Long nonce, String operationalAnalyticsIdentifier, String referrer, Long retries, String signature) {}

  public record ApplePaySessionCreateData(Long account_id, String displayName, String display_name, String domainName, Long epochTimestamp, Long expiresAt, String merchantIdentifier, String merchantSessionIdentifier, Long nonce, String operationalAnalyticsIdentifier, String referrer, Long retries, String signature) {}

  public record DynamicDescriptor(String city, String descriptor, String id, String name, String state) {}

  public record DynamicDescriptorLoadMatch(String account_id, String id) {}

  public record DynamicDescriptorListMatch(String account_id, Long limit, Long page, String query) {}

  public record DynamicDescriptorCreateData(String account_id, String city, String descriptor, String id, String name, String state) {}

  public record DynamicDescriptorUpdateData(String account_id, String id, String city, String descriptor, String name, String state) {}

  public record DynamicDescriptorRemoveMatch(String account_id, String id) {}

  public record IFrameCreateInstance(String amount, String currency, Map<String, Object> customer, Boolean initializeTransaction, String label, String language, String reference, Double timeout, List<Object> tokens) {}

  public record IFrameCreateInstanceCreateData(String account_id, String payment_iframe_id, String amount, String currency, Map<String, Object> customer, Boolean initializeTransaction, String label, String language, String reference, Double timeout, List<Object> tokens) {}

  public record IFrameInstance(String id) {}

  public record IFrameInstanceLoadMatch(String account_id, String id, String payment_iframe_id) {}

  public record Iframe(Map<String, Object> achSettings, List<Object> allowedParentDomains, List<Object> allowedPaymentMethods, Map<String, Object> cardSettings, Map<String, Object> clickToPaySettings, String currency, String id, String label, String language, Double timeout) {}

  public record IframeLoadMatch(String account_id, String iframe_id) {}

  public record IframeListMatch(String account_id) {}

  public record IframeCreateData(String account_id, Map<String, Object> achSettings, List<Object> allowedParentDomains, List<Object> allowedPaymentMethods, Map<String, Object> cardSettings, Map<String, Object> clickToPaySettings, String currency, String id, String label, String language, Double timeout) {}

  public record IframeUpdateData(String account_id, String iframe_id, Map<String, Object> achSettings, List<Object> allowedParentDomains, List<Object> allowedPaymentMethods, Map<String, Object> cardSettings, Map<String, Object> clickToPaySettings, String currency, String id, String label, String language, Double timeout) {}

  public record Init(Map<String, Object> customer, String description, List<Object> items, Map<String, Object> level2, Map<String, Object> level3, Map<String, Object> shippingAddress, Map<String, Object> trace) {}

  public record InitCreateData(String account_id, Map<String, Object> customer, String description, List<Object> items, Map<String, Object> level2, Map<String, Object> level3, Map<String, Object> shippingAddress, Map<String, Object> trace) {}

  public record ListApiKeyScopesEntry(String category, String description, Boolean enabled, Long level, String scope) {}

  public record ListApiKeyScopesEntryListMatch(String category, String description, Boolean enabled, Long level, String scope) {}

  public record PaymentIframe(String id) {}

  public record PaymentIframeRemoveMatch(String account_id, String id) {}

  public record ThreeDSecureAuth(Map<String, Object> browser, Map<String, Object> card, Map<String, Object> challenge, Map<String, Object> customer, Map<String, Object> purchase, String serverTransactionID, Map<String, Object> shipping, String status, String threeDSecureChallengeIndicator, String threeDSecureId, Map<String, Object> trace) {}

  public record ThreeDSecureAuthCreateData(String account_id, String resource_id, Map<String, Object> browser, Map<String, Object> card, Map<String, Object> challenge, Map<String, Object> customer, Map<String, Object> purchase, String serverTransactionID, Map<String, Object> shipping, String status, String threeDSecureChallengeIndicator, String threeDSecureId, Map<String, Object> trace) {}

  public record ThreeDSecureBrowserInit(String acsResultUrl, String acsUrl, String cvv, String expiry, String pan, String paymentDetailsReference, String serverTransactionID, String status, String threeDSecureData, String threeDSecureId) {}

  public record ThreeDSecureBrowserInitCreateData(String account_id, String acsResultUrl, String acsUrl, String cvv, String expiry, String pan, String paymentDetailsReference, String serverTransactionID, String status, String threeDSecureData, String threeDSecureId) {}

  public record ThreeDSecureStatus(Map<String, Object> error, Map<String, Object> info, String serverTransactionID, String status, Map<String, Object> threeDSecure, String threeDSecureId) {}

  public record ThreeDSecureStatusLoadMatch(String account_id, String resource_id) {}

  public record TransactionDetail(Map<String, Object> amounts, Map<String, Object> auth, Map<String, Object> card, Map<String, Object> customer, String description, String id, List<Object> items, Map<String, Object> level2, Map<String, Object> level3, Map<String, Object> overrides, Map<String, Object> shippingAddress, String status, String timestamp, Map<String, Object> trace) {}

  public record TransactionDetailLoadMatch(String account_id, String transaction_id) {}

  public record TransactionDetailUpdateData(String account_id, String transaction_id, Map<String, Object> amounts, Map<String, Object> auth, Map<String, Object> card, Map<String, Object> customer, String description, String id, List<Object> items, Map<String, Object> level2, Map<String, Object> level3, Map<String, Object> overrides, Map<String, Object> shippingAddress, String status, String timestamp, Map<String, Object> trace) {}

  public record Webhook(String event, String id, String url) {}

  public record WebhookLoadMatch(String account_id, String id) {}

  public record WebhookListMatch(String account_id) {}

  public record WebhookCreateData(String account_id, String event, String id, String url) {}

  public record WebhookUpdateData(String account_id, String id, String event, String url) {}

  public record WebhookRemoveMatch(String account_id, String id) {}

}
