package voxgig.bluefinpayconexsdk.core

// Typed reference models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels (source of truth: @voxgig/apidef VALID_CANON). Do
// not edit by hand.
//
// These types are documentation/DX reference shapes ONLY. The SDK ops take and
// return the loose object model (MutableMap<String, Any?> / Any?) at runtime,
// so these types are not wired into the op signatures — use them to describe a
// payload before converting it to a map. Every component is a nullable type, so
// an optional (req:false) key needs no distinct rendering.

@Suppress("unused")
object BluefinPayconexTypes {

  class AccountUpdater

  data class AccountUpdaterRemoveMatch(val account_id: String?, val record_id: String?, val subscription_id: String?)

  data class AccountUpdaterSchedule(val enabled: Boolean?, val periodDate: String?, val periodId: String?, val responseFormat: String?, val tokens: List<Any?>?)

  data class AccountUpdaterScheduleCreateData(val account_id: String?, val enabled: Boolean?, val periodDate: String?, val periodId: String?, val responseFormat: String?, val tokens: List<Any?>?)

  data class AccountUpdaterScheduleWithResult(val cards: List<Any?>?, val createdAt: String?, val enabled: Boolean?, val expiry: String?, val id: String?, val mostRecentUpdate: Map<String, Any?>?, val periodDate: String?, val periodId: String?, val responseFormat: String?, val token: String?, val tokens: List<Any?>?, val type: String?, val updatedAt: String?)

  data class AccountUpdaterScheduleWithResultListMatch(val account_id: String?, val schedule_id: String?)

  data class AccountUpdaterScheduleWithResultCreateData(val account_id: String?, val cards: List<Any?>?, val createdAt: String?, val enabled: Boolean?, val expiry: String?, val id: String?, val mostRecentUpdate: Map<String, Any?>?, val periodDate: String?, val periodId: String?, val responseFormat: String?, val token: String?, val tokens: List<Any?>?, val type: String?, val updatedAt: String?)

  data class AccountUpdaterSubscriptionWithResult(val account_updater_pan_updates: List<Any?>?, val account_updater_shieldconex_updates: List<Any?>?, val account_updater_token_updates: List<Any?>?, val createdAt: String?, val enabled: Boolean?, val id: String?, val periodDate: String?, val periodId: String?, val records: List<Any?>?, val responseFormat: String?, val templateRef: String?, val updatedAt: String?)

  data class AccountUpdaterSubscriptionWithResultLoadMatch(val account_id: String?, val subscription_id: String?)

  data class AccountUpdaterSubscriptionWithResultCreateData(val account_id: String?, val subscription_id: String?, val account_updater_pan_updates: List<Any?>?, val account_updater_shieldconex_updates: List<Any?>?, val account_updater_token_updates: List<Any?>?, val createdAt: String?, val enabled: Boolean?, val id: String?, val periodDate: String?, val periodId: String?, val records: List<Any?>?, val responseFormat: String?, val templateRef: String?, val updatedAt: String?)

  data class AccountUpdaterSubscriptionWithResultUpdateData(val account_id: String?, val subscription_id: String?, val account_updater_pan_updates: List<Any?>?, val account_updater_shieldconex_updates: List<Any?>?, val account_updater_token_updates: List<Any?>?, val createdAt: String?, val enabled: Boolean?, val id: String?, val periodDate: String?, val periodId: String?, val records: List<Any?>?, val responseFormat: String?, val templateRef: String?, val updatedAt: String?)

  data class AccountUpdaterUpdate(val accountUpdaterScheduleRecordId: String?, val format: String?, val id: String?, val newExpiry: String?, val newToken: String?, val oldExpiry: String?, val oldToken: String?, val recurringSchedules: List<Any?>?, val status: String?, val updateId: String?, val updatedAt: String?)

  data class AccountUpdaterUpdateLoadMatch(val account_id: String?, val id: String?)

  data class ApiKey(val accounts: List<Any?>?, val enabled: Boolean?, val expiresAt: String?, val expiresIn: String?, val id: String?, val label: String?, val methods: List<Any?>?, val scopes: List<Any?>?, val secret: String?)

  data class ApiKeyLoadMatch(val account_id: String?, val id: String?)

  data class ApiKeyListMatch(val account_id: String?, val limit: Long?, val page: Long?, val query: String?)

