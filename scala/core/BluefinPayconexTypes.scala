package voxgig.bluefinpayconexsdk.core

// Typed reference models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels (source of truth: @voxgig/apidef VALID_CANON). Do
// not edit by hand.
//
// These case classes are documentation/DX reference shapes ONLY. The SDK ops
// take and return the loose object model (java.util.Map[String, Object] /
// Object) at runtime, so these types are not wired into the op signatures —
// use them to describe a payload before converting it to a map. Every
// component is a boxed (nullable) type, so an optional (req:false) key needs
// no distinct rendering.

object BluefinPayconexTypes {

  final case class AccountUpdater()

  final case class AccountUpdaterRemoveMatch(account_id: String, record_id: String, subscription_id: String)

  final case class AccountUpdaterSchedule(enabled: java.lang.Boolean, periodDate: String, periodId: String, responseFormat: String, tokens: java.util.List[Object])

  final case class AccountUpdaterScheduleCreateData(account_id: String, enabled: java.lang.Boolean, periodDate: String, periodId: String, responseFormat: String, tokens: java.util.List[Object])

  final case class AccountUpdaterScheduleWithResult(cards: java.util.List[Object], createdAt: String, enabled: java.lang.Boolean, expiry: String, id: String, mostRecentUpdate: java.util.Map[String, Object], periodDate: String, periodId: String, responseFormat: String, token: String, tokens: java.util.List[Object], updatedAt: String)

  final case class AccountUpdaterScheduleWithResultListMatch(account_id: String, schedule_id: String)

  final case class AccountUpdaterScheduleWithResultCreateData(account_id: String, cards: java.util.List[Object], createdAt: String, enabled: java.lang.Boolean, expiry: String, id: String, mostRecentUpdate: java.util.Map[String, Object], periodDate: String, periodId: String, responseFormat: String, token: String, tokens: java.util.List[Object], updatedAt: String)

  final case class AccountUpdaterSubscriptionWithResult(account_updater_pan_updates: java.util.List[Object], account_updater_shieldconex_updates: java.util.List[Object], account_updater_token_updates: java.util.List[Object], createdAt: String, enabled: java.lang.Boolean, id: String, periodDate: String, periodId: String, records: java.util.List[Object], responseFormat: String, templateRef: String, updatedAt: String)

  final case class AccountUpdaterSubscriptionWithResultLoadMatch(account_id: String, subscription_id: String)

  final case class AccountUpdaterSubscriptionWithResultCreateData(account_id: String, subscription_id: String, account_updater_pan_updates: java.util.List[Object], account_updater_shieldconex_updates: java.util.List[Object], account_updater_token_updates: java.util.List[Object], createdAt: String, enabled: java.lang.Boolean, id: String, periodDate: String, periodId: String, records: java.util.List[Object], responseFormat: String, templateRef: String, updatedAt: String)

  final case class AccountUpdaterSubscriptionWithResultUpdateData(account_id: String, subscription_id: String, account_updater_pan_updates: java.util.List[Object], account_updater_shieldconex_updates: java.util.List[Object], account_updater_token_updates: java.util.List[Object], createdAt: String, enabled: java.lang.Boolean, id: String, periodDate: String, periodId: String, records: java.util.List[Object], responseFormat: String, templateRef: String, updatedAt: String)

  final case class AccountUpdaterUpdate(accountUpdaterScheduleRecordId: String, format: String, id: String, newExpiry: String, newToken: String, oldExpiry: String, oldToken: String, recurringSchedules: java.util.List[Object], status: String, updateId: String, updatedAt: String)

  final case class AccountUpdaterUpdateLoadMatch(account_id: String, id: String)

  final case class ApiKey(accounts: java.util.List[Object], enabled: java.lang.Boolean, expiresAt: String, expiresIn: String, id: String, label: String, methods: java.util.List[Object], scopes: java.util.List[Object], secret: String)

  final case class ApiKeyLoadMatch(account_id: String, id: String)

  final case class ApiKeyListMatch(account_id: String, limit: java.lang.Long, page: java.lang.Long, query: String)

