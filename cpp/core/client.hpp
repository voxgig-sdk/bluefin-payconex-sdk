// BluefinPayconex SDK client. All transport and pipeline behaviour lives in the
// SdkClient base (core/types.hpp); this class binds the API-specific entity
// accessors and the test-mode constructor.

#ifndef SDK_CORE_CLIENT_HPP
#define SDK_CORE_CLIENT_HPP

#include <memory>

#include "../core/types.hpp"
#include "../entity/entities.hpp"

namespace sdk {

class BluefinPayconexSDK : public SdkClient {
public:
  explicit BluefinPayconexSDK(Value options = Value::undef()) : SdkClient(options) {}


  // Account entity bound to this client.
  std::shared_ptr<AccountEntity> account(Value entopts = Value::undef()) {
    return std::make_shared<AccountEntity>(this, entopts);
  }

  // AccountUpdaterScheduleWithResult entity bound to this client.
  std::shared_ptr<AccountUpdaterScheduleWithResultEntity> account_updater_schedule_with_result(Value entopts = Value::undef()) {
    return std::make_shared<AccountUpdaterScheduleWithResultEntity>(this, entopts);
  }

  // AccountUpdaterSubscriptionWithResult entity bound to this client.
  std::shared_ptr<AccountUpdaterSubscriptionWithResultEntity> account_updater_subscription_with_result(Value entopts = Value::undef()) {
    return std::make_shared<AccountUpdaterSubscriptionWithResultEntity>(this, entopts);
  }

  // AccountUpdaterUpdate entity bound to this client.
  std::shared_ptr<AccountUpdaterUpdateEntity> account_updater_update(Value entopts = Value::undef()) {
    return std::make_shared<AccountUpdaterUpdateEntity>(this, entopts);
  }

  // ApiKey entity bound to this client.
  std::shared_ptr<ApiKeyEntity> api_key(Value entopts = Value::undef()) {
    return std::make_shared<ApiKeyEntity>(this, entopts);
  }

  // ApiKeyScope entity bound to this client.
  std::shared_ptr<ApiKeyScopeEntity> api_key_scope(Value entopts = Value::undef()) {
    return std::make_shared<ApiKeyScopeEntity>(this, entopts);
  }

  // ApplePayMerchantDetail entity bound to this client.
  std::shared_ptr<ApplePayMerchantDetailEntity> apple_pay_merchant_detail(Value entopts = Value::undef()) {
    return std::make_shared<ApplePayMerchantDetailEntity>(this, entopts);
  }

  // ApplePaySession entity bound to this client.
  std::shared_ptr<ApplePaySessionEntity> apple_pay_session(Value entopts = Value::undef()) {
    return std::make_shared<ApplePaySessionEntity>(this, entopts);
  }

  // DynamicDescriptor entity bound to this client.
  std::shared_ptr<DynamicDescriptorEntity> dynamic_descriptor(Value entopts = Value::undef()) {
    return std::make_shared<DynamicDescriptorEntity>(this, entopts);
  }

  // Iframe entity bound to this client.
  std::shared_ptr<IframeEntity> iframe(Value entopts = Value::undef()) {
    return std::make_shared<IframeEntity>(this, entopts);
  }

  // IframeInstance entity bound to this client.
  std::shared_ptr<IframeInstanceEntity> iframe_instance(Value entopts = Value::undef()) {
    return std::make_shared<IframeInstanceEntity>(this, entopts);
  }

  // N3D entity bound to this client.
  std::shared_ptr<N3DEntity> n3_d(Value entopts = Value::undef()) {
    return std::make_shared<N3DEntity>(this, entopts);
  }

  // Record entity bound to this client.
  std::shared_ptr<RecordEntity> record(Value entopts = Value::undef()) {
    return std::make_shared<RecordEntity>(this, entopts);
  }

  // Subscription entity bound to this client.
  std::shared_ptr<SubscriptionEntity> subscription(Value entopts = Value::undef()) {
    return std::make_shared<SubscriptionEntity>(this, entopts);
  }

  // ThreeDSecureBrowserAuthenticate entity bound to this client.
  std::shared_ptr<ThreeDSecureBrowserAuthenticateEntity> three_d_secure_browser_authenticate(Value entopts = Value::undef()) {
    return std::make_shared<ThreeDSecureBrowserAuthenticateEntity>(this, entopts);
  }

