// Typed models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types are mapped
// from the canonical type sentinels. Do not edit by hand.
//
// These are DOCUMENTARY: the SDK runtime is dynamic (ops take/return the
// `Value` enum), so nothing consumes these structs yet — they mirror the
// entity/op shapes for reference and IDE support.
#![allow(dead_code, non_snake_case, unused_imports)]

use crate::utility::voxgigstruct::Value;

/// Account is the typed data model for the account entity.
#[derive(Debug, Clone)]
pub struct Account {
    pub id: Option<String>,
}

/// AccountCreateData is the typed request payload for Account.create.
#[derive(Debug, Clone)]
pub struct AccountCreateData {
    pub id: String,
    pub cards: Option<Value>,
    pub enabled: Option<Value>,
    pub perioddate: Option<Value>,
    pub periodid: Option<Value>,
    pub responseformat: Option<Value>,
    pub tokens: Option<Value>,
}

/// AccountUpdaterScheduleWithResult is the typed data model for the account_updater_schedule_with_result entity.
#[derive(Debug, Clone)]
pub struct AccountUpdaterScheduleWithResult {
    pub createdat: String,
    pub enabled: bool,
    pub expiry: Option<String>,
    pub id: String,
    pub mostrecentupdate: Option<std::collections::HashMap<String, Value>>,
    pub token: String,
    pub type_: String,
    pub updatedat: String,
}

/// AccountUpdaterScheduleWithResultListMatch is the typed request payload for AccountUpdaterScheduleWithResult.list.
#[derive(Debug, Clone)]
pub struct AccountUpdaterScheduleWithResultListMatch {
    pub account_id: String,
    pub schedule_id: String,
}

/// AccountUpdaterSubscriptionWithResult is the typed data model for the account_updater_subscription_with_result entity.
#[derive(Debug, Clone)]
pub struct AccountUpdaterSubscriptionWithResult {
    pub account_updater_pan_updates: Option<Vec<Value>>,
    pub createdat: Option<String>,
    pub enabled: Option<bool>,
    pub id: Option<String>,
    pub perioddate: Option<String>,
    pub periodid: Option<String>,
    pub records: Option<Vec<Value>>,
    pub responseformat: Option<String>,
    pub templateref: Option<String>,
    pub updatedat: Option<String>,
}

/// AccountUpdaterSubscriptionWithResultCreateData is the typed request payload for AccountUpdaterSubscriptionWithResult.create.
#[derive(Debug, Clone)]
pub struct AccountUpdaterSubscriptionWithResultCreateData {
    pub account_id: String,
    pub subscription_id: String,
    pub account_updater_pan_updates: Option<Vec<Value>>,
}

/// AccountUpdaterUpdate is the typed data model for the account_updater_update entity.
#[derive(Debug, Clone)]
pub struct AccountUpdaterUpdate {
    pub accountupdaterschedulerecordid: Option<String>,
    pub format: Option<String>,
    pub id: Option<String>,
    pub newexpiry: Option<String>,
    pub newtoken: Option<String>,
    pub oldexpiry: Option<String>,
    pub oldtoken: Option<String>,
    pub recurringschedules: Option<Vec<Value>>,
    pub status: Option<String>,
    pub updateid: Option<String>,
    pub updatedat: Option<String>,
}

/// AccountUpdaterUpdateListMatch is the typed request payload for AccountUpdaterUpdate.list.
#[derive(Debug, Clone)]
pub struct AccountUpdaterUpdateListMatch {
    pub account_id: String,
    pub update_id: String,
}

/// ApiKey is the typed data model for the api_key entity.
#[derive(Debug, Clone)]
pub struct ApiKey {
    pub accounts: Option<Vec<Value>>,
    pub enabled: Option<bool>,
    pub expiresat: Option<String>,
    pub expiresin: Option<String>,
    pub id: Option<String>,
    pub label: Option<String>,
    pub methods: Option<Vec<Value>>,
    pub scopes: Option<Vec<Value>>,
    pub secret: Option<String>,
}

/// ApiKeyLoadMatch is the typed request payload for ApiKey.load.
#[derive(Debug, Clone)]
pub struct ApiKeyLoadMatch {
    pub account_id: String,
    pub id: String,
}

/// ApiKeyListMatch is the typed request payload for ApiKey.list.
#[derive(Debug, Clone)]
pub struct ApiKeyListMatch {
    pub account_id: String,
    pub limit: Option<i64>,
    pub page: Option<i64>,
    pub query: Option<String>,
}