  final case class ApiKeyCreateData(account_id: String, accounts: java.util.List[Object], enabled: java.lang.Boolean, expiresAt: String, expiresIn: String, id: String, label: String, methods: java.util.List[Object], scopes: java.util.List[Object], secret: String)

  final case class ApiKeyUpdateData(account_id: String, id: String, accounts: java.util.List[Object], enabled: java.lang.Boolean, expiresAt: String, expiresIn: String, label: String, methods: java.util.List[Object], scopes: java.util.List[Object], secret: String)

  final case class ApiKeyRemoveMatch(account_id: String, id: String)

  final case class ApplePayMerchantDetail(domains: java.util.List[Object], merchantUrl: String, partnerMerchantName: String, payconexAccountId: String)

  final case class ApplePayMerchantDetailListMatch(account_id: java.lang.Long)

  final case class ApplePayMerchantDetailCreateData(account_id: java.lang.Long, domains: java.util.List[Object], merchantUrl: String, partnerMerchantName: String, payconexAccountId: String)

  final case class ApplePaySession(displayName: String, display_name: String, domainName: String, epochTimestamp: java.lang.Long, expiresAt: java.lang.Long, merchantIdentifier: String, merchantSessionIdentifier: String, nonce: java.lang.Long, operationalAnalyticsIdentifier: String, referrer: String, retries: java.lang.Long, signature: String)

  final case class ApplePaySessionCreateData(account_id: java.lang.Long, displayName: String, display_name: String, domainName: String, epochTimestamp: java.lang.Long, expiresAt: java.lang.Long, merchantIdentifier: String, merchantSessionIdentifier: String, nonce: java.lang.Long, operationalAnalyticsIdentifier: String, referrer: String, retries: java.lang.Long, signature: String)

  final case class DynamicDescriptor(city: String, descriptor: String, id: String, name: String, state: String)

  final case class DynamicDescriptorLoadMatch(account_id: String, id: String)

  final case class DynamicDescriptorListMatch(account_id: String, limit: java.lang.Long, page: java.lang.Long, query: String)

  final case class DynamicDescriptorCreateData(account_id: String, city: String, descriptor: String, id: String, name: String, state: String)

  final case class DynamicDescriptorUpdateData(account_id: String, id: String, city: String, descriptor: String, name: String, state: String)

  final case class DynamicDescriptorRemoveMatch(account_id: String, id: String)

  final case class IFrameCreateInstance(amount: String, currency: String, customer: java.util.Map[String, Object], initializeTransaction: java.lang.Boolean, label: String, language: String, reference: String, timeout: java.lang.Double, tokens: java.util.List[Object])

  final case class IFrameCreateInstanceCreateData(account_id: String, payment_iframe_id: String, amount: String, currency: String, customer: java.util.Map[String, Object], initializeTransaction: java.lang.Boolean, label: String, language: String, reference: String, timeout: java.lang.Double, tokens: java.util.List[Object])

  final case class IFrameInstance(id: String)

  final case class IFrameInstanceLoadMatch(account_id: String, id: String, payment_iframe_id: String)

  final case class Iframe(achSettings: java.util.Map[String, Object], allowedParentDomains: java.util.List[Object], allowedPaymentMethods: java.util.List[Object], cardSettings: java.util.Map[String, Object], clickToPaySettings: java.util.Map[String, Object], currency: String, id: String, label: String, language: String, timeout: java.lang.Double)

  final case class IframeLoadMatch(account_id: String, iframe_id: String)

  final case class IframeListMatch(account_id: String)

  final case class IframeCreateData(account_id: String, achSettings: java.util.Map[String, Object], allowedParentDomains: java.util.List[Object], allowedPaymentMethods: java.util.List[Object], cardSettings: java.util.Map[String, Object], clickToPaySettings: java.util.Map[String, Object], currency: String, id: String, label: String, language: String, timeout: java.lang.Double)

  final case class IframeUpdateData(account_id: String, iframe_id: String, achSettings: java.util.Map[String, Object], allowedParentDomains: java.util.List[Object], allowedPaymentMethods: java.util.List[Object], cardSettings: java.util.Map[String, Object], clickToPaySettings: java.util.Map[String, Object], currency: String, id: String, label: String, language: String, timeout: java.lang.Double)