  data class ApiKeyCreateData(val account_id: String?, val accounts: List<Any?>?, val enabled: Boolean?, val expiresAt: String?, val expiresIn: String?, val id: String?, val label: String?, val methods: List<Any?>?, val scopes: List<Any?>?, val secret: String?)

  data class ApiKeyUpdateData(val account_id: String?, val id: String?, val accounts: List<Any?>?, val enabled: Boolean?, val expiresAt: String?, val expiresIn: String?, val label: String?, val methods: List<Any?>?, val scopes: List<Any?>?, val secret: String?)

  data class ApiKeyRemoveMatch(val account_id: String?, val id: String?)

  data class ApplePayMerchantDetail(val domains: List<Any?>?, val merchantUrl: String?, val partnerMerchantName: String?, val payconexAccountId: String?)

  data class ApplePayMerchantDetailListMatch(val account_id: Long?)

  data class ApplePayMerchantDetailCreateData(val account_id: Long?, val domains: List<Any?>?, val merchantUrl: String?, val partnerMerchantName: String?, val payconexAccountId: String?)

  data class ApplePaySession(val displayName: String?, val display_name: String?, val domainName: String?, val epochTimestamp: Long?, val expiresAt: Long?, val merchantIdentifier: String?, val merchantSessionIdentifier: String?, val nonce: Long?, val operationalAnalyticsIdentifier: String?, val referrer: String?, val retries: Long?, val signature: String?)

  data class ApplePaySessionCreateData(val account_id: Long?, val displayName: String?, val display_name: String?, val domainName: String?, val epochTimestamp: Long?, val expiresAt: Long?, val merchantIdentifier: String?, val merchantSessionIdentifier: String?, val nonce: Long?, val operationalAnalyticsIdentifier: String?, val referrer: String?, val retries: Long?, val signature: String?)

  data class DynamicDescriptor(val city: String?, val descriptor: String?, val id: String?, val name: String?, val state: String?)

  data class DynamicDescriptorLoadMatch(val account_id: String?, val id: String?)

  data class DynamicDescriptorListMatch(val account_id: String?, val limit: Long?, val page: Long?, val query: String?)

  data class DynamicDescriptorCreateData(val account_id: String?, val city: String?, val descriptor: String?, val id: String?, val name: String?, val state: String?)

  data class DynamicDescriptorUpdateData(val account_id: String?, val id: String?, val city: String?, val descriptor: String?, val name: String?, val state: String?)

  data class DynamicDescriptorRemoveMatch(val account_id: String?, val id: String?)

  data class IFrameCreateInstance(val amount: String?, val currency: String?, val customer: Map<String, Any?>?, val initializeTransaction: Boolean?, val label: String?, val language: String?, val reference: String?, val timeout: Double?, val tokens: List<Any?>?)

  data class IFrameCreateInstanceCreateData(val account_id: String?, val payment_iframe_id: String?, val amount: String?, val currency: String?, val customer: Map<String, Any?>?, val initializeTransaction: Boolean?, val label: String?, val language: String?, val reference: String?, val timeout: Double?, val tokens: List<Any?>?)

  data class IFrameInstance(val id: String?)

  data class IFrameInstanceLoadMatch(val account_id: String?, val id: String?, val payment_iframe_id: String?)

  data class Iframe(val achSettings: Map<String, Any?>?, val allowedParentDomains: List<Any?>?, val allowedPaymentMethods: List<Any?>?, val cardSettings: Map<String, Any?>?, val clickToPaySettings: Map<String, Any?>?, val currency: String?, val id: String?, val label: String?, val language: String?, val timeout: Double?)

  data class IframeLoadMatch(val account_id: String?, val iframe_id: String?)

  data class IframeListMatch(val account_id: String?)

  data class IframeCreateData(val account_id: String?, val achSettings: Map<String, Any?>?, val allowedParentDomains: List<Any?>?, val allowedPaymentMethods: List<Any?>?, val cardSettings: Map<String, Any?>?, val clickToPaySettings: Map<String, Any?>?, val currency: String?, val id: String?, val label: String?, val language: String?, val timeout: Double?)

  data class IframeUpdateData(val account_id: String?, val iframe_id: String?, val achSettings: Map<String, Any?>?, val allowedParentDomains: List<Any?>?, val allowedPaymentMethods: List<Any?>?, val cardSettings: Map<String, Any?>?, val clickToPaySettings: Map<String, Any?>?, val currency: String?, val id: String?, val label: String?, val language: String?, val timeout: Double?)

