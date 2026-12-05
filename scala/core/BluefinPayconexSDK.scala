package voxgig.bluefinpayconexsdk.core

import java.util.{Map => JMap}

// BluefinPayconex SDK client. All transport and pipeline behaviour lives in the
// SdkClient base (core/SdkClient.scala); this class binds the API-specific
// entity accessors and the test-mode constructor.
class BluefinPayconexSDK(options: JMap[String, Object]) extends SdkClient(options) {

  def this() = this(null)


  /**
   * Returns a account entity bound to this client.
   * Idiomatic usage: client.account(null).list(null, null) or
   * client.account(null).load(java.util.Map.of("id", ...), null).
   */
  def account(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.AccountEntity(this, entopts)

  /**
   * Returns a account_updater_schedule_with_result entity bound to this client.
   * Idiomatic usage: client.accountUpdaterScheduleWithResult(null).list(null, null) or
   * client.accountUpdaterScheduleWithResult(null).load(java.util.Map.of("id", ...), null).
   */
  def accountUpdaterScheduleWithResult(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.AccountUpdaterScheduleWithResultEntity(this, entopts)

  /**
   * Returns a account_updater_subscription_with_result entity bound to this client.
   * Idiomatic usage: client.accountUpdaterSubscriptionWithResult(null).list(null, null) or
   * client.accountUpdaterSubscriptionWithResult(null).load(java.util.Map.of("id", ...), null).
   */
  def accountUpdaterSubscriptionWithResult(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.AccountUpdaterSubscriptionWithResultEntity(this, entopts)

  /**
   * Returns a account_updater_update entity bound to this client.
   * Idiomatic usage: client.accountUpdaterUpdate(null).list(null, null) or
   * client.accountUpdaterUpdate(null).load(java.util.Map.of("id", ...), null).
   */
  def accountUpdaterUpdate(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.AccountUpdaterUpdateEntity(this, entopts)

  /**
   * Returns a api_key entity bound to this client.
   * Idiomatic usage: client.apiKey(null).list(null, null) or
   * client.apiKey(null).load(java.util.Map.of("id", ...), null).
   */
  def apiKey(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.ApiKeyEntity(this, entopts)

  /**
   * Returns a api_key_scope entity bound to this client.
   * Idiomatic usage: client.apiKeyScope(null).list(null, null) or
   * client.apiKeyScope(null).load(java.util.Map.of("id", ...), null).
   */
  def apiKeyScope(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.ApiKeyScopeEntity(this, entopts)

  /**
   * Returns a apple_pay_merchant_detail entity bound to this client.
   * Idiomatic usage: client.applePayMerchantDetail(null).list(null, null) or
   * client.applePayMerchantDetail(null).load(java.util.Map.of("id", ...), null).
   */
  def applePayMerchantDetail(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.ApplePayMerchantDetailEntity(this, entopts)

  /**
   * Returns a apple_pay_session entity bound to this client.
   * Idiomatic usage: client.applePaySession(null).list(null, null) or
   * client.applePaySession(null).load(java.util.Map.of("id", ...), null).
   */
  def applePaySession(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.ApplePaySessionEntity(this, entopts)

  /**
   * Returns a dynamic_descriptor entity bound to this client.
   * Idiomatic usage: client.dynamicDescriptor(null).list(null, null) or
   * client.dynamicDescriptor(null).load(java.util.Map.of("id", ...), null).
   */
  def dynamicDescriptor(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.DynamicDescriptorEntity(this, entopts)

  /**
   * Returns a iframe entity bound to this client.
   * Idiomatic usage: client.iframe(null).list(null, null) or
   * client.iframe(null).load(java.util.Map.of("id", ...), null).
   */
  def iframe(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.IframeEntity(this, entopts)

  /**
   * Returns a iframe_instance entity bound to this client.
   * Idiomatic usage: client.iframeInstance(null).list(null, null) or
   * client.iframeInstance(null).load(java.util.Map.of("id", ...), null).
   */
  def iframeInstance(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.IframeInstanceEntity(this, entopts)

  /**
   * Returns a n3_d entity bound to this client.
   * Idiomatic usage: client.n3D(null).list(null, null) or
   * client.n3D(null).load(java.util.Map.of("id", ...), null).
   */
  def n3D(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.N3DEntity(this, entopts)

  /**
   * Returns a record entity bound to this client.
   * Idiomatic usage: client.record(null).list(null, null) or
   * client.record(null).load(java.util.Map.of("id", ...), null).
   */
  def record(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.RecordEntity(this, entopts)

  /**
   * Returns a subscription entity bound to this client.
   * Idiomatic usage: client.subscription(null).list(null, null) or
   * client.subscription(null).load(java.util.Map.of("id", ...), null).
   */
  def subscription(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.SubscriptionEntity(this, entopts)

  /**
   * Returns a three_d_secure_browser_authenticate entity bound to this client.
   * Idiomatic usage: client.threeDSecureBrowserAuthenticate(null).list(null, null) or
   * client.threeDSecureBrowserAuthenticate(null).load(java.util.Map.of("id", ...), null).
   */
  def threeDSecureBrowserAuthenticate(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.ThreeDSecureBrowserAuthenticateEntity(this, entopts)

  /**
   * Returns a three_d_secure_browser_init entity bound to this client.
   * Idiomatic usage: client.threeDSecureBrowserInit(null).list(null, null) or
   * client.threeDSecureBrowserInit(null).load(java.util.Map.of("id", ...), null).
   */
  def threeDSecureBrowserInit(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.ThreeDSecureBrowserInitEntity(this, entopts)

  /**
   * Returns a transaction_detail entity bound to this client.
   * Idiomatic usage: client.transactionDetail(null).list(null, null) or
   * client.transactionDetail(null).load(java.util.Map.of("id", ...), null).
   */
  def transactionDetail(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.TransactionDetailEntity(this, entopts)

  /**
   * Returns a transaction_meta entity bound to this client.
   * Idiomatic usage: client.transactionMeta(null).list(null, null) or
   * client.transactionMeta(null).load(java.util.Map.of("id", ...), null).
   */
  def transactionMeta(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.TransactionMetaEntity(this, entopts)

  /**
   * Returns a webhook entity bound to this client.
   * Idiomatic usage: client.webhook(null).list(null, null) or
   * client.webhook(null).load(java.util.Map.of("id", ...), null).
   */
  def webhook(entopts: java.util.Map[String, Object]): SdkEntity =
    new voxgig.bluefinpayconexsdk.entity.WebhookEntity(this, entopts)


}

object BluefinPayconexSDK {

  // testSDK builds a client in test mode: the test feature is activated,
  // installing the in-memory mock transport (no network activity).
  def testSDK(): BluefinPayconexSDK = testSDK(null, null)

  def testSDK(testopts: JMap[String, Object], sdkopts: JMap[String, Object]): BluefinPayconexSDK = {
    val sdk = new BluefinPayconexSDK(SdkClient.testOptions(testopts, sdkopts))
    sdk.mode = "test"
    sdk
  }
}