/// ApiKeyCreateData is the typed request payload for ApiKey.create.
#[derive(Debug, Clone)]
pub struct ApiKeyCreateData {
    pub account_id: String,
    pub accounts: Option<Vec<Value>>,
    pub enabled: Option<bool>,
    pub expiresat: Option<String>,
    pub expiresin: Option<String>,
    pub label: String,
    pub methods: Option<Vec<Value>>,
    pub scopes: Vec<Value>,
}

/// ApiKeyUpdateData is the typed request payload for ApiKey.update.
#[derive(Debug, Clone)]
pub struct ApiKeyUpdateData {
    pub account_id: String,
    pub id: String,
    pub accounts: Option<Vec<Value>>,
    pub enabled: Option<bool>,
    pub expiresat: Option<String>,
    pub expiresin: Option<String>,
    pub label: Option<String>,
    pub methods: Option<Vec<Value>>,
    pub scopes: Option<Vec<Value>>,
}

/// ApiKeyRemoveMatch is the typed request payload for ApiKey.remove.
#[derive(Debug, Clone)]
pub struct ApiKeyRemoveMatch {
    pub account_id: String,
    pub id: String,
}

/// ApiKeyScope is the typed data model for the api_key_scope entity.
#[derive(Debug, Clone)]
pub struct ApiKeyScope {
    pub category: Option<String>,
    pub description: Option<String>,
    pub enabled: Option<bool>,
    pub level: Option<i64>,
    pub scope: Option<String>,
}

/// ApiKeyScopeListMatch is the typed request payload for ApiKeyScope.list.
#[derive(Debug, Clone)]
pub struct ApiKeyScopeListMatch {
    pub category: Option<String>,
    pub description: Option<String>,
    pub enabled: Option<bool>,
    pub level: Option<i64>,
    pub scope: Option<String>,
}

/// ApplePayMerchantDetail is the typed data model for the apple_pay_merchant_detail entity.
#[derive(Debug, Clone)]
pub struct ApplePayMerchantDetail {
    pub domains: Vec<Value>,
    pub merchanturl: String,
    pub partnermerchantname: Option<String>,
    pub payconexaccountid: String,
}

/// ApplePayMerchantDetailLoadMatch is the typed request payload for ApplePayMerchantDetail.load.
#[derive(Debug, Clone)]
pub struct ApplePayMerchantDetailLoadMatch {
    pub account_id: i64,
}

/// ApplePayMerchantDetailCreateData is the typed request payload for ApplePayMerchantDetail.create.
#[derive(Debug, Clone)]
pub struct ApplePayMerchantDetailCreateData {
    pub account_id: i64,
    pub domains: Vec<Value>,
    pub merchanturl: Option<String>,
}

/// ApplePaySession is the typed data model for the apple_pay_session entity.
#[derive(Debug, Clone)]
pub struct ApplePaySession {
    pub displayname: Option<String>,
    pub display_name: Option<String>,
    pub domainname: Option<String>,
    pub epochtimestamp: Option<i64>,
    pub expiresat: Option<i64>,
    pub merchantidentifier: Option<String>,
    pub merchantsessionidentifier: Option<String>,
    pub nonce: Option<i64>,
    pub operationalanalyticsidentifier: Option<String>,
    pub referrer: String,
    pub retries: Option<i64>,
    pub signature: Option<String>,
}

/// ApplePaySessionCreateData is the typed request payload for ApplePaySession.create.
#[derive(Debug, Clone)]
pub struct ApplePaySessionCreateData {
    pub account_id: i64,
    pub display_name: Option<String>,
    pub referrer: String,
}

/// DynamicDescriptor is the typed data model for the dynamic_descriptor entity.
#[derive(Debug, Clone)]
pub struct DynamicDescriptor {
    pub city: Option<String>,
    pub descriptor: Option<String>,
    pub id: Option<String>,
    pub name: Option<String>,
    pub state: Option<String>,
}

/// DynamicDescriptorLoadMatch is the typed request payload for DynamicDescriptor.load.
#[derive(Debug, Clone)]
pub struct DynamicDescriptorLoadMatch {
    pub account_id: String,
    pub id: String,
}

/// DynamicDescriptorListMatch is the typed request payload for DynamicDescriptor.list.
#[derive(Debug, Clone)]
pub struct DynamicDescriptorListMatch {
    pub account_id: String,
    pub limit: Option<i64>,
    pub page: Option<i64>,
    pub query: Option<String>,
}

