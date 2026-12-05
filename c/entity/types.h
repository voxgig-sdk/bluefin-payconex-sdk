// Typed models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types are mapped
// from the canonical type sentinels. Do not edit by hand.
//
// These are DOCUMENTARY: the SDK runtime is dynamic (ops take/return
// `voxgig_value*`), so nothing consumes these structs yet — they mirror the
// entity/op shapes for reference and IDE support. This header is standalone
// and is not #included by any generated .c.

#ifndef BLUEFINPAYCONEX_ENTITY_TYPES_H
#define BLUEFINPAYCONEX_ENTITY_TYPES_H

#include "sdk.h"

// Account is the typed data model for the account entity.
typedef struct {
  char*id;  // optional
} Account;

// AccountCreateData is the typed request payload for Account.create.
typedef struct {
  char*id;
  voxgig_value*cards;  // optional
  voxgig_value*enabled;  // optional
  voxgig_value*perioddate;  // optional
  voxgig_value*periodid;  // optional
  voxgig_value*responseformat;  // optional
  voxgig_value*tokens;  // optional
} AccountCreateData;

// AccountUpdaterScheduleWithResult is the typed data model for the account_updater_schedule_with_result entity.
typedef struct {
  char*createdat;
  bool enabled;
  char*expiry;  // optional
  char*id;
  voxgig_value*mostrecentupdate;  // optional
  char*token;
  char*type;
  char*updatedat;
} AccountUpdaterScheduleWithResult;

// AccountUpdaterScheduleWithResultListMatch is the typed request payload for AccountUpdaterScheduleWithResult.list.
typedef struct {
  char*account_id;
  char*schedule_id;
} AccountUpdaterScheduleWithResultListMatch;

// AccountUpdaterSubscriptionWithResult is the typed data model for the account_updater_subscription_with_result entity.
typedef struct {
  voxgig_value*account_updater_pan_updates;  // optional
  char*createdat;  // optional
  bool enabled;  // optional
  char*id;  // optional
  char*perioddate;  // optional
  char*periodid;  // optional
  voxgig_value*records;  // optional
  char*responseformat;  // optional
  char*templateref;  // optional
  char*updatedat;  // optional
} AccountUpdaterSubscriptionWithResult;

// AccountUpdaterSubscriptionWithResultCreateData is the typed request payload for AccountUpdaterSubscriptionWithResult.create.
typedef struct {
  char*account_id;
  char*subscription_id;
  voxgig_value*account_updater_pan_updates;  // optional
} AccountUpdaterSubscriptionWithResultCreateData;

// AccountUpdaterUpdate is the typed data model for the account_updater_update entity.
typedef struct {
  char*accountupdaterschedulerecordid;  // optional
  char*format;  // optional
  char*id;  // optional
  char*newexpiry;  // optional
  char*newtoken;  // optional
  char*oldexpiry;  // optional
  char*oldtoken;  // optional
  voxgig_value*recurringschedules;  // optional
  char*status;  // optional
  char*updateid;  // optional
  char*updatedat;  // optional
} AccountUpdaterUpdate;

// AccountUpdaterUpdateListMatch is the typed request payload for AccountUpdaterUpdate.list.
typedef struct {
  char*account_id;
  char*update_id;
} AccountUpdaterUpdateListMatch;

// ApiKey is the typed data model for the api_key entity.
typedef struct {
  voxgig_value*accounts;  // optional
  bool enabled;  // optional
  char*expiresat;  // optional
  char*expiresin;  // optional
  char*id;  // optional
  char*label;  // optional
  voxgig_value*methods;  // optional
  voxgig_value*scopes;  // optional
  char*secret;  // optional
} ApiKey;

// ApiKeyLoadMatch is the typed request payload for ApiKey.load.
typedef struct {
  char*account_id;
  char*id;
} ApiKeyLoadMatch;

// ApiKeyListMatch is the typed request payload for ApiKey.list.
typedef struct {
  char*account_id;
  int64_t limit;  // optional
  int64_t page;  // optional
  char*query;  // optional
} ApiKeyListMatch;

// ApiKeyCreateData is the typed request payload for ApiKey.create.
typedef struct {
  char*account_id;
  voxgig_value*accounts;  // optional
  bool enabled;  // optional
  char*expiresat;  // optional
  char*expiresin;  // optional
  char*label;
  voxgig_value*methods;  // optional
  voxgig_value*scopes;
} ApiKeyCreateData;

