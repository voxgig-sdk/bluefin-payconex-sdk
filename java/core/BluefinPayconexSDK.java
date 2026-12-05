package voxgig.bluefinpayconexsdk.core;

import java.util.Map;

/**
 * BluefinPayconex SDK client. All transport and pipeline behaviour lives in
 * the SdkClient base (core/SdkClient.java); this class binds the
 * API-specific entity accessors and the test-mode constructor.
 */
public class BluefinPayconexSDK extends SdkClient {

  public BluefinPayconexSDK() {
    this(null);
  }

  public BluefinPayconexSDK(Map<String, Object> options) {
    super(options);
  }


  /**
   * Returns a account entity bound to this client.
   * Idiomatic usage: client.account(null).list(null, null) or
   * client.account(null).load(Map.of("id", ...), null).
   */
  public SdkEntity account(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.AccountEntity(this, entopts);
  }

  /**
   * Returns a account_updater_schedule_with_result entity bound to this client.
   * Idiomatic usage: client.accountUpdaterScheduleWithResult(null).list(null, null) or
   * client.accountUpdaterScheduleWithResult(null).load(Map.of("id", ...), null).
   */
  public SdkEntity accountUpdaterScheduleWithResult(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.AccountUpdaterScheduleWithResultEntity(this, entopts);
  }

  /**
   * Returns a account_updater_subscription_with_result entity bound to this client.
   * Idiomatic usage: client.accountUpdaterSubscriptionWithResult(null).list(null, null) or
   * client.accountUpdaterSubscriptionWithResult(null).load(Map.of("id", ...), null).
   */
  public SdkEntity accountUpdaterSubscriptionWithResult(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.AccountUpdaterSubscriptionWithResultEntity(this, entopts);
  }

  /**
   * Returns a account_updater_update entity bound to this client.
   * Idiomatic usage: client.accountUpdaterUpdate(null).list(null, null) or
   * client.accountUpdaterUpdate(null).load(Map.of("id", ...), null).
   */
  public SdkEntity accountUpdaterUpdate(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.AccountUpdaterUpdateEntity(this, entopts);
  }

  /**
   * Returns a api_key entity bound to this client.
   * Idiomatic usage: client.apiKey(null).list(null, null) or
   * client.apiKey(null).load(Map.of("id", ...), null).
   */
  public SdkEntity apiKey(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.ApiKeyEntity(this, entopts);
  }

  /**
   * Returns a api_key_scope entity bound to this client.
   * Idiomatic usage: client.apiKeyScope(null).list(null, null) or
   * client.apiKeyScope(null).load(Map.of("id", ...), null).
   */
  public SdkEntity apiKeyScope(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.ApiKeyScopeEntity(this, entopts);
  }

  /**
   * Returns a apple_pay_merchant_detail entity bound to this client.
   * Idiomatic usage: client.applePayMerchantDetail(null).list(null, null) or
   * client.applePayMerchantDetail(null).load(Map.of("id", ...), null).
   */
  public SdkEntity applePayMerchantDetail(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.ApplePayMerchantDetailEntity(this, entopts);
  }

  /**
   * Returns a apple_pay_session entity bound to this client.
   * Idiomatic usage: client.applePaySession(null).list(null, null) or
   * client.applePaySession(null).load(Map.of("id", ...), null).
   */
  public SdkEntity applePaySession(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.ApplePaySessionEntity(this, entopts);
  }

  /**
   * Returns a dynamic_descriptor entity bound to this client.
   * Idiomatic usage: client.dynamicDescriptor(null).list(null, null) or
   * client.dynamicDescriptor(null).load(Map.of("id", ...), null).
   */
  public SdkEntity dynamicDescriptor(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.DynamicDescriptorEntity(this, entopts);
  }

  /**
   * Returns a iframe entity bound to this client.
   * Idiomatic usage: client.iframe(null).list(null, null) or
   * client.iframe(null).load(Map.of("id", ...), null).
   */
  public SdkEntity iframe(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.IframeEntity(this, entopts);
  }

  /**
   * Returns a iframe_instance entity bound to this client.
   * Idiomatic usage: client.iframeInstance(null).list(null, null) or
   * client.iframeInstance(null).load(Map.of("id", ...), null).
   */
  public SdkEntity iframeInstance(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.IframeInstanceEntity(this, entopts);
  }

  /**
   * Returns a n3_d entity bound to this client.
   * Idiomatic usage: client.n3D(null).list(null, null) or
   * client.n3D(null).load(Map.of("id", ...), null).
   */
  public SdkEntity n3D(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.N3DEntity(this, entopts);
  }

  /**
   * Returns a record entity bound to this client.
   * Idiomatic usage: client.record_(null).list(null, null) or
   * client.record_(null).load(Map.of("id", ...), null).
   */
  public SdkEntity record_(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.RecordEntity(this, entopts);
  }

  /**
   * Returns a subscription entity bound to this client.
   * Idiomatic usage: client.subscription(null).list(null, null) or
   * client.subscription(null).load(Map.of("id", ...), null).
   */
  public SdkEntity subscription(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.SubscriptionEntity(this, entopts);
  }

  /**
   * Returns a three_d_secure_browser_authenticate entity bound to this client.
   * Idiomatic usage: client.threeDSecureBrowserAuthenticate(null).list(null, null) or
   * client.threeDSecureBrowserAuthenticate(null).load(Map.of("id", ...), null).
   */
  public SdkEntity threeDSecureBrowserAuthenticate(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.ThreeDSecureBrowserAuthenticateEntity(this, entopts);
  }

  /**
   * Returns a three_d_secure_browser_init entity bound to this client.
   * Idiomatic usage: client.threeDSecureBrowserInit(null).list(null, null) or
   * client.threeDSecureBrowserInit(null).load(Map.of("id", ...), null).
   */
  public SdkEntity threeDSecureBrowserInit(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.ThreeDSecureBrowserInitEntity(this, entopts);
  }

  /**
   * Returns a transaction_detail entity bound to this client.
   * Idiomatic usage: client.transactionDetail(null).list(null, null) or
   * client.transactionDetail(null).load(Map.of("id", ...), null).
   */
  public SdkEntity transactionDetail(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.TransactionDetailEntity(this, entopts);
  }

  /**
   * Returns a transaction_meta entity bound to this client.
   * Idiomatic usage: client.transactionMeta(null).list(null, null) or
   * client.transactionMeta(null).load(Map.of("id", ...), null).
   */
  public SdkEntity transactionMeta(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.TransactionMetaEntity(this, entopts);
  }

  /**
   * Returns a webhook entity bound to this client.
   * Idiomatic usage: client.webhook(null).list(null, null) or
   * client.webhook(null).load(Map.of("id", ...), null).
   */
  public SdkEntity webhook(Map<String, Object> entopts) {
    return new voxgig.bluefinpayconexsdk.entity.WebhookEntity(this, entopts);
  }


  // testSDK builds a client in test mode: the test feature is activated,
  // installing the in-memory mock transport (no network activity).
  public static BluefinPayconexSDK testSDK() {
    return testSDK(null, null);
  }

  public static BluefinPayconexSDK testSDK(
      Map<String, Object> testopts, Map<String, Object> sdkopts) {
    BluefinPayconexSDK sdk = new BluefinPayconexSDK(SdkClient.testOptions(testopts, sdkopts));
    sdk.mode = "test";
    return sdk;
  }
}
