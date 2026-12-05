// Typed models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types are mapped
// from the canonical type sentinels. Do not edit by hand.
//
// These are DOCUMENTARY: the SDK runtime is dynamic (ops take/return the
// `Value` enum), so nothing consumes these structs yet — they mirror the
// entity/op shapes for reference and IDE support.

import Foundation

/// Account is the typed data model for the account entity.
public struct Account {
  public var id: String?
}

/// AccountCreateData is the typed request payload for Account.create.
public struct AccountCreateData {
  public var id: String
  public var cards: Value?
  public var enabled: Value?
  public var periodDate: Value?
  public var periodId: Value?
  public var responseFormat: Value?
  public var tokens: Value?
}

/// AccountUpdaterScheduleWithResult is the typed data model for the account_updater_schedule_with_result entity.
public struct AccountUpdaterScheduleWithResult {
  public var createdAt: String
  public var enabled: Bool
  public var expiry: String?
  public var id: String
  public var mostRecentUpdate: VMap?
  public var token: String
  public var type: String
  public var updatedAt: String
}

/// AccountUpdaterScheduleWithResultListMatch is the typed request payload for AccountUpdaterScheduleWithResult.list.
public struct AccountUpdaterScheduleWithResultListMatch {
  public var accountId: String
  public var scheduleId: String
}

/// AccountUpdaterSubscriptionWithResult is the typed data model for the account_updater_subscription_with_result entity.
public struct AccountUpdaterSubscriptionWithResult {
  public var accountUpdaterPanUpdates: [Value]?
  public var createdAt: String?
  public var enabled: Bool?
  public var id: String?
  public var periodDate: String?
  public var periodId: String?
  public var records: [Value]?
  public var responseFormat: String?
  public var templateRef: String?
  public var updatedAt: String?
}

/// AccountUpdaterSubscriptionWithResultCreateData is the typed request payload for AccountUpdaterSubscriptionWithResult.create.
public struct AccountUpdaterSubscriptionWithResultCreateData {
  public var accountId: String
  public var subscriptionId: String
  public var accountUpdaterPanUpdates: [Value]?
}

/// AccountUpdaterUpdate is the typed data model for the account_updater_update entity.
public struct AccountUpdaterUpdate {
  public var accountUpdaterScheduleRecordId: String?
  public var format: String?
  public var id: String?
  public var newExpiry: String?
  public var newToken: String?
  public var oldExpiry: String?
  public var oldToken: String?
  public var recurringSchedules: [Value]?
  public var status: String?
  public var updateId: String?
  public var updatedAt: String?
}

/// AccountUpdaterUpdateListMatch is the typed request payload for AccountUpdaterUpdate.list.
public struct AccountUpdaterUpdateListMatch {
  public var accountId: String
  public var updateId: String
}

/// ApiKey is the typed data model for the api_key entity.
public struct ApiKey {
  public var accounts: [Value]?
  public var enabled: Bool?
  public var expiresAt: String?
  public var expiresIn: String?
  public var id: String?
  public var label: String?
  public var methods: [Value]?
  public var scopes: [Value]?
  public var secret: String?
}

/// ApiKeyLoadMatch is the typed request payload for ApiKey.load.
public struct ApiKeyLoadMatch {
  public var accountId: String
  public var id: String
}

/// ApiKeyListMatch is the typed request payload for ApiKey.list.
public struct ApiKeyListMatch {
  public var accountId: String
  public var limit: Int?
  public var page: Int?
  public var query: String?
}

/// ApiKeyCreateData is the typed request payload for ApiKey.create.
public struct ApiKeyCreateData {
  public var accountId: String
  public var accounts: [Value]?
  public var enabled: Bool?
  public var expiresAt: String?
  public var expiresIn: String?
  public var label: String
  public var methods: [Value]?
  public var scopes: [Value]
}