// ApiKeyUpdateData is the typed request payload for ApiKey.update.
typedef struct {
  char*account_id;
  char*id;
  voxgig_value*accounts;  // optional
  bool enabled;  // optional
  char*expiresat;  // optional
  char*expiresin;  // optional
  char*label;  // optional
  voxgig_value*methods;  // optional
  voxgig_value*scopes;  // optional
} ApiKeyUpdateData;

// ApiKeyRemoveMatch is the typed request payload for ApiKey.remove.
typedef struct {
  char*account_id;
  char*id;
} ApiKeyRemoveMatch;

// ApiKeyScope is the typed data model for the api_key_scope entity.
typedef struct {
  char*category;  // optional
  char*description;  // optional
  bool enabled;  // optional
  int64_t level;  // optional
  char*scope;  // optional
} ApiKeyScope;

// ApiKeyScopeListMatch is the typed request payload for ApiKeyScope.list.
typedef struct {
  char*category;  // optional
  char*description;  // optional
  bool enabled;  // optional
  int64_t level;  // optional
  char*scope;  // optional
} ApiKeyScopeListMatch;

// ApplePayMerchantDetail is the typed data model for the apple_pay_merchant_detail entity.
typedef struct {
  voxgig_value*domains;
  char*merchanturl;
  char*partnermerchantname;  // optional
  char*payconexaccountid;
} ApplePayMerchantDetail;

// ApplePayMerchantDetailLoadMatch is the typed request payload for ApplePayMerchantDetail.load.
typedef struct {
  int64_t account_id;
} ApplePayMerchantDetailLoadMatch;

// ApplePayMerchantDetailCreateData is the typed request payload for ApplePayMerchantDetail.create.
typedef struct {
  int64_t account_id;
  voxgig_value*domains;
  char*merchanturl;  // optional
} ApplePayMerchantDetailCreateData;

// ApplePaySession is the typed data model for the apple_pay_session entity.
typedef struct {
  char*displayname;  // optional
  char*display_name;  // optional
  char*domainname;  // optional
  int64_t epochtimestamp;  // optional
  int64_t expiresat;  // optional
  char*merchantidentifier;  // optional
  char*merchantsessionidentifier;  // optional
  int64_t nonce;  // optional
  char*operationalanalyticsidentifier;  // optional
  char*referrer;
  int64_t retries;  // optional
  char*signature;  // optional
} ApplePaySession;

// ApplePaySessionCreateData is the typed request payload for ApplePaySession.create.
typedef struct {
  int64_t account_id;
  char*display_name;  // optional
  char*referrer;
} ApplePaySessionCreateData;

// DynamicDescriptor is the typed data model for the dynamic_descriptor entity.
typedef struct {
  char*city;  // optional
  char*descriptor;  // optional
  char*id;  // optional
  char*name;  // optional
  char*state;  // optional
} DynamicDescriptor;

// DynamicDescriptorLoadMatch is the typed request payload for DynamicDescriptor.load.
typedef struct {
  char*account_id;
  char*id;
} DynamicDescriptorLoadMatch;

// DynamicDescriptorListMatch is the typed request payload for DynamicDescriptor.list.
typedef struct {
  char*account_id;
  int64_t limit;  // optional
  int64_t page;  // optional
  char*query;  // optional
} DynamicDescriptorListMatch;

// DynamicDescriptorCreateData is the typed request payload for DynamicDescriptor.create.
typedef struct {
  char*account_id;
  char*city;
  char*descriptor;
  char*name;
  char*state;
} DynamicDescriptorCreateData;

// DynamicDescriptorUpdateData is the typed request payload for DynamicDescriptor.update.
typedef struct {
  char*account_id;
  char*id;
  char*city;  // optional
  char*descriptor;  // optional
  char*name;  // optional
  char*state;  // optional
} DynamicDescriptorUpdateData;

// DynamicDescriptorRemoveMatch is the typed request payload for DynamicDescriptor.remove.
typedef struct {
  char*account_id;
  char*id;
} DynamicDescriptorRemoveMatch;

// Iframe is the typed data model for the iframe entity.
typedef struct {
  voxgig_value*achsettings;  // optional
  voxgig_value*allowedparentdomains;
  voxgig_value*allowedpaymentmethods;
  voxgig_value*cardsettings;  // optional
  voxgig_value*clicktopaysettings;  // optional
  char*currency;  // optional
  char*id;  // optional
  char*label;
  char*language;  // optional
  double timeout;  // optional
} Iframe;

