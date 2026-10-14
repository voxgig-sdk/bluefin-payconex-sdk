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

// AccountUpdater is the typed data model for the account_updater entity.
typedef struct {
  char _unused;  // placeholder: no modelled members
} AccountUpdater;

// AccountUpdaterRemoveMatch is the typed request payload for AccountUpdater.remove.
typedef struct {
  char*account_id;
  char*record_id;  // optional
  char*subscription_id;
} AccountUpdaterRemoveMatch;

// AccountUpdaterSchedule is the typed data model for the account_updater_schedule entity.
typedef struct {
  bool enabled;  // optional
  char*perioddate;  // optional
  char*periodid;
  char*responseformat;  // optional
  voxgig_value*tokens;
} AccountUpdaterSchedule;

// AccountUpdaterScheduleCreateData is the typed request payload for AccountUpdaterSchedule.create.
typedef struct {
  char*account_id;
  bool enabled;  // optional
  char*perioddate;  // optional
  char*periodid;
  char*responseformat;  // optional
  voxgig_value*tokens;
} AccountUpdaterScheduleCreateData;

// AccountUpdaterScheduleWithResult is the typed data model for the account_updater_schedule_with_result entity.
typedef struct {
  voxgig_value*cards;
  char*createdat;
  bool enabled;  // optional
  char*expiry;  // optional
  char*id;
  voxgig_value*mostrecentupdate;  // optional
  char*perioddate;  // optional
  char*periodid;
  char*responseformat;  // optional
  char*token;
  voxgig_value*tokens;
  char*type;
  char*updatedat;
} AccountUpdaterScheduleWithResult;

// AccountUpdaterScheduleWithResultListMatch is the typed request payload for AccountUpdaterScheduleWithResult.list.
typedef struct {
  char*account_id;
  char*schedule_id;
} AccountUpdaterScheduleWithResultListMatch;

// AccountUpdaterScheduleWithResultCreateData is the typed request payload for AccountUpdaterScheduleWithResult.create.
typedef struct {
  char*account_id;
  voxgig_value*cards;
  char*createdat;
  bool enabled;  // optional
  char*expiry;  // optional
  char*id;
  voxgig_value*mostrecentupdate;  // optional
  char*perioddate;  // optional
  char*periodid;
  char*responseformat;  // optional
  char*token;
  voxgig_value*tokens;
  char*type;
  char*updatedat;
} AccountUpdaterScheduleWithResultCreateData;

// AccountUpdaterSubscriptionWithResult is the typed data model for the account_updater_subscription_with_result entity.
typedef struct {
  voxgig_value*account_updater_pan_updates;  // optional
  voxgig_value*account_updater_shieldconex_updates;  // optional
  voxgig_value*account_updater_token_updates;  // optional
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

// AccountUpdaterSubscriptionWithResultLoadMatch is the typed request payload for AccountUpdaterSubscriptionWithResult.load.
typedef struct {
  char*account_id;
  char*subscription_id;
} AccountUpdaterSubscriptionWithResultLoadMatch;

// AccountUpdaterSubscriptionWithResultCreateData is the typed request payload for AccountUpdaterSubscriptionWithResult.create.
typedef struct {
  char*account_id;
  char*subscription_id;
  voxgig_value*account_updater_pan_updates;  // optional
  voxgig_value*account_updater_shieldconex_updates;  // optional
  voxgig_value*account_updater_token_updates;  // optional
  char*createdat;  // optional
  bool enabled;  // optional
  char*id;  // optional
  char*perioddate;  // optional
  char*periodid;  // optional
  voxgig_value*records;  // optional
  char*responseformat;  // optional
  char*templateref;  // optional
  char*updatedat;  // optional
} AccountUpdaterSubscriptionWithResultCreateData;

// AccountUpdaterSubscriptionWithResultUpdateData is the typed request payload for AccountUpdaterSubscriptionWithResult.update.
typedef struct {
  char*account_id;
  char*subscription_id;
  voxgig_value*account_updater_pan_updates;  // optional
  voxgig_value*account_updater_shieldconex_updates;  // optional
  voxgig_value*account_updater_token_updates;  // optional
  char*createdat;  // optional
  bool enabled;  // optional
  char*id;  // optional
  char*perioddate;  // optional
  char*periodid;  // optional
  voxgig_value*records;  // optional
  char*responseformat;  // optional
  char*templateref;  // optional
  char*updatedat;  // optional
} AccountUpdaterSubscriptionWithResultUpdateData;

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

// AccountUpdaterUpdateLoadMatch is the typed request payload for AccountUpdaterUpdate.load.
typedef struct {
  char*account_id;
  char*id;
} AccountUpdaterUpdateLoadMatch;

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
  char*id;  // optional
  char*label;  // optional
  voxgig_value*methods;  // optional
  voxgig_value*scopes;  // optional
  char*secret;  // optional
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
  char*secret;  // optional
} ApiKeyUpdateData;