/// ApiKeyUpdateData is the typed request payload for ApiKey.update.
public struct ApiKeyUpdateData {
  public var accountId: String
  public var id: String
  public var accounts: [Value]?
  public var enabled: Bool?
  public var expiresAt: String?
  public var expiresIn: String?
  public var label: String?
  public var methods: [Value]?
  public var scopes: [Value]?
}

/// ApiKeyRemoveMatch is the typed request payload for ApiKey.remove.
public struct ApiKeyRemoveMatch {
  public var accountId: String
  public var id: String
}

/// ApiKeyScope is the typed data model for the api_key_scope entity.
public struct ApiKeyScope {
  public var category: String?
  public var description: String?
  public var enabled: Bool?
  public var level: Int?
  public var scope: String?
}

/// ApiKeyScopeListMatch is the typed request payload for ApiKeyScope.list.
public struct ApiKeyScopeListMatch {
  public var category: String?
  public var description: String?
  public var enabled: Bool?
  public var level: Int?
  public var scope: String?
}

/// ApplePayMerchantDetail is the typed data model for the apple_pay_merchant_detail entity.
public struct ApplePayMerchantDetail {
  public var domains: [Value]
  public var merchantUrl: String
  public var partnerMerchantName: String?
  public var payconexAccountId: String
}

/// ApplePayMerchantDetailLoadMatch is the typed request payload for ApplePayMerchantDetail.load.
public struct ApplePayMerchantDetailLoadMatch {
  public var accountId: Int
}

/// ApplePayMerchantDetailCreateData is the typed request payload for ApplePayMerchantDetail.create.
public struct ApplePayMerchantDetailCreateData {
  public var accountId: Int
  public var domains: [Value]
  public var merchantUrl: String?
}

/// ApplePaySession is the typed data model for the apple_pay_session entity.
public struct ApplePaySession {
  public var displayName: String?
  public var domainName: String?
  public var epochTimestamp: Int?
  public var expiresAt: Int?
  public var merchantIdentifier: String?
  public var merchantSessionIdentifier: String?
  public var nonce: Int?
  public var operationalAnalyticsIdentifier: String?
  public var referrer: String
  public var retries: Int?
  public var signature: String?
}

/// ApplePaySessionCreateData is the typed request payload for ApplePaySession.create.
public struct ApplePaySessionCreateData {
  public var accountId: Int
  public var displayName: String?
  public var referrer: String
}

/// DynamicDescriptor is the typed data model for the dynamic_descriptor entity.
public struct DynamicDescriptor {
  public var city: String?
  public var descriptor: String?
  public var id: String?
  public var name: String?
  public var state: String?
}

/// DynamicDescriptorLoadMatch is the typed request payload for DynamicDescriptor.load.
public struct DynamicDescriptorLoadMatch {
  public var accountId: String
  public var id: String
}

/// DynamicDescriptorListMatch is the typed request payload for DynamicDescriptor.list.
public struct DynamicDescriptorListMatch {
  public var accountId: String
  public var limit: Int?
  public var page: Int?
  public var query: String?
}

/// DynamicDescriptorCreateData is the typed request payload for DynamicDescriptor.create.
public struct DynamicDescriptorCreateData {
  public var accountId: String
  public var city: String
  public var descriptor: String
  public var name: String
  public var state: String
}

/// DynamicDescriptorUpdateData is the typed request payload for DynamicDescriptor.update.
public struct DynamicDescriptorUpdateData {
  public var accountId: String
  public var id: String
  public var city: String?
  public var descriptor: String?
  public var name: String?
  public var state: String?
}

/// DynamicDescriptorRemoveMatch is the typed request payload for DynamicDescriptor.remove.
public struct DynamicDescriptorRemoveMatch {
  public var accountId: String
  public var id: String
}

/// Iframe is the typed data model for the iframe entity.
public struct Iframe {
  public var achSettings: VMap?
  public var allowedParentDomains: [Value]
  public var allowedPaymentMethods: [Value]
  public var cardSettings: VMap?
  public var clickToPaySettings: VMap?
  public var currency: String?
  public var id: String?
  public var label: String
  public var language: String?
  public var timeout: Double?
}