  final case class Init(customer: java.util.Map[String, Object], description: String, items: java.util.List[Object], level2: java.util.Map[String, Object], level3: java.util.Map[String, Object], shippingAddress: java.util.Map[String, Object], trace: java.util.Map[String, Object])

  final case class InitCreateData(account_id: String, customer: java.util.Map[String, Object], description: String, items: java.util.List[Object], level2: java.util.Map[String, Object], level3: java.util.Map[String, Object], shippingAddress: java.util.Map[String, Object], trace: java.util.Map[String, Object])

  final case class ListApiKeyScopesEntry(category: String, description: String, enabled: java.lang.Boolean, level: java.lang.Long, scope: String)

  final case class ListApiKeyScopesEntryListMatch(category: String, description: String, enabled: java.lang.Boolean, level: java.lang.Long, scope: String)

  final case class PaymentIframe(id: String)

  final case class PaymentIframeRemoveMatch(account_id: String, id: String)

  final case class ThreeDSecureAuth(browser: java.util.Map[String, Object], card: java.util.Map[String, Object], challenge: java.util.Map[String, Object], customer: java.util.Map[String, Object], purchase: java.util.Map[String, Object], serverTransactionID: String, shipping: java.util.Map[String, Object], status: String, threeDSecureChallengeIndicator: String, threeDSecureId: String, trace: java.util.Map[String, Object])

  final case class ThreeDSecureAuthCreateData(account_id: String, resource_id: String, browser: java.util.Map[String, Object], card: java.util.Map[String, Object], challenge: java.util.Map[String, Object], customer: java.util.Map[String, Object], purchase: java.util.Map[String, Object], serverTransactionID: String, shipping: java.util.Map[String, Object], status: String, threeDSecureChallengeIndicator: String, threeDSecureId: String, trace: java.util.Map[String, Object])

  final case class ThreeDSecureBrowserInit(acsResultUrl: String, acsUrl: String, cvv: String, expiry: String, pan: String, paymentDetailsReference: String, serverTransactionID: String, status: String, threeDSecureData: String, threeDSecureId: String)

  final case class ThreeDSecureBrowserInitCreateData(account_id: String, acsResultUrl: String, acsUrl: String, cvv: String, expiry: String, pan: String, paymentDetailsReference: String, serverTransactionID: String, status: String, threeDSecureData: String, threeDSecureId: String)

  final case class ThreeDSecureStatus(error: java.util.Map[String, Object], info: java.util.Map[String, Object], serverTransactionID: String, status: String, threeDSecure: java.util.Map[String, Object], threeDSecureId: String)

  final case class ThreeDSecureStatusLoadMatch(account_id: String, resource_id: String)

  final case class TransactionDetail(amounts: java.util.Map[String, Object], auth: java.util.Map[String, Object], card: java.util.Map[String, Object], customer: java.util.Map[String, Object], description: String, id: String, items: java.util.List[Object], level2: java.util.Map[String, Object], level3: java.util.Map[String, Object], overrides: java.util.Map[String, Object], shippingAddress: java.util.Map[String, Object], status: String, timestamp: String, trace: java.util.Map[String, Object])

  final case class TransactionDetailLoadMatch(account_id: String, transaction_id: String)

  final case class TransactionDetailUpdateData(account_id: String, transaction_id: String, amounts: java.util.Map[String, Object], auth: java.util.Map[String, Object], card: java.util.Map[String, Object], customer: java.util.Map[String, Object], description: String, id: String, items: java.util.List[Object], level2: java.util.Map[String, Object], level3: java.util.Map[String, Object], overrides: java.util.Map[String, Object], shippingAddress: java.util.Map[String, Object], status: String, timestamp: String, trace: java.util.Map[String, Object])

  final case class Webhook(event: String, id: String, url: String)

  final case class WebhookLoadMatch(account_id: String, id: String)

  final case class WebhookListMatch(account_id: String)

  final case class WebhookCreateData(account_id: String, event: String, id: String, url: String)

  final case class WebhookUpdateData(account_id: String, id: String, event: String, url: String)

  final case class WebhookRemoveMatch(account_id: String, id: String)

}