// ApiKeyRemoveMatch is the typed request payload for ApiKey.remove.
typedef struct {
  char*account_id;
  char*id;
} ApiKeyRemoveMatch;

// ApplePayMerchantDetail is the typed data model for the apple_pay_merchant_detail entity.
typedef struct {
  voxgig_value*domains;
  char*merchanturl;
  char*partnermerchantname;  // optional
  char*payconexaccountid;
} ApplePayMerchantDetail;

// ApplePayMerchantDetailListMatch is the typed request payload for ApplePayMerchantDetail.list.
typedef struct {
  int64_t account_id;
} ApplePayMerchantDetailListMatch;

// ApplePayMerchantDetailCreateData is the typed request payload for ApplePayMerchantDetail.create.
typedef struct {
  int64_t account_id;
  voxgig_value*domains;
  char*merchanturl;
  char*partnermerchantname;  // optional
  char*payconexaccountid;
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
  char*city;  // optional
  char*descriptor;  // optional
  char*id;  // optional
  char*name;  // optional
  char*state;  // optional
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

// IFrameCreateInstance is the typed data model for the i_frame_create_instance entity.
typedef struct {
  char*amount;  // optional
  char*currency;  // optional
  voxgig_value*customer;  // optional
  bool initializetransaction;  // optional
  char*label;
  char*language;  // optional
  char*reference;  // optional
  double timeout;  // optional
  voxgig_value*tokens;  // optional
} IFrameCreateInstance;

// IFrameCreateInstanceCreateData is the typed request payload for IFrameCreateInstance.create.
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
} IFrameCreateInstanceCreateData;

// IFrameInstance is the typed data model for the i_frame_instance entity.
typedef struct {
  char*id;  // optional
} IFrameInstance;

// IFrameInstanceLoadMatch is the typed request payload for IFrameInstance.load.
typedef struct {
  char*account_id;
  char*id;
  char*payment_iframe_id;
} IFrameInstanceLoadMatch;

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
  char*id;  // optional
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
  char*id;  // optional
  char*label;  // optional
  char*language;  // optional
  double timeout;  // optional
} IframeUpdateData;

// Init is the typed data model for the init entity.
typedef struct {
  voxgig_value*customer;  // optional
  char*description;  // optional
  voxgig_value*items;  // optional
  voxgig_value*level2;  // optional
  voxgig_value*level3;  // optional
  voxgig_value*shippingaddress;
  voxgig_value*trace;  // optional
} Init;

// InitCreateData is the typed request payload for Init.create.
typedef struct {
  char*account_id;
  voxgig_value*customer;  // optional
  char*description;  // optional
  voxgig_value*items;  // optional
  voxgig_value*level2;  // optional
  voxgig_value*level3;  // optional
  voxgig_value*shippingaddress;
  voxgig_value*trace;  // optional
} InitCreateData;