/// DynamicDescriptorCreateData is the typed request payload for DynamicDescriptor.create.
#[derive(Debug, Clone)]
pub struct DynamicDescriptorCreateData {
    pub account_id: String,
    pub city: String,
    pub descriptor: String,
    pub name: String,
    pub state: String,
}

/// DynamicDescriptorUpdateData is the typed request payload for DynamicDescriptor.update.
#[derive(Debug, Clone)]
pub struct DynamicDescriptorUpdateData {
    pub account_id: String,
    pub id: String,
    pub city: Option<String>,
    pub descriptor: Option<String>,
    pub name: Option<String>,
    pub state: Option<String>,
}

/// DynamicDescriptorRemoveMatch is the typed request payload for DynamicDescriptor.remove.
#[derive(Debug, Clone)]
pub struct DynamicDescriptorRemoveMatch {
    pub account_id: String,
    pub id: String,
}

/// Iframe is the typed data model for the iframe entity.
#[derive(Debug, Clone)]
pub struct Iframe {
    pub achsettings: Option<std::collections::HashMap<String, Value>>,
    pub allowedparentdomains: Vec<Value>,
    pub allowedpaymentmethods: Vec<Value>,
    pub cardsettings: Option<std::collections::HashMap<String, Value>>,
    pub clicktopaysettings: Option<std::collections::HashMap<String, Value>>,
    pub currency: Option<String>,
    pub id: Option<String>,
    pub label: String,
    pub language: Option<String>,
    pub timeout: Option<f64>,
}

/// IframeLoadMatch is the typed request payload for Iframe.load.
#[derive(Debug, Clone)]
pub struct IframeLoadMatch {
    pub account_id: String,
    pub iframe_id: String,
}

/// IframeListMatch is the typed request payload for Iframe.list.
#[derive(Debug, Clone)]
pub struct IframeListMatch {
    pub account_id: String,
}

/// IframeCreateData is the typed request payload for Iframe.create.
#[derive(Debug, Clone)]
pub struct IframeCreateData {
    pub account_id: String,
    pub achsettings: Option<std::collections::HashMap<String, Value>>,
    pub allowedparentdomains: Vec<Value>,
    pub allowedpaymentmethods: Vec<Value>,
    pub cardsettings: Option<std::collections::HashMap<String, Value>>,
    pub clicktopaysettings: Option<std::collections::HashMap<String, Value>>,
    pub currency: Option<String>,
    pub label: String,
    pub language: Option<String>,
    pub timeout: Option<f64>,
}

/// IframeUpdateData is the typed request payload for Iframe.update.
#[derive(Debug, Clone)]
pub struct IframeUpdateData {
    pub account_id: String,
    pub iframe_id: String,
    pub achsettings: Option<std::collections::HashMap<String, Value>>,
    pub allowedparentdomains: Option<Vec<Value>>,
    pub allowedpaymentmethods: Option<Vec<Value>>,
    pub cardsettings: Option<std::collections::HashMap<String, Value>>,
    pub clicktopaysettings: Option<std::collections::HashMap<String, Value>>,
    pub currency: Option<String>,
    pub label: Option<String>,
    pub language: Option<String>,
    pub timeout: Option<f64>,
}

/// IframeRemoveMatch is the typed request payload for Iframe.remove.
#[derive(Debug, Clone)]
pub struct IframeRemoveMatch {
    pub account_id: String,
    pub iframe_id: String,
}

/// IframeInstance is the typed data model for the iframe_instance entity.
#[derive(Debug, Clone)]
pub struct IframeInstance {
    pub amount: Option<String>,
    pub currency: Option<String>,
    pub customer: Option<std::collections::HashMap<String, Value>>,
    pub id: Option<String>,
    pub initializetransaction: Option<bool>,
    pub label: String,
    pub language: Option<String>,
    pub reference: Option<String>,
    pub timeout: Option<f64>,
    pub tokens: Option<Vec<Value>>,
}

/// IframeInstanceLoadMatch is the typed request payload for IframeInstance.load.
#[derive(Debug, Clone)]
pub struct IframeInstanceLoadMatch {
    pub account_id: String,
    pub id: String,
    pub payment_iframe_id: String,
}