  data class Init(val customer: Map<String, Any?>?, val description: String?, val items: List<Any?>?, val level2: Map<String, Any?>?, val level3: Map<String, Any?>?, val shippingAddress: Map<String, Any?>?, val trace: Map<String, Any?>?)

  data class InitCreateData(val account_id: String?, val customer: Map<String, Any?>?, val description: String?, val items: List<Any?>?, val level2: Map<String, Any?>?, val level3: Map<String, Any?>?, val shippingAddress: Map<String, Any?>?, val trace: Map<String, Any?>?)

  data class ListApiKeyScopesEntry(val category: String?, val description: String?, val enabled: Boolean?, val level: Long?, val scope: String?)

  data class ListApiKeyScopesEntryListMatch(val category: String?, val description: String?, val enabled: Boolean?, val level: Long?, val scope: String?)

  data class PaymentIframe(val id: String?)

  data class PaymentIframeRemoveMatch(val account_id: String?, val id: String?)

  data class ThreeDSecureAuth(val browser: Map<String, Any?>?, val card: Map<String, Any?>?, val challenge: Map<String, Any?>?, val customer: Map<String, Any?>?, val purchase: Map<String, Any?>?, val serverTransactionID: String?, val shipping: Map<String, Any?>?, val status: String?, val threeDSecureChallengeIndicator: String?, val threeDSecureId: String?, val trace: Map<String, Any?>?)

  data class ThreeDSecureAuthCreateData(val account_id: String?, val resource_id: String?, val browser: Map<String, Any?>?, val card: Map<String, Any?>?, val challenge: Map<String, Any?>?, val customer: Map<String, Any?>?, val purchase: Map<String, Any?>?, val serverTransactionID: String?, val shipping: Map<String, Any?>?, val status: String?, val threeDSecureChallengeIndicator: String?, val threeDSecureId: String?, val trace: Map<String, Any?>?)

  data class ThreeDSecureBrowserInit(val acsResultUrl: String?, val acsUrl: String?, val cvv: String?, val expiry: String?, val pan: String?, val paymentDetailsReference: String?, val serverTransactionID: String?, val status: String?, val threeDSecureData: String?, val threeDSecureId: String?)

  data class ThreeDSecureBrowserInitCreateData(val account_id: String?, val acsResultUrl: String?, val acsUrl: String?, val cvv: String?, val expiry: String?, val pan: String?, val paymentDetailsReference: String?, val serverTransactionID: String?, val status: String?, val threeDSecureData: String?, val threeDSecureId: String?)

  data class ThreeDSecureStatus(val error: Map<String, Any?>?, val info: Map<String, Any?>?, val serverTransactionID: String?, val status: String?, val threeDSecure: Map<String, Any?>?, val threeDSecureId: String?)

  data class ThreeDSecureStatusLoadMatch(val account_id: String?, val resource_id: String?)

  data class TransactionDetail(val amounts: Map<String, Any?>?, val auth: Map<String, Any?>?, val card: Map<String, Any?>?, val customer: Map<String, Any?>?, val description: String?, val id: String?, val items: List<Any?>?, val level2: Map<String, Any?>?, val level3: Map<String, Any?>?, val overrides: Map<String, Any?>?, val shippingAddress: Map<String, Any?>?, val status: String?, val timestamp: String?, val trace: Map<String, Any?>?)

  data class TransactionDetailLoadMatch(val account_id: String?, val transaction_id: String?)

  data class TransactionDetailUpdateData(val account_id: String?, val transaction_id: String?, val amounts: Map<String, Any?>?, val auth: Map<String, Any?>?, val card: Map<String, Any?>?, val customer: Map<String, Any?>?, val description: String?, val id: String?, val items: List<Any?>?, val level2: Map<String, Any?>?, val level3: Map<String, Any?>?, val overrides: Map<String, Any?>?, val shippingAddress: Map<String, Any?>?, val status: String?, val timestamp: String?, val trace: Map<String, Any?>?)

  data class Webhook(val event: String?, val id: String?, val url: String?)

  data class WebhookLoadMatch(val account_id: String?, val id: String?)

  data class WebhookListMatch(val account_id: String?)

  data class WebhookCreateData(val account_id: String?, val event: String?, val id: String?, val url: String?)

  data class WebhookUpdateData(val account_id: String?, val id: String?, val event: String?, val url: String?)

  data class WebhookRemoveMatch(val account_id: String?, val id: String?)

}