/// IframeLoadMatch is the typed request payload for Iframe.load.
public struct IframeLoadMatch {
  public var accountId: String
  public var iframeId: String
}

/// IframeListMatch is the typed request payload for Iframe.list.
public struct IframeListMatch {
  public var accountId: String
}

/// IframeCreateData is the typed request payload for Iframe.create.
public struct IframeCreateData {
  public var accountId: String
  public var achSettings: VMap?
  public var allowedParentDomains: [Value]
  public var allowedPaymentMethods: [Value]
  public var cardSettings: VMap?
  public var clickToPaySettings: VMap?
  public var currency: String?
  public var label: String
  public var language: String?
  public var timeout: Double?
}

/// IframeUpdateData is the typed request payload for Iframe.update.
public struct IframeUpdateData {
  public var accountId: String
  public var iframeId: String
  public var achSettings: VMap?
  public var allowedParentDomains: [Value]?
  public var allowedPaymentMethods: [Value]?
  public var cardSettings: VMap?
  public var clickToPaySettings: VMap?
  public var currency: String?
  public var label: String?
  public var language: String?
  public var timeout: Double?
}

/// IframeRemoveMatch is the typed request payload for Iframe.remove.
public struct IframeRemoveMatch {
  public var accountId: String
  public var iframeId: String
}

/// IframeInstance is the typed data model for the iframe_instance entity.
public struct IframeInstance {
  public var amount: String?
  public var currency: String?
  public var customer: VMap?
  public var id: String?
  public var initializeTransaction: Bool?
  public var label: String
  public var language: String?
  public var reference: String?
  public var timeout: Double?
  public var tokens: [Value]?
}

/// IframeInstanceLoadMatch is the typed request payload for IframeInstance.load.
public struct IframeInstanceLoadMatch {
  public var accountId: String
  public var id: String
  public var paymentIframeId: String
}

/// IframeInstanceCreateData is the typed request payload for IframeInstance.create.
public struct IframeInstanceCreateData {
  public var accountId: String
  public var paymentIframeId: String
  public var amount: String?
  public var currency: String?
  public var customer: VMap?
  public var initializeTransaction: Bool?
  public var label: String
  public var language: String?
  public var reference: String?
  public var timeout: Double?
  public var tokens: [Value]?
}

/// N3D is the typed data model for the n3_d entity.
public struct N3D {
}

/// N3DLoadMatch is the typed request payload for N3D.load.
public struct N3DLoadMatch {
  public var accountId: String
  public var resourceId: String
}

/// Record is the typed data model for the record entity.
public struct Record {
  public var id: String?
}

/// RecordRemoveMatch is the typed request payload for Record.remove.
public struct RecordRemoveMatch {
  public var accountId: String
  public var id: String
  public var subscriptionId: String
}

/// Subscription is the typed data model for the subscription entity.
public struct Subscription {
  public var createdAt: String?
  public var enabled: Bool?
  public var id: String?
  public var periodDate: String?
  public var periodId: String?
  public var records: [Value]?
  public var responseFormat: String?
  public var templateRef: String?
  public var updatedAt: String?
}

/// SubscriptionLoadMatch is the typed request payload for Subscription.load.
public struct SubscriptionLoadMatch {
  public var accountId: String
  public var id: String
}

/// SubscriptionUpdateData is the typed request payload for Subscription.update.
public struct SubscriptionUpdateData {
  public var accountId: String
  public var id: String
  public var enabled: Bool?
  public var periodDate: String?
  public var periodId: String?
  public var responseFormat: String?
}

/// SubscriptionRemoveMatch is the typed request payload for Subscription.remove.
public struct SubscriptionRemoveMatch {
  public var accountId: String
  public var id: String
}

/// ThreeDSecureBrowserAuthenticate is the typed data model for the three_d_secure_browser_authenticate entity.
public struct ThreeDSecureBrowserAuthenticate {
  public var browser: VMap?
  public var card: VMap?
  public var challenge: VMap?
  public var customer: Value?
  public var purchase: VMap?
  public var serverTransactionId: String?
  public var shipping: VMap?
  public var status: String?
  public var threeDSecureChallengeIndicator: String?
  public var threeDSecureId: String?
  public var trace: VMap?
}