/// IframeInstanceCreateData is the typed request payload for IframeInstance.create.
#[derive(Debug, Clone)]
pub struct IframeInstanceCreateData {
    pub account_id: String,
    pub payment_iframe_id: String,
    pub amount: Option<String>,
    pub currency: Option<String>,
    pub customer: Option<std::collections::HashMap<String, Value>>,
    pub initializetransaction: Option<bool>,
    pub label: String,
    pub language: Option<String>,
    pub reference: Option<String>,
    pub timeout: Option<f64>,
    pub tokens: Option<Vec<Value>>,
}

/// N3D is the typed data model for the n3_d entity.
#[derive(Debug, Clone)]
pub struct N3D {
}

/// N3DLoadMatch is the typed request payload for N3D.load.
#[derive(Debug, Clone)]
pub struct N3DLoadMatch {
    pub account_id: String,
    pub resource_id: String,
}

/// Record is the typed data model for the record entity.
#[derive(Debug, Clone)]
pub struct Record {
    pub id: Option<String>,
}

/// RecordRemoveMatch is the typed request payload for Record.remove.
#[derive(Debug, Clone)]
pub struct RecordRemoveMatch {
    pub account_id: String,
    pub id: String,
    pub subscription_id: String,
}

/// Subscription is the typed data model for the subscription entity.
#[derive(Debug, Clone)]
pub struct Subscription {
    pub createdat: Option<String>,
    pub enabled: Option<bool>,
    pub id: Option<String>,
    pub perioddate: Option<String>,
    pub periodid: Option<String>,
    pub records: Option<Vec<Value>>,
    pub responseformat: Option<String>,
    pub templateref: Option<String>,
    pub updatedat: Option<String>,
}

/// SubscriptionLoadMatch is the typed request payload for Subscription.load.
#[derive(Debug, Clone)]
pub struct SubscriptionLoadMatch {
    pub account_id: String,
    pub id: String,
}

/// SubscriptionUpdateData is the typed request payload for Subscription.update.
#[derive(Debug, Clone)]
pub struct SubscriptionUpdateData {
    pub account_id: String,
    pub id: String,
    pub enabled: Option<bool>,
    pub perioddate: Option<String>,
    pub periodid: Option<String>,
    pub responseformat: Option<String>,
}

/// SubscriptionRemoveMatch is the typed request payload for Subscription.remove.
#[derive(Debug, Clone)]
pub struct SubscriptionRemoveMatch {
    pub account_id: String,
    pub id: String,
}

/// ThreeDSecureBrowserAuthenticate is the typed data model for the three_d_secure_browser_authenticate entity.
#[derive(Debug, Clone)]
pub struct ThreeDSecureBrowserAuthenticate {
    pub browser: Option<std::collections::HashMap<String, Value>>,
    pub card: Option<std::collections::HashMap<String, Value>>,
    pub challenge: Option<std::collections::HashMap<String, Value>>,
    pub customer: Option<Value>,
    pub purchase: Option<std::collections::HashMap<String, Value>>,
    pub servertransactionid: Option<String>,
    pub shipping: Option<std::collections::HashMap<String, Value>>,
    pub status: Option<String>,
    pub threedsecurechallengeindicator: Option<String>,
    pub threedsecureid: Option<String>,
    pub trace: Option<std::collections::HashMap<String, Value>>,
}

/// ThreeDSecureBrowserAuthenticateCreateData is the typed request payload for ThreeDSecureBrowserAuthenticate.create.
#[derive(Debug, Clone)]
pub struct ThreeDSecureBrowserAuthenticateCreateData {
    pub account_id: String,
    pub resource_id: String,
    pub browser: Option<std::collections::HashMap<String, Value>>,
    pub card: Option<std::collections::HashMap<String, Value>>,
    pub customer: Option<Value>,
    pub purchase: Option<std::collections::HashMap<String, Value>>,
    pub shipping: Option<std::collections::HashMap<String, Value>>,
    pub threedsecurechallengeindicator: Option<String>,
    pub trace: Option<std::collections::HashMap<String, Value>>,
}

/// ThreeDSecureBrowserInit is the typed data model for the three_d_secure_browser_init entity.
#[derive(Debug, Clone)]
pub struct ThreeDSecureBrowserInit {
    pub acsresulturl: Option<Value>,
    pub acsurl: Option<Value>,
    pub cvv: Option<String>,
    pub expiry: String,
    pub pan: String,
    pub paymentdetailsreference: Option<String>,
    pub servertransactionid: Option<String>,
    pub status: Option<String>,
    pub threedsecuredata: Option<String>,
    pub threedsecureid: Option<String>,
}

