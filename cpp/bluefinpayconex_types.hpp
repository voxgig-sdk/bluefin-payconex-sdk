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

struct Account {
  std::string id;  // optional
};

struct AccountCreateData {
  std::string id;
  Value cards;  // optional
  Value enabled;  // optional
  Value periodDate;  // optional
  Value periodId;  // optional
  Value responseFormat;  // optional
  Value tokens;  // optional
};

struct AccountUpdaterScheduleWithResult {
  std::string createdAt;
  bool enabled;
  std::string expiry;  // optional
  std::string id;
  std::map<std::string, Value> mostRecentUpdate;  // optional
  std::string token;
  std::string type;
  std::string updatedAt;
};

struct AccountUpdaterScheduleWithResultListMatch {
  std::string account_id;
  std::string schedule_id;
};

struct AccountUpdaterSubscriptionWithResult {
  std::vector<Value> account_updater_pan_updates;  // optional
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

struct AccountUpdaterSubscriptionWithResultCreateData {
  std::string account_id;
  std::string subscription_id;
  std::vector<Value> account_updater_pan_updates;  // optional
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

struct AccountUpdaterUpdateListMatch {
  std::string account_id;
  std::string update_id;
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
  std::string label;
  std::vector<Value> methods;  // optional
  std::vector<Value> scopes;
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
};

struct ApiKeyRemoveMatch {
  std::string account_id;
  std::string id;
};

struct ApiKeyScope {
  std::string category;  // optional
  std::string description;  // optional
  bool enabled;  // optional
  int64_t level;  // optional
  std::string scope;  // optional
};

struct ApiKeyScopeListMatch {
  std::string category;  // optional
  std::string description;  // optional
  bool enabled;  // optional
  int64_t level;  // optional
  std::string scope;  // optional
};

struct ApplePayMerchantDetail {
  std::vector<Value> domains;
  std::string merchantUrl;
  std::string partnerMerchantName;  // optional
  std::string payconexAccountId;
};

struct ApplePayMerchantDetailLoadMatch {
  int64_t account_id;
};

struct ApplePayMerchantDetailCreateData {
  int64_t account_id;
  std::vector<Value> domains;
  std::string merchantUrl;  // optional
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
  std::string display_name;  // optional
  std::string referrer;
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
  std::string city;
  std::string descriptor;
  std::string name;
  std::string state;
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
  std::string label;  // optional
  std::string language;  // optional
  double timeout;  // optional
};

struct IframeRemoveMatch {
  std::string account_id;
  std::string iframe_id;
};

struct IframeInstance {
  std::string amount;  // optional
  std::string currency;  // optional
  std::map<std::string, Value> customer;  // optional
  std::string id;  // optional
  bool initializeTransaction;  // optional
  std::string label;
  std::string language;  // optional
  std::string reference;  // optional
  double timeout;  // optional
  std::vector<Value> tokens;  // optional
};

struct IframeInstanceLoadMatch {
  std::string account_id;
  std::string id;
  std::string payment_iframe_id;
};

struct IframeInstanceCreateData {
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

struct N3D {};

struct N3DLoadMatch {
  std::string account_id;
  std::string resource_id;
};

struct Record {
  std::string id;  // optional
};

struct RecordRemoveMatch {
  std::string account_id;
  std::string id;
  std::string subscription_id;
};

struct Subscription {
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

struct SubscriptionLoadMatch {
  std::string account_id;
  std::string id;
};

struct SubscriptionUpdateData {
  std::string account_id;
  std::string id;
  bool enabled;  // optional
  std::string periodDate;  // optional
  std::string periodId;  // optional
  std::string responseFormat;  // optional
};

struct SubscriptionRemoveMatch {
  std::string account_id;
  std::string id;
};

struct ThreeDSecureBrowserAuthenticate {
  std::map<std::string, Value> browser;  // optional
  std::map<std::string, Value> card;  // optional
  std::map<std::string, Value> challenge;  // optional
  Value customer;  // optional
  std::map<std::string, Value> purchase;  // optional
  std::string serverTransactionID;  // optional
  std::map<std::string, Value> shipping;  // optional
  std::string status;  // optional
  std::string threeDSecureChallengeIndicator;  // optional
  std::string threeDSecureId;  // optional
  std::map<std::string, Value> trace;  // optional
};

struct ThreeDSecureBrowserAuthenticateCreateData {
  std::string account_id;
  std::string resource_id;
  std::map<std::string, Value> browser;  // optional
  std::map<std::string, Value> card;  // optional
  Value customer;  // optional
  std::map<std::string, Value> purchase;  // optional
  std::map<std::string, Value> shipping;  // optional
  std::string threeDSecureChallengeIndicator;  // optional
  std::map<std::string, Value> trace;  // optional
};

struct ThreeDSecureBrowserInit {
  Value acsResultUrl;  // optional
  Value acsUrl;  // optional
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
  std::string cvv;  // optional
  std::string expiry;
  std::string pan;
};

struct TransactionDetail {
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
  std::map<std::string, Value> customer;  // optional
  std::string description;  // optional
  std::vector<Value> items;  // optional
  std::map<std::string, Value> level3;  // optional
  std::map<std::string, Value> overrides;  // optional
  std::map<std::string, Value> shippingAddress;  // optional
};

struct TransactionMeta {
  std::map<std::string, Value> customer;  // optional
  std::string description;  // optional
  std::vector<Value> items;  // optional
  std::map<std::string, Value> level2;  // optional
  std::map<std::string, Value> level3;  // optional
  std::map<std::string, Value> shippingAddress;  // optional
  std::map<std::string, Value> trace;  // optional
};

struct TransactionMetaCreateData {
  std::string account_id;
  std::map<std::string, Value> customer;  // optional
  std::string description;  // optional
  std::vector<Value> items;  // optional
  std::map<std::string, Value> level2;  // optional
  std::map<std::string, Value> level3;  // optional
  std::map<std::string, Value> shippingAddress;  // optional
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