/// ThreeDSecureBrowserAuthenticateCreateData is the typed request payload for ThreeDSecureBrowserAuthenticate.create.
public struct ThreeDSecureBrowserAuthenticateCreateData {
  public var accountId: String
  public var resourceId: String
  public var browser: VMap?
  public var card: VMap?
  public var customer: Value?
  public var purchase: VMap?
  public var shipping: VMap?
  public var threeDSecureChallengeIndicator: String?
  public var trace: VMap?
}

/// ThreeDSecureBrowserInit is the typed data model for the three_d_secure_browser_init entity.
public struct ThreeDSecureBrowserInit {
  public var acsResultUrl: Value?
  public var acsUrl: Value?
  public var cvv: String?
  public var expiry: String
  public var pan: String
  public var paymentDetailsReference: String?
  public var serverTransactionId: String?
  public var status: String?
  public var threeDSecureData: String?
  public var threeDSecureId: String?
}

/// ThreeDSecureBrowserInitCreateData is the typed request payload for ThreeDSecureBrowserInit.create.
public struct ThreeDSecureBrowserInitCreateData {
  public var accountId: String
  public var cvv: String?
  public var expiry: String
  public var pan: String
}

/// TransactionDetail is the typed data model for the transaction_detail entity.
public struct TransactionDetail {
  public var amounts: VMap?
  public var auth: VMap?
  public var card: VMap?
  public var customer: VMap?
  public var description: String?
  public var id: String?
  public var items: [Value]?
  public var level2: VMap?
  public var level3: VMap?
  public var overrides: VMap?
  public var shippingAddress: VMap?
  public var status: String
  public var timestamp: String?
  public var trace: VMap?
}

/// TransactionDetailLoadMatch is the typed request payload for TransactionDetail.load.
public struct TransactionDetailLoadMatch {
  public var accountId: String
  public var transactionId: String
}

/// TransactionDetailUpdateData is the typed request payload for TransactionDetail.update.
public struct TransactionDetailUpdateData {
  public var accountId: String
  public var transactionId: String
  public var customer: VMap?
  public var description: String?
  public var items: [Value]?
  public var level3: VMap?
  public var overrides: VMap?
  public var shippingAddress: VMap?
}

/// TransactionMeta is the typed data model for the transaction_meta entity.
public struct TransactionMeta {
  public var customer: VMap?
  public var description: String?
  public var items: [Value]?
  public var level2: VMap?
  public var level3: VMap?
  public var shippingAddress: VMap?
  public var trace: VMap?
}

/// TransactionMetaCreateData is the typed request payload for TransactionMeta.create.
public struct TransactionMetaCreateData {
  public var accountId: String
  public var customer: VMap?
  public var description: String?
  public var items: [Value]?
  public var level2: VMap?
  public var level3: VMap?
  public var shippingAddress: VMap?
  public var trace: VMap?
}

/// Webhook is the typed data model for the webhook entity.
public struct Webhook {
  public var event: String
  public var id: String?
  public var url: String
}

/// WebhookLoadMatch is the typed request payload for Webhook.load.
public struct WebhookLoadMatch {
  public var accountId: String
  public var id: String
}

/// WebhookListMatch is the typed request payload for Webhook.list.
public struct WebhookListMatch {
  public var accountId: String
}

/// WebhookCreateData is the typed request payload for Webhook.create.
public struct WebhookCreateData {
  public var accountId: String
  public var event: String
  public var url: String
}

/// WebhookUpdateData is the typed request payload for Webhook.update.
public struct WebhookUpdateData {
  public var accountId: String
  public var id: String
  public var event: String?
  public var url: String?
}

/// WebhookRemoveMatch is the typed request payload for Webhook.remove.
public struct WebhookRemoveMatch {
  public var accountId: String
  public var id: String
}