// IframeLoadMatch is the typed request payload for Iframe.load.
typedef struct {
  char*account_id;
  char*iframe_id;
} IframeLoadMatch;

// IframeListMatch is the typed request payload for Iframe.list.
typedef struct {
  char*account_id;
} IframeListMatch;

// IframeCreateData is the typed request payload for Iframe.create.
typedef struct {
  char*account_id;
  voxgig_value*achsettings;  // optional
  voxgig_value*allowedparentdomains;
  voxgig_value*allowedpaymentmethods;
  voxgig_value*cardsettings;  // optional
  voxgig_value*clicktopaysettings;  // optional
  char*currency;  // optional
  char*label;
  char*language;  // optional
  double timeout;  // optional
} IframeCreateData;

// IframeUpdateData is the typed request payload for Iframe.update.
typedef struct {
  char*account_id;
  char*iframe_id;
  voxgig_value*achsettings;  // optional
  voxgig_value*allowedparentdomains;  // optional
  voxgig_value*allowedpaymentmethods;  // optional
  voxgig_value*cardsettings;  // optional
  voxgig_value*clicktopaysettings;  // optional
  char*currency;  // optional
  char*label;  // optional
  char*language;  // optional
  double timeout;  // optional
} IframeUpdateData;

// IframeRemoveMatch is the typed request payload for Iframe.remove.
typedef struct {
  char*account_id;
  char*iframe_id;
} IframeRemoveMatch;

// IframeInstance is the typed data model for the iframe_instance entity.
typedef struct {
  char*amount;  // optional
  char*currency;  // optional
  voxgig_value*customer;  // optional
  char*id;  // optional
  bool initializetransaction;  // optional
  char*label;
  char*language;  // optional
  char*reference;  // optional
  double timeout;  // optional
  voxgig_value*tokens;  // optional
} IframeInstance;

// IframeInstanceLoadMatch is the typed request payload for IframeInstance.load.
typedef struct {
  char*account_id;
  char*id;
  char*payment_iframe_id;
} IframeInstanceLoadMatch;

// IframeInstanceCreateData is the typed request payload for IframeInstance.create.
typedef struct {
  char*account_id;
  char*payment_iframe_id;
  char*amount;  // optional
  char*currency;  // optional
  voxgig_value*customer;  // optional
  bool initializetransaction;  // optional
  char*label;
  char*language;  // optional
  char*reference;  // optional
  double timeout;  // optional
  voxgig_value*tokens;  // optional
} IframeInstanceCreateData;

// N3D is the typed data model for the n3_d entity.
typedef struct {
  char _unused;  // placeholder: no modelled members
} N3D;

// N3DLoadMatch is the typed request payload for N3D.load.
typedef struct {
  char*account_id;
  char*resource_id;
} N3DLoadMatch;

// Record is the typed data model for the record entity.
typedef struct {
  char*id;  // optional
} Record;

// RecordRemoveMatch is the typed request payload for Record.remove.
typedef struct {
  char*account_id;
  char*id;
  char*subscription_id;
} RecordRemoveMatch;

// Subscription is the typed data model for the subscription entity.
typedef struct {
  char*createdat;  // optional
  bool enabled;  // optional
  char*id;  // optional
  char*perioddate;  // optional
  char*periodid;  // optional
  voxgig_value*records;  // optional
  char*responseformat;  // optional
  char*templateref;  // optional
  char*updatedat;  // optional
} Subscription;

// SubscriptionLoadMatch is the typed request payload for Subscription.load.
typedef struct {
  char*account_id;
  char*id;
} SubscriptionLoadMatch;

// SubscriptionUpdateData is the typed request payload for Subscription.update.
typedef struct {
  char*account_id;
  char*id;
  bool enabled;  // optional
  char*perioddate;  // optional
  char*periodid;  // optional
  char*responseformat;  // optional
} SubscriptionUpdateData;

// SubscriptionRemoveMatch is the typed request payload for Subscription.remove.
typedef struct {
  char*account_id;
  char*id;
} SubscriptionRemoveMatch;

// ThreeDSecureBrowserAuthenticate is the typed data model for the three_d_secure_browser_authenticate entity.
typedef struct {
  voxgig_value*browser;  // optional
  voxgig_value*card;  // optional
  voxgig_value*challenge;  // optional
  voxgig_value*customer;  // optional
  voxgig_value*purchase;  // optional
  char*servertransactionid;  // optional
  voxgig_value*shipping;  // optional
  char*status;  // optional
  char*threedsecurechallengeindicator;  // optional
  char*threedsecureid;  // optional
  voxgig_value*trace;  // optional
} ThreeDSecureBrowserAuthenticate;

