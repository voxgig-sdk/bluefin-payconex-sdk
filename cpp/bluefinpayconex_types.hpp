// Typed reference models for the BluefinPayconex SDK (C++).
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params. The C++ SDK runtime is Value-based, so these structs are
// DOCUMENTATION / convenience types only — the SDK neither includes nor
// requires this header. Array fields surface as std::vector<Value>, object
// fields as std::map<std::string, Value>, and any/null fields as sdk::Value.
// Optional (req:false) members are flagged with a trailing "// optional"
// comment. Do not edit by hand.

#ifndef SDK_BLUEFINPAYCONEX_TYPES_HPP
#define SDK_BLUEFINPAYCONEX_TYPES_HPP

#include <cstdint>
#include <map>
#include <string>
#include <vector>

#include "core/types.hpp"

namespace sdk {
namespace types {

struct AccountUpdater {};

struct AccountUpdaterRemoveMatch {
  std::string account_id;
  std::string record_id;  // optional
  std::string subscription_id;
};

struct AccountUpdaterSchedule {
  bool enabled;  // optional
  std::string periodDate;  // optional
  std::string periodId;
  std::string responseFormat;  // optional
  std::vector<Value> tokens;
};

struct AccountUpdaterScheduleCreateData {
  std::string account_id;
  bool enabled;  // optional
  std::string periodDate;  // optional
  std::string periodId;
  std::string responseFormat;  // optional
  std::vector<Value> tokens;
};

struct AccountUpdaterScheduleWithResult {
  std::vector<Value> cards;
  std::string createdAt;
  bool enabled;  // optional
  std::string expiry;  // optional
  std::string id;
  std::map<std::string, Value> mostRecentUpdate;  // optional
  std::string periodDate;  // optional
  std::string periodId;
  std::string responseFormat;  // optional
  std::string token;
  std::vector<Value> tokens;
  std::string type;
  std::string updatedAt;
};

struct AccountUpdaterScheduleWithResultListMatch {
  std::string account_id;
  std::string schedule_id;
};

struct AccountUpdaterScheduleWithResultCreateData {
  std::string account_id;
  std::vector<Value> cards;
  std::string createdAt;
  bool enabled;  // optional
  std::string expiry;  // optional
  std::string id;
  std::map<std::string, Value> mostRecentUpdate;  // optional
  std::string periodDate;  // optional
  std::string periodId;
  std::string responseFormat;  // optional
  std::string token;
  std::vector<Value> tokens;
  std::string type;
  std::string updatedAt;
};

struct AccountUpdaterSubscriptionWithResult {
  std::vector<Value> account_updater_pan_updates;  // optional
  std::vector<Value> account_updater_shieldconex_updates;  // optional
  std::vector<Value> account_updater_token_updates;  // optional
  std::string createdAt;  // optional
  bool enabled;  // optional
  std::string id;  // optional
  std::string periodDate;  // optional
  std::string periodId;  // optional
  std::vector<Value> records;  // optional
  std::string responseFormat;  // optional
  std::string templateRef;  // optional
  std::string updatedAt;  // optional
};

struct AccountUpdaterSubscriptionWithResultLoadMatch {
  std::string account_id;
  std::string subscription_id;
};

struct AccountUpdaterSubscriptionWithResultCreateData {
  std::string account_id;
  std::string subscription_id;
  std::vector<Value> account_updater_pan_updates;  // optional
  std::vector<Value> account_updater_shieldconex_updates;  // optional
  std::vector<Value> account_updater_token_updates;  // optional
  std::string createdAt;  // optional
  bool enabled;  // optional
  std::string id;  // optional
  std::string periodDate;  // optional
  std::string periodId;  // optional
  std::vector<Value> records;  // optional
  std::string responseFormat;  // optional
  std::string templateRef;  // optional
  std::string updatedAt;  // optional
};

struct AccountUpdaterSubscriptionWithResultUpdateData {
  std::string account_id;
  std::string subscription_id;
  std::vector<Value> account_updater_pan_updates;  // optional
  std::vector<Value> account_updater_shieldconex_updates;  // optional
  std::vector<Value> account_updater_token_updates;  // optional
  std::string createdAt;  // optional
  bool enabled;  // optional
  std::string id;  // optional
  std::string periodDate;  // optional
  std::string periodId;  // optional
  std::vector<Value> records;  // optional
  std::string responseFormat;  // optional
  std::string templateRef;  // optional
  std::string updatedAt;  // optional
};

struct AccountUpdaterUpdate {
  std::string accountUpdaterScheduleRecordId;  // optional
  std::string format;  // optional
  std::string id;  // optional
  std::string newExpiry;  // optional
  std::string newToken;  // optional
  std::string oldExpiry;  // optional
  std::string oldToken;  // optional
  std::vector<Value> recurringSchedules;  // optional
  std::string status;  // optional
  std::string updateId;  // optional
  std::string updatedAt;  // optional
};

struct AccountUpdaterUpdateLoadMatch {
  std::string account_id;
  std::string id;
};

struct ApiKey {
  std::vector<Value> accounts;  // optional
  bool enabled;  // optional
  std::string expiresAt;  // optional
  std::string expiresIn;  // optional
  std::string id;  // optional
  std::string label;  // optional
  std::vector<Value> methods;  // optional
  std::vector<Value> scopes;  // optional
  std::string secret;  // optional
};

struct ApiKeyLoadMatch {
  std::string account_id;
  std::string id;
};

struct ApiKeyListMatch {
  std::string account_id;
  int64_t limit;  // optional
  int64_t page;  // optional
  std::string query;  // optional
};

struct ApiKeyCreateData {
  std::string account_id;
  std::vector<Value> accounts;  // optional
  bool enabled;  // optional
  std::string expiresAt;  // optional
  std::string expiresIn;  // optional
  std::string id;  // optional
  std::string label;  // optional
  std::vector<Value> methods;  // optional
  std::vector<Value> scopes;  // optional
  std::string secret;  // optional
};

struct ApiKeyUpdateData {
  std::string account_id;
  std::string id;
  std::vector<Value> accounts;  // optional
  bool enabled;  // optional
  std::string expiresAt;  // optional
  std::string expiresIn;  // optional
  std::string label;  // optional
  std::vector<Value> methods;  // optional
  std::vector<Value> scopes;  // optional
  std::string secret;  // optional
};

struct ApiKeyRemoveMatch {
  std::string account_id;
  std::string id;
};

struct ApplePayMerchantDetail {
  std::vector<Value> domains;
  std::string merchantUrl;
  std::string partnerMerchantName;  // optional
  std::string payconexAccountId;
};

struct ApplePayMerchantDetailListMatch {
  int64_t account_id;
};

struct ApplePayMerchantDetailCreateData {
  int64_t account_id;
  std::vector<Value> domains;
  std::string merchantUrl;
  std::string partnerMerchantName;  // optional
  std::string payconexAccountId;
};

struct ApplePaySession {
  std::string displayName;  // optional
  std::string display_name;  // optional
  std::string domainName;  // optional
  int64_t epochTimestamp;  // optional
  int64_t expiresAt;  // optional
  std::string merchantIdentifier;  // optional
  std::string merchantSessionIdentifier;  // optional
  int64_t nonce;  // optional
  std::string operationalAnalyticsIdentifier;  // optional
  std::string referrer;
  int64_t retries;  // optional
  std::string signature;  // optional
};

struct ApplePaySessionCreateData {
  int64_t account_id;
  std::string displayName;  // optional
  std::string display_name;  // optional
  std::string domainName;  // optional
  int64_t epochTimestamp;  // optional
  int64_t expiresAt;  // optional
  std::string merchantIdentifier;  // optional
  std::string merchantSessionIdentifier;  // optional
  int64_t nonce;  // optional
  std::string operationalAnalyticsIdentifier;  // optional
  std::string referrer;
  int64_t retries;  // optional
  std::string signature;  // optional
};

struct DynamicDescriptor {
  std::string city;  // optional
  std::string descriptor;  // optional
  std::string id;  // optional
  std::string name;  // optional
  std::string state;  // optional
};

struct DynamicDescriptorLoadMatch {
  std::string account_id;
  std::string id;
};

struct DynamicDescriptorListMatch {
  std::string account_id;
  int64_t limit;  // optional
  int64_t page;  // optional
  std::string query;  // optional
};

struct DynamicDescriptorCreateData {
  std::string account_id;
  std::string city;  // optional
  std::string descriptor;  // optional
  std::string id;  // optional
  std::string name;  // optional
  std::string state;  // optional
};

struct DynamicDescriptorUpdateData {
  std::string account_id;
  std::string id;
  std::string city;  // optional
  std::string descriptor;  // optional
  std::string name;  // optional
  std::string state;  // optional
};

struct DynamicDescriptorRemoveMatch {
  std::string account_id;
  std::string id;
};

struct IFrameCreateInstance {
  std::string amount;  // optional
  std::string currency;  // optional
  std::map<std::string, Value> customer;  // optional
  bool initializeTransaction;  // optional
  std::string label;
  std::string language;  // optional
  std::string reference;  // optional
  double timeout;  // optional
  std::vector<Value> tokens;  // optional
};

struct IFrameCreateInstanceCreateData {
  std::string account_id;
  std::string payment_iframe_id;
  std::string amount;  // optional
  std::string currency;  // optional
  std::map<std::string, Value> customer;  // optional
  bool initializeTransaction;  // optional
  std::string label;
  std::string language;  // optional
  std::string reference;  // optional
  double timeout;  // optional
  std::vector<Value> tokens;  // optional
};

struct IFrameInstance {
  std::string id;  // optional
};

struct IFrameInstanceLoadMatch {
  std::string account_id;
  std::string id;
  std::string payment_iframe_id;
};

struct Iframe {
  std::map<std::string, Value> achSettings;  // optional
  std::vector<Value> allowedParentDomains;
  std::vector<Value> allowedPaymentMethods;
  std::map<std::string, Value> cardSettings;  // optional
  std::map<std::string, Value> clickToPaySettings;  // optional
  std::string currency;  // optional
  std::string id;  // optional
  std::string label;
  std::string language;  // optional
  double timeout;  // optional
};

struct IframeLoadMatch {
  std::string account_id;
  std::string iframe_id;
};

struct IframeListMatch {
  std::string account_id;
};

struct IframeCreateData {
  std::string account_id;
  std::map<std::string, Value> achSettings;  // optional
  std::vector<Value> allowedParentDomains;
  std::vector<Value> allowedPaymentMethods;
  std::map<std::string, Value> cardSettings;  // optional
  std::map<std::string, Value> clickToPaySettings;  // optional
  std::string currency;  // optional
  std::string id;  // optional
  std::string label;
  std::string language;  // optional
  double timeout;  // optional
};

struct IframeUpdateData {
  std::string account_id;
  std::string iframe_id;
  std::map<std::string, Value> achSettings;  // optional
  std::vector<Value> allowedParentDomains;  // optional
  std::vector<Value> allowedPaymentMethods;  // optional
  std::map<std::string, Value> cardSettings;  // optional
  std::map<std::string, Value> clickToPaySettings;  // optional
  std::string currency;  // optional
  std::string id;  // optional
  std::string label;  // optional
  std::string language;  // optional
  double timeout;  // optional
};

struct Init {
  std::map<std::string, Value> customer;  // optional
  std::string description;  // optional
  std::vector<Value> items;  // optional
  std::map<std::string, Value> level2;  // optional
  std::map<std::string, Value> level3;  // optional
  std::map<std::string, Value> shippingAddress;
  std::map<std::string, Value> trace;  // optional
};

struct InitCreateData {
  std::string account_id;
  std::map<std::string, Value> customer;  // optional
  std::string description;  // optional
  std::vector<Value> items;  // optional
  std::map<std::string, Value> level2;  // optional
  std::map<std::string, Value> level3;  // optional
  std::map<std::string, Value> shippingAddress;
  std::map<std::string, Value> trace;  // optional
};

struct ListApiKeyScopesEntry {
  std::string category;  // optional
  std::string description;  // optional
  bool enabled;  // optional
  int64_t level;  // optional
  std::string scope;  // optional
};

struct ListApiKeyScopesEntryListMatch {
  std::string category;  // optional
  std::string description;  // optional
  bool enabled;  // optional
  int64_t level;  // optional
  std::string scope;  // optional
};

struct PaymentIframe {
  std::string id;  // optional
};

struct PaymentIframeRemoveMatch {
  std::string account_id;
  std::string id;
};

struct ThreeDSecureAuth {
  std::map<std::string, Value> browser;
  std::map<std::string, Value> card;
  std::map<std::string, Value> challenge;  // optional
  std::map<std::string, Value> customer;  // optional
  std::map<std::string, Value> purchase;
  std::string serverTransactionID;  // optional
  std::map<std::string, Value> shipping;
  std::string status;  // optional
  std::string threeDSecureChallengeIndicator;  // optional
  std::string threeDSecureId;  // optional
  std::map<std::string, Value> trace;  // optional
};

struct ThreeDSecureAuthCreateData {
  std::string account_id;
  std::string resource_id;
  std::map<std::string, Value> browser;
  std::map<std::string, Value> card;
  std::map<std::string, Value> challenge;  // optional
  std::map<std::string, Value> customer;  // optional
  std::map<std::string, Value> purchase;
  std::string serverTransactionID;  // optional
  std::map<std::string, Value> shipping;
  std::string status;  // optional
  std::string threeDSecureChallengeIndicator;  // optional
  std::string threeDSecureId;  // optional
  std::map<std::string, Value> trace;  // optional
};

struct ThreeDSecureBrowserInit {
  std::string acsResultUrl;  // optional
  std::string acsUrl;  // optional
  std::string cvv;  // optional
  std::string expiry;
  std::string pan;
  std::string paymentDetailsReference;  // optional
  std::string serverTransactionID;  // optional
  std::string status;  // optional
  std::string threeDSecureData;  // optional
  std::string threeDSecureId;  // optional
};

struct ThreeDSecureBrowserInitCreateData {
  std::string account_id;
  std::string acsResultUrl;  // optional
  std::string acsUrl;  // optional
  std::string cvv;  // optional
  std::string expiry;
  std::string pan;
  std::string paymentDetailsReference;  // optional
  std::string serverTransactionID;  // optional
  std::string status;  // optional
  std::string threeDSecureData;  // optional
  std::string threeDSecureId;  // optional
};

struct ThreeDSecureStatus {
  std::map<std::string, Value> error;  // optional
  std::map<std::string, Value> info;  // optional
  std::string serverTransactionID;  // optional
  std::string status;  // optional
  std::map<std::string, Value> threeDSecure;  // optional
  std::string threeDSecureId;  // optional
};

struct ThreeDSecureStatusLoadMatch {
  std::string account_id;
  std::string resource_id;
};

struct TransactionDetail {
  std::map<std::string, Value> amounts;
  std::map<std::string, Value> auth;
  std::map<std::string, Value> card;  // optional
  std::map<std::string, Value> customer;  // optional
  std::string description;  // optional
  std::string id;  // optional
  std::vector<Value> items;  // optional
  std::map<std::string, Value> level2;  // optional
  std::map<std::string, Value> level3;  // optional
  std::map<std::string, Value> overrides;  // optional
  std::map<std::string, Value> shippingAddress;
  std::string status;
  std::string timestamp;  // optional
  std::map<std::string, Value> trace;  // optional
};

struct TransactionDetailLoadMatch {
  std::string account_id;
  std::string transaction_id;
};

struct TransactionDetailUpdateData {
  std::string account_id;
  std::string transaction_id;
  std::map<std::string, Value> amounts;  // optional
  std::map<std::string, Value> auth;  // optional
  std::map<std::string, Value> card;  // optional
  std::map<std::string, Value> customer;  // optional
  std::string description;  // optional
  std::string id;  // optional
  std::vector<Value> items;  // optional
  std::map<std::string, Value> level2;  // optional
  std::map<std::string, Value> level3;  // optional
  std::map<std::string, Value> overrides;  // optional
  std::map<std::string, Value> shippingAddress;  // optional
  std::string status;  // optional
  std::string timestamp;  // optional
  std::map<std::string, Value> trace;  // optional
};

struct Webhook {
  std::string event;
  std::string id;  // optional
  std::string url;
};

struct WebhookLoadMatch {
  std::string account_id;
  std::string id;
};

struct WebhookListMatch {
  std::string account_id;
};

struct WebhookCreateData {
  std::string account_id;
  std::string event;
  std::string id;  // optional
  std::string url;
};

struct WebhookUpdateData {
  std::string account_id;
  std::string id;
  std::string event;  // optional
  std::string url;  // optional
};

struct WebhookRemoveMatch {
  std::string account_id;
  std::string id;
};

} // namespace types
} // namespace sdk

#endif // SDK_BLUEFINPAYCONEX_TYPES_HPP