  // ThreeDSecureBrowserInit entity bound to this client.
  std::shared_ptr<ThreeDSecureBrowserInitEntity> three_d_secure_browser_init(Value entopts = Value::undef()) {
    return std::make_shared<ThreeDSecureBrowserInitEntity>(this, entopts);
  }

  // TransactionDetail entity bound to this client.
  std::shared_ptr<TransactionDetailEntity> transaction_detail(Value entopts = Value::undef()) {
    return std::make_shared<TransactionDetailEntity>(this, entopts);
  }

  // TransactionMeta entity bound to this client.
  std::shared_ptr<TransactionMetaEntity> transaction_meta(Value entopts = Value::undef()) {
    return std::make_shared<TransactionMetaEntity>(this, entopts);
  }

  // Webhook entity bound to this client.
  std::shared_ptr<WebhookEntity> webhook(Value entopts = Value::undef()) {
    return std::make_shared<WebhookEntity>(this, entopts);
  }

  // By name, for code that knows no entity (the codec suite); null for none.
  SdkEntityPtr entityByName(const std::string& name, Value entopts = Value::undef()) {
    if ("account" == name) return std::make_shared<AccountEntity>(this, entopts);
    if ("account_updater_schedule_with_result" == name) return std::make_shared<AccountUpdaterScheduleWithResultEntity>(this, entopts);
    if ("account_updater_subscription_with_result" == name) return std::make_shared<AccountUpdaterSubscriptionWithResultEntity>(this, entopts);
    if ("account_updater_update" == name) return std::make_shared<AccountUpdaterUpdateEntity>(this, entopts);
    if ("api_key" == name) return std::make_shared<ApiKeyEntity>(this, entopts);
    if ("api_key_scope" == name) return std::make_shared<ApiKeyScopeEntity>(this, entopts);
    if ("apple_pay_merchant_detail" == name) return std::make_shared<ApplePayMerchantDetailEntity>(this, entopts);
    if ("apple_pay_session" == name) return std::make_shared<ApplePaySessionEntity>(this, entopts);
    if ("dynamic_descriptor" == name) return std::make_shared<DynamicDescriptorEntity>(this, entopts);
    if ("iframe" == name) return std::make_shared<IframeEntity>(this, entopts);
    if ("iframe_instance" == name) return std::make_shared<IframeInstanceEntity>(this, entopts);
    if ("n3_d" == name) return std::make_shared<N3DEntity>(this, entopts);
    if ("record" == name) return std::make_shared<RecordEntity>(this, entopts);
    if ("subscription" == name) return std::make_shared<SubscriptionEntity>(this, entopts);
    if ("three_d_secure_browser_authenticate" == name) return std::make_shared<ThreeDSecureBrowserAuthenticateEntity>(this, entopts);
    if ("three_d_secure_browser_init" == name) return std::make_shared<ThreeDSecureBrowserInitEntity>(this, entopts);
    if ("transaction_detail" == name) return std::make_shared<TransactionDetailEntity>(this, entopts);
    if ("transaction_meta" == name) return std::make_shared<TransactionMetaEntity>(this, entopts);
    if ("webhook" == name) return std::make_shared<WebhookEntity>(this, entopts);
    (void)entopts;
    return nullptr;
  }


  // testSDK builds a client in test mode: the test feature is activated,
  // installing the in-memory mock transport (no network activity).
  static std::shared_ptr<BluefinPayconexSDK> testSDK() {
    return testSDK(Value::undef(), Value::undef());
  }

  static std::shared_ptr<BluefinPayconexSDK> testSDK(Value testopts, Value sdkopts) {
    auto sdk = std::make_shared<BluefinPayconexSDK>(SdkClient::testOptions(testopts, sdkopts));
    sdk->mode = "test";
    return sdk;
  }

  // Convenience no-arg constructor.
  static std::shared_ptr<BluefinPayconexSDK> create() {
    return std::make_shared<BluefinPayconexSDK>(Value::undef());
  }
};

using BluefinPayconexSDKPtr = std::shared_ptr<BluefinPayconexSDK>;

} // namespace sdk

#endif // SDK_CORE_CLIENT_HPP