// ThreeDSecureBrowserAuthenticateCreateData is the typed request payload for ThreeDSecureBrowserAuthenticate.create.
typedef struct {
  char*account_id;
  char*resource_id;
  voxgig_value*browser;  // optional
  voxgig_value*card;  // optional
  voxgig_value*customer;  // optional
  voxgig_value*purchase;  // optional
  voxgig_value*shipping;  // optional
  char*threedsecurechallengeindicator;  // optional
  voxgig_value*trace;  // optional
} ThreeDSecureBrowserAuthenticateCreateData;

// ThreeDSecureBrowserInit is the typed data model for the three_d_secure_browser_init entity.
typedef struct {
  voxgig_value*acsresulturl;  // optional
  voxgig_value*acsurl;  // optional
  char*cvv;  // optional
  char*expiry;
  char*pan;
  char*paymentdetailsreference;  // optional
  char*servertransactionid;  // optional
  char*status;  // optional
  char*threedsecuredata;  // optional
  char*threedsecureid;  // optional
} ThreeDSecureBrowserInit;

// ThreeDSecureBrowserInitCreateData is the typed request payload for ThreeDSecureBrowserInit.create.
typedef struct {
  char*account_id;
  char*cvv;  // optional
  char*expiry;
  char*pan;
} ThreeDSecureBrowserInitCreateData;

// TransactionDetail is the typed data model for the transaction_detail entity.
typedef struct {
  voxgig_value*amounts;  // optional
  voxgig_value*auth;  // optional
  voxgig_value*card;  // optional
  voxgig_value*customer;  // optional
  char*description;  // optional
  char*id;  // optional
  voxgig_value*items;  // optional
  voxgig_value*level2;  // optional
  voxgig_value*level3;  // optional
  voxgig_value*overrides;  // optional
  voxgig_value*shippingaddress;  // optional
  char*status;
  char*timestamp;  // optional
  voxgig_value*trace;  // optional
} TransactionDetail;

// TransactionDetailLoadMatch is the typed request payload for TransactionDetail.load.
typedef struct {
  char*account_id;
  char*transaction_id;
} TransactionDetailLoadMatch;

// TransactionDetailUpdateData is the typed request payload for TransactionDetail.update.
typedef struct {
  char*account_id;
  char*transaction_id;
  voxgig_value*customer;  // optional
  char*description;  // optional
  voxgig_value*items;  // optional
  voxgig_value*level3;  // optional
  voxgig_value*overrides;  // optional
  voxgig_value*shippingaddress;  // optional
} TransactionDetailUpdateData;

// TransactionMeta is the typed data model for the transaction_meta entity.
typedef struct {
  voxgig_value*customer;  // optional
  char*description;  // optional
  voxgig_value*items;  // optional
  voxgig_value*level2;  // optional
  voxgig_value*level3;  // optional
  voxgig_value*shippingaddress;  // optional
  voxgig_value*trace;  // optional
} TransactionMeta;

// TransactionMetaCreateData is the typed request payload for TransactionMeta.create.
typedef struct {
  char*account_id;
  voxgig_value*customer;  // optional
  char*description;  // optional
  voxgig_value*items;  // optional
  voxgig_value*level2;  // optional
  voxgig_value*level3;  // optional
  voxgig_value*shippingaddress;  // optional
  voxgig_value*trace;  // optional
} TransactionMetaCreateData;

// Webhook is the typed data model for the webhook entity.
typedef struct {
  char*event;
  char*id;  // optional
  char*url;
} Webhook;

// WebhookLoadMatch is the typed request payload for Webhook.load.
typedef struct {
  char*account_id;
  char*id;
} WebhookLoadMatch;

// WebhookListMatch is the typed request payload for Webhook.list.
typedef struct {
  char*account_id;
} WebhookListMatch;

// WebhookCreateData is the typed request payload for Webhook.create.
typedef struct {
  char*account_id;
  char*event;
  char*url;
} WebhookCreateData;

// WebhookUpdateData is the typed request payload for Webhook.update.
typedef struct {
  char*account_id;
  char*id;
  char*event;  // optional
  char*url;  // optional
} WebhookUpdateData;

// WebhookRemoveMatch is the typed request payload for Webhook.remove.
typedef struct {
  char*account_id;
  char*id;
} WebhookRemoveMatch;

#endif // BLUEFINPAYCONEX_ENTITY_TYPES_H