/// ThreeDSecureBrowserInitCreateData is the typed request payload for ThreeDSecureBrowserInit.create.
#[derive(Debug, Clone)]
pub struct ThreeDSecureBrowserInitCreateData {
    pub account_id: String,
    pub cvv: Option<String>,
    pub expiry: String,
    pub pan: String,
}

/// TransactionDetail is the typed data model for the transaction_detail entity.
#[derive(Debug, Clone)]
pub struct TransactionDetail {
    pub amounts: Option<std::collections::HashMap<String, Value>>,
    pub auth: Option<std::collections::HashMap<String, Value>>,
    pub card: Option<std::collections::HashMap<String, Value>>,
    pub customer: Option<std::collections::HashMap<String, Value>>,
    pub description: Option<String>,
    pub id: Option<String>,
    pub items: Option<Vec<Value>>,
    pub level2: Option<std::collections::HashMap<String, Value>>,
    pub level3: Option<std::collections::HashMap<String, Value>>,
    pub overrides: Option<std::collections::HashMap<String, Value>>,
    pub shippingaddress: Option<std::collections::HashMap<String, Value>>,
    pub status: String,
    pub timestamp: Option<String>,
    pub trace: Option<std::collections::HashMap<String, Value>>,
}

/// TransactionDetailLoadMatch is the typed request payload for TransactionDetail.load.
#[derive(Debug, Clone)]
pub struct TransactionDetailLoadMatch {
    pub account_id: String,
    pub transaction_id: String,
}

/// TransactionDetailUpdateData is the typed request payload for TransactionDetail.update.
#[derive(Debug, Clone)]
pub struct TransactionDetailUpdateData {
    pub account_id: String,
    pub transaction_id: String,
    pub customer: Option<std::collections::HashMap<String, Value>>,
    pub description: Option<String>,
    pub items: Option<Vec<Value>>,
    pub level3: Option<std::collections::HashMap<String, Value>>,
    pub overrides: Option<std::collections::HashMap<String, Value>>,
    pub shippingaddress: Option<std::collections::HashMap<String, Value>>,
}

/// TransactionMeta is the typed data model for the transaction_meta entity.
#[derive(Debug, Clone)]
pub struct TransactionMeta {
    pub customer: Option<std::collections::HashMap<String, Value>>,
    pub description: Option<String>,
    pub items: Option<Vec<Value>>,
    pub level2: Option<std::collections::HashMap<String, Value>>,
    pub level3: Option<std::collections::HashMap<String, Value>>,
    pub shippingaddress: Option<std::collections::HashMap<String, Value>>,
    pub trace: Option<std::collections::HashMap<String, Value>>,
}

/// TransactionMetaCreateData is the typed request payload for TransactionMeta.create.
#[derive(Debug, Clone)]
pub struct TransactionMetaCreateData {
    pub account_id: String,
    pub customer: Option<std::collections::HashMap<String, Value>>,
    pub description: Option<String>,
    pub items: Option<Vec<Value>>,
    pub level2: Option<std::collections::HashMap<String, Value>>,
    pub level3: Option<std::collections::HashMap<String, Value>>,
    pub shippingaddress: Option<std::collections::HashMap<String, Value>>,
    pub trace: Option<std::collections::HashMap<String, Value>>,
}

/// Webhook is the typed data model for the webhook entity.
#[derive(Debug, Clone)]
pub struct Webhook {
    pub event: String,
    pub id: Option<String>,
    pub url: String,
}

/// WebhookLoadMatch is the typed request payload for Webhook.load.
#[derive(Debug, Clone)]
pub struct WebhookLoadMatch {
    pub account_id: String,
    pub id: String,
}

/// WebhookListMatch is the typed request payload for Webhook.list.
#[derive(Debug, Clone)]
pub struct WebhookListMatch {
    pub account_id: String,
}

/// WebhookCreateData is the typed request payload for Webhook.create.
#[derive(Debug, Clone)]
pub struct WebhookCreateData {
    pub account_id: String,
    pub event: String,
    pub url: String,
}

/// WebhookUpdateData is the typed request payload for Webhook.update.
#[derive(Debug, Clone)]
pub struct WebhookUpdateData {
    pub account_id: String,
    pub id: String,
    pub event: Option<String>,
    pub url: Option<String>,
}

/// WebhookRemoveMatch is the typed request payload for Webhook.remove.
#[derive(Debug, Clone)]
pub struct WebhookRemoveMatch {
    pub account_id: String,
    pub id: String,
}

