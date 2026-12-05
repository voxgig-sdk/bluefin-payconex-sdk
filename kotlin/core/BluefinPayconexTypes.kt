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

  data class Account(val id: String?)

  data class AccountCreateData(val id: String?, val cards: Any?, val enabled: Any?, val periodDate: Any?, val periodId: Any?, val responseFormat: Any?, val tokens: Any?)

  data class AccountUpdaterScheduleWithResult(val createdAt: String?, val enabled: Boolean?, val expiry: String?, val id: String?, val mostRecentUpdate: Map<String, Any?>?, val token: String?, val type: String?, val updatedAt: String?)

  data class AccountUpdaterScheduleWithResultListMatch(val account_id: String?, val schedule_id: String?)

  data class AccountUpdaterSubscriptionWithResult(val account_updater_pan_updates: List<Any?>?, val createdAt: String?, val enabled: Boolean?, val id: String?, val periodDate: String?, val periodId: String?, val records: List<Any?>?, val responseFormat: String?, val templateRef: String?, val updatedAt: String?)

  data class AccountUpdaterSubscriptionWithResultCreateData(val account_id: String?, val subscription_id: String?, val account_updater_pan_updates: List<Any?>?)

  data class AccountUpdaterUpdate(val accountUpdaterScheduleRecordId: String?, val format: String?, val id: String?, val newExpiry: String?, val newToken: String?, val oldExpiry: String?, val oldToken: String?, val recurringSchedules: List<Any?>?, val status: String?, val updateId: String?, val updatedAt: String?)

  data class AccountUpdaterUpdateListMatch(val account_id: String?, val update_id: String?)

  data class ApiKey(val accounts: List<Any?>?, val enabled: Boolean?, val expiresAt: String?, val expiresIn: String?, val id: String?, val label: String?, val methods: List<Any?>?, val scopes: List<Any?>?, val secret: String?)

  data class ApiKeyLoadMatch(val account_id: String?, val id: String?)

  data class ApiKeyListMatch(val account_id: String?, val limit: Long?, val page: Long?, val query: String?)

  data class ApiKeyCreateData(val account_id: String?, val accounts: List<Any?>?, val enabled: Boolean?, val expiresAt: String?, val expiresIn: String?, val label: String?, val methods: List<Any?>?, val scopes: List<Any?>?)

  data class ApiKeyUpdateData(val account_id: String?, val id: String?, val accounts: List<Any?>?, val enabled: Boolean?, val expiresAt: String?, val expiresIn: String?, val label: String?, val methods: List<Any?>?, val scopes: List<Any?>?)

  data class ApiKeyRemoveMatch(val account_id: String?, val id: String?)

  data class ApiKeyScope(val category: String?, val description: String?, val enabled: Boolean?, val level: Long?, val scope: String?)

  data class ApiKeyScopeListMatch(val category: String?, val description: String?, val enabled: Boolean?, val level: Long?, val scope: String?)

  data class ApplePayMerchantDetail(val domains: List<Any?>?, val merchantUrl: String?, val partnerMerchantName: String?, val payconexAccountId: String?)

  data class ApplePayMerchantDetailLoadMatch(val account_id: Long?)

  data class ApplePayMerchantDetailCreateData(val account_id: Long?, val domains: List<Any?>?, val merchantUrl: String?)

  data class ApplePaySession(val displayName: String?, val display_name: String?, val domainName: String?, val epochTimestamp: Long?, val expiresAt: Long?, val merchantIdentifier: String?, val merchantSessionIdentifier: String?, val nonce: Long?, val operationalAnalyticsIdentifier: String?, val referrer: String?, val retries: Long?, val signature: String?)

  data class ApplePaySessionCreateData(val account_id: Long?, val display_name: String?, val referrer: String?)

  data class DynamicDescriptor(val city: String?, val descriptor: String?, val id: String?, val name: String?, val state: String?)

  data class DynamicDescriptorLoadMatch(val account_id: String?, val id: String?)

  data class DynamicDescriptorListMatch(val account_id: String?, val limit: Long?, val page: Long?, val query: String?)

  data class DynamicDescriptorCreateData(val account_id: String?, val city: String?, val descriptor: String?, val name: String?, val state: String?)

  data class DynamicDescriptorUpdateData(val account_id: String?, val id: String?, val city: String?, val descriptor: String?, val name: String?, val state: String?)

  data class DynamicDescriptorRemoveMatch(val account_id: String?, val id: String?)

  data class Iframe(val achSettings: Map<String, Any?>?, val allowedParentDomains: List<Any?>?, val allowedPaymentMethods: List<Any?>?, val cardSettings: Map<String, Any?>?, val clickToPaySettings: Map<String, Any?>?, val currency: String?, val id: String?, val label: String?, val language: String?, val timeout: Double?)

  data class IframeLoadMatch(val account_id: String?, val iframe_id: String?)

  data class IframeListMatch(val account_id: String?)

  data class IframeCreateData(val account_id: String?, val achSettings: Map<String, Any?>?, val allowedParentDomains: List<Any?>?, val allowedPaymentMethods: List<Any?>?, val cardSettings: Map<String, Any?>?, val clickToPaySettings: Map<String, Any?>?, val currency: String?, val label: String?, val language: String?, val timeout: Double?)

  data class IframeUpdateData(val account_id: String?, val iframe_id: String?, val achSettings: Map<String, Any?>?, val allowedParentDomains: List<Any?>?, val allowedPaymentMethods: List<Any?>?, val cardSettings: Map<String, Any?>?, val clickToPaySettings: Map<String, Any?>?, val currency: String?, val label: String?, val language: String?, val timeout: Double?)

  data class IframeRemoveMatch(val account_id: String?, val iframe_id: String?)

  data class IframeInstance(val amount: String?, val currency: String?, val customer: Map<String, Any?>?, val id: String?, val initializeTransaction: Boolean?, val label: String?, val language: String?, val reference: String?, val timeout: Double?, val tokens: List<Any?>?)

  data class IframeInstanceLoadMatch(val account_id: String?, val id: String?, val payment_iframe_id: String?)

  data class IframeInstanceCreateData(val account_id: String?, val payment_iframe_id: String?, val amount: String?, val currency: String?, val customer: Map<String, Any?>?, val initializeTransaction: Boolean?, val label: String?, val language: String?, val reference: String?, val timeout: Double?, val tokens: List<Any?>?)

  class N3D

  data class N3DLoadMatch(val account_id: String?, val resource_id: String?)

  data class Record(val id: String?)

  data class RecordRemoveMatch(val account_id: String?, val id: String?, val subscription_id: String?)

  data class Subscription(val createdAt: String?, val enabled: Boolean?, val id: String?, val periodDate: String?, val periodId: String?, val records: List<Any?>?, val responseFormat: String?, val templateRef: String?, val updatedAt: String?)

  data class SubscriptionLoadMatch(val account_id: String?, val id: String?)

  data class SubscriptionUpdateData(val account_id: String?, val id: String?, val enabled: Boolean?, val periodDate: String?, val periodId: String?, val responseFormat: String?)

  data class SubscriptionRemoveMatch(val account_id: String?, val id: String?)

  data class ThreeDSecureBrowserAuthenticate(val browser: Map<String, Any?>?, val card: Map<String, Any?>?, val challenge: Map<String, Any?>?, val customer: Any?, val purchase: Map<String, Any?>?, val serverTransactionID: String?, val shipping: Map<String, Any?>?, val status: String?, val threeDSecureChallengeIndicator: String?, val threeDSecureId: String?, val trace: Map<String, Any?>?)

  data class ThreeDSecureBrowserAuthenticateCreateData(val account_id: String?, val resource_id: String?, val browser: Map<String, Any?>?, val card: Map<String, Any?>?, val customer: Any?, val purchase: Map<String, Any?>?, val shipping: Map<String, Any?>?, val threeDSecureChallengeIndicator: String?, val trace: Map<String, Any?>?)

  data class ThreeDSecureBrowserInit(val acsResultUrl: Any?, val acsUrl: Any?, val cvv: String?, val expiry: String?, val pan: String?, val paymentDetailsReference: String?, val serverTransactionID: String?, val status: String?, val threeDSecureData: String?, val threeDSecureId: String?)

  data class ThreeDSecureBrowserInitCreateData(val account_id: String?, val cvv: String?, val expiry: String?, val pan: String?)

  data class TransactionDetail(val amounts: Map<String, Any?>?, val auth: Map<String, Any?>?, val card: Map<String, Any?>?, val customer: Map<String, Any?>?, val description: String?, val id: String?, val items: List<Any?>?, val level2: Map<String, Any?>?, val level3: Map<String, Any?>?, val overrides: Map<String, Any?>?, val shippingAddress: Map<String, Any?>?, val status: String?, val timestamp: String?, val trace: Map<String, Any?>?)

  data class TransactionDetailLoadMatch(val account_id: String?, val transaction_id: String?)

  data class TransactionDetailUpdateData(val account_id: String?, val transaction_id: String?, val customer: Map<String, Any?>?, val description: String?, val items: List<Any?>?, val level3: Map<String, Any?>?, val overrides: Map<String, Any?>?, val shippingAddress: Map<String, Any?>?)

  data class TransactionMeta(val customer: Map<String, Any?>?, val description: String?, val items: List<Any?>?, val level2: Map<String, Any?>?, val level3: Map<String, Any?>?, val shippingAddress: Map<String, Any?>?, val trace: Map<String, Any?>?)

  data class TransactionMetaCreateData(val account_id: String?, val customer: Map<String, Any?>?, val description: String?, val items: List<Any?>?, val level2: Map<String, Any?>?, val level3: Map<String, Any?>?, val shippingAddress: Map<String, Any?>?, val trace: Map<String, Any?>?)

  data class Webhook(val event: String?, val id: String?, val url: String?)

  data class WebhookLoadMatch(val account_id: String?, val id: String?)

  data class WebhookListMatch(val account_id: String?)

  data class WebhookCreateData(val account_id: String?, val event: String?, val url: String?)

  data class WebhookUpdateData(val account_id: String?, val id: String?, val event: String?, val url: String?)

  data class WebhookRemoveMatch(val account_id: String?, val id: String?)

}