// ListApiKeyScopesEntry is the typed data model for the list_api_key_scopes_entry entity.
typedef struct {
  char*category;  // optional
  char*description;  // optional
  bool enabled;  // optional
  int64_t level;  // optional
  char*scope;  // optional
} ListApiKeyScopesEntry;

// ListApiKeyScopesEntryListMatch is the typed request payload for ListApiKeyScopesEntry.list.
typedef struct {
  char*category;  // optional
  char*description;  // optional
  bool enabled;  // optional
  int64_t level;  // optional
  char*scope;  // optional
} ListApiKeyScopesEntryListMatch;

// PaymentIframe is the typed data model for the payment_iframe entity.
typedef struct {
  char*id;  // optional
} PaymentIframe;

// PaymentIframeRemoveMatch is the typed request payload for PaymentIframe.remove.
typedef struct {
  char*account_id;
  char*id;
} PaymentIframeRemoveMatch;

// ThreeDSecureAuth is the typed data model for the three_d_secure_auth entity.
typedef struct {
  voxgig_value*browser;
  voxgig_value*card;
  voxgig_value*challenge;  // optional
  voxgig_value*customer;  // optional
  voxgig_value*purchase;
  char*servertransactionid;  // optional
  voxgig_value*shipping;
  char*status;  // optional
  char*threedsecurechallengeindicator;  // optional
  char*threedsecureid;  // optional
  voxgig_value*trace;  // optional
} ThreeDSecureAuth;

// ThreeDSecureAuthCreateData is the typed request payload for ThreeDSecureAuth.create.
typedef struct {
  char*account_id;
  char*resource_id;
  voxgig_value*browser;
  voxgig_value*card;
  voxgig_value*challenge;  // optional
  voxgig_value*customer;  // optional
  voxgig_value*purchase;
  char*servertransactionid;  // optional
  voxgig_value*shipping;
  char*status;  // optional
  char*threedsecurechallengeindicator;  // optional
  char*threedsecureid;  // optional
  voxgig_value*trace;  // optional
} ThreeDSecureAuthCreateData;

// ThreeDSecureBrowserInit is the typed data model for the three_d_secure_browser_init entity.
typedef struct {
  char*acsresulturl;  // optional
  char*acsurl;  // optional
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
  char*acsresulturl;  // optional
  char*acsurl;  // optional
  char*cvv;  // optional
  char*expiry;
  char*pan;
  char*paymentdetailsreference;  // optional
  char*servertransactionid;  // optional
  char*status;  // optional
  char*threedsecuredata;  // optional
  char*threedsecureid;  // optional
} ThreeDSecureBrowserInitCreateData;

// ThreeDSecureStatus is the typed data model for the three_d_secure_status entity.
typedef struct {
  voxgig_value*error;  // optional
  voxgig_value*info;  // optional
  char*servertransactionid;  // optional
  char*status;  // optional
  voxgig_value*threedsecure;  // optional
  char*threedsecureid;  // optional
} ThreeDSecureStatus;

// ThreeDSecureStatusLoadMatch is the typed request payload for ThreeDSecureStatus.load.
typedef struct {
  char*account_id;
  char*resource_id;
} ThreeDSecureStatusLoadMatch;

// TransactionDetail is the typed data model for the transaction_detail entity.
typedef struct {
  voxgig_value*amounts;
  voxgig_value*auth;
  voxgig_value*card;  // optional
  voxgig_value*customer;  // optional
  char*description;  // optional
  char*id;  // optional
  voxgig_value*items;  // optional
  voxgig_value*level2;  // optional
  voxgig_value*level3;  // optional
  voxgig_value*overrides;  // optional
  voxgig_value*shippingaddress;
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
  char*status;  // optional
  char*timestamp;  // optional
  voxgig_value*trace;  // optional
} TransactionDetailUpdateData;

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
  char*id;  // optional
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
