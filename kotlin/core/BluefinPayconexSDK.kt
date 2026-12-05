package voxgig.bluefinpayconexsdk.core

/**
 * BluefinPayconex SDK client. All transport and pipeline behaviour lives in the
 * SdkClient base (core/SdkClient.kt); this class binds the API-specific
 * entity accessors and the test-mode constructor.
 */
class BluefinPayconexSDK(options: MutableMap<String, Any?>?) : SdkClient(options) {

  constructor() : this(null)


  /**
   * Returns a account entity bound to this client.
   * Idiomatic usage: client.account(null).list(null, null) or
   * client.account(null).load(mutableMapOf("id" to ...), null).
   */
  fun account(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.AccountEntity(this, entopts)
  }

  /**
   * Returns a account_updater_schedule_with_result entity bound to this client.
   * Idiomatic usage: client.accountUpdaterScheduleWithResult(null).list(null, null) or
   * client.accountUpdaterScheduleWithResult(null).load(mutableMapOf("id" to ...), null).
   */
  fun accountUpdaterScheduleWithResult(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.AccountUpdaterScheduleWithResultEntity(this, entopts)
  }

  /**
   * Returns a account_updater_subscription_with_result entity bound to this client.
   * Idiomatic usage: client.accountUpdaterSubscriptionWithResult(null).list(null, null) or
   * client.accountUpdaterSubscriptionWithResult(null).load(mutableMapOf("id" to ...), null).
   */
  fun accountUpdaterSubscriptionWithResult(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.AccountUpdaterSubscriptionWithResultEntity(this, entopts)
  }

  /**
   * Returns a account_updater_update entity bound to this client.
   * Idiomatic usage: client.accountUpdaterUpdate(null).list(null, null) or
   * client.accountUpdaterUpdate(null).load(mutableMapOf("id" to ...), null).
   */
  fun accountUpdaterUpdate(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.AccountUpdaterUpdateEntity(this, entopts)
  }

  /**
   * Returns a api_key entity bound to this client.
   * Idiomatic usage: client.apiKey(null).list(null, null) or
   * client.apiKey(null).load(mutableMapOf("id" to ...), null).
   */
  fun apiKey(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.ApiKeyEntity(this, entopts)
  }

  /**
   * Returns a api_key_scope entity bound to this client.
   * Idiomatic usage: client.apiKeyScope(null).list(null, null) or
   * client.apiKeyScope(null).load(mutableMapOf("id" to ...), null).
   */
  fun apiKeyScope(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.ApiKeyScopeEntity(this, entopts)
  }

  /**
   * Returns a apple_pay_merchant_detail entity bound to this client.
   * Idiomatic usage: client.applePayMerchantDetail(null).list(null, null) or
   * client.applePayMerchantDetail(null).load(mutableMapOf("id" to ...), null).
   */
  fun applePayMerchantDetail(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.ApplePayMerchantDetailEntity(this, entopts)
  }

  /**
   * Returns a apple_pay_session entity bound to this client.
   * Idiomatic usage: client.applePaySession(null).list(null, null) or
   * client.applePaySession(null).load(mutableMapOf("id" to ...), null).
   */
  fun applePaySession(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.ApplePaySessionEntity(this, entopts)
  }

  /**
   * Returns a dynamic_descriptor entity bound to this client.
   * Idiomatic usage: client.dynamicDescriptor(null).list(null, null) or
   * client.dynamicDescriptor(null).load(mutableMapOf("id" to ...), null).
   */
  fun dynamicDescriptor(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.DynamicDescriptorEntity(this, entopts)
  }

  /**
   * Returns a iframe entity bound to this client.
   * Idiomatic usage: client.iframe(null).list(null, null) or
   * client.iframe(null).load(mutableMapOf("id" to ...), null).
   */
  fun iframe(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.IframeEntity(this, entopts)
  }

  /**
   * Returns a iframe_instance entity bound to this client.
   * Idiomatic usage: client.iframeInstance(null).list(null, null) or
   * client.iframeInstance(null).load(mutableMapOf("id" to ...), null).
   */
  fun iframeInstance(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.IframeInstanceEntity(this, entopts)
  }

  /**
   * Returns a n3_d entity bound to this client.
   * Idiomatic usage: client.n3D(null).list(null, null) or
   * client.n3D(null).load(mutableMapOf("id" to ...), null).
   */
  fun n3D(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.N3DEntity(this, entopts)
  }

  /**
   * Returns a record entity bound to this client.
   * Idiomatic usage: client.record(null).list(null, null) or
   * client.record(null).load(mutableMapOf("id" to ...), null).
   */
  fun record(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.RecordEntity(this, entopts)
  }

  /**
   * Returns a subscription entity bound to this client.
   * Idiomatic usage: client.subscription(null).list(null, null) or
   * client.subscription(null).load(mutableMapOf("id" to ...), null).
   */
  fun subscription(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.SubscriptionEntity(this, entopts)
  }

  /**
   * Returns a three_d_secure_browser_authenticate entity bound to this client.
   * Idiomatic usage: client.threeDSecureBrowserAuthenticate(null).list(null, null) or
   * client.threeDSecureBrowserAuthenticate(null).load(mutableMapOf("id" to ...), null).
   */
  fun threeDSecureBrowserAuthenticate(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.ThreeDSecureBrowserAuthenticateEntity(this, entopts)
  }

  /**
   * Returns a three_d_secure_browser_init entity bound to this client.
   * Idiomatic usage: client.threeDSecureBrowserInit(null).list(null, null) or
   * client.threeDSecureBrowserInit(null).load(mutableMapOf("id" to ...), null).
   */
  fun threeDSecureBrowserInit(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.ThreeDSecureBrowserInitEntity(this, entopts)
  }

  /**
   * Returns a transaction_detail entity bound to this client.
   * Idiomatic usage: client.transactionDetail(null).list(null, null) or
   * client.transactionDetail(null).load(mutableMapOf("id" to ...), null).
   */
  fun transactionDetail(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.TransactionDetailEntity(this, entopts)
  }

  /**
   * Returns a transaction_meta entity bound to this client.
   * Idiomatic usage: client.transactionMeta(null).list(null, null) or
   * client.transactionMeta(null).load(mutableMapOf("id" to ...), null).
   */
  fun transactionMeta(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.TransactionMetaEntity(this, entopts)
  }

  /**
   * Returns a webhook entity bound to this client.
   * Idiomatic usage: client.webhook(null).list(null, null) or
   * client.webhook(null).load(mutableMapOf("id" to ...), null).
   */
  fun webhook(entopts: MutableMap<String, Any?>?): SdkEntity {
    return voxgig.bluefinpayconexsdk.entity.WebhookEntity(this, entopts)
  }


  companion object {
    // testSDK builds a client in test mode: the test feature is activated,
    // installing the in-memory mock transport (no network activity).
    fun testSDK(): BluefinPayconexSDK = testSDK(null, null)

    fun testSDK(
      testopts: MutableMap<String, Any?>?,
      sdkopts: MutableMap<String, Any?>?,
    ): BluefinPayconexSDK {
      val sdk = BluefinPayconexSDK(testOptions(testopts, sdkopts))
      sdk.mode = "test"
      return sdk
    }
  }
}
