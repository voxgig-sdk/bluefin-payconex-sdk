// The entities the codec and binary suites drive, and their binary handles; generated per model.

import Foundation

@testable import BluefinPayconexSdk

enum CodecEntities {
  // An entity's binary handle, whatever the entity's class.
  struct AnyHandle {
    let bytes: (VMap?, VMap?) throws -> Data
    let put: (Any, VMap?, VMap?) throws -> BluefinPayconexEntityBase
    let stream: (VMap?, VMap?) throws -> BinaryReadStream
    let pipe: (Any, VMap?, VMap?) throws -> BluefinPayconexEntityBase
    let save: (String, VMap?, VMap?) throws -> BluefinPayconexEntityBase
    let saveInto: (String, VMap?, VMap?) throws -> BluefinPayconexEntityBase
    let info: () throws -> VMap?
    let token: () throws -> VMap?
  }

  // An upload session entity's send(), token() and resume().
  struct AnySession {
    let send: (Any, VMap?, VMap?) throws -> BluefinPayconexEntityBase
    let token: () throws -> VMap
    let resume: (VMap) throws -> BluefinPayconexEntityBase
  }

  static let entities: [String: (BluefinPayconexSDK) -> BluefinPayconexEntityBase] = [
    "account": { $0.Account() },
    "account_updater_schedule_with_result": { $0.AccountUpdaterScheduleWithResult() },
    "account_updater_subscription_with_result": { $0.AccountUpdaterSubscriptionWithResult() },
    "account_updater_update": { $0.AccountUpdaterUpdate() },
    "api_key": { $0.ApiKey() },
    "api_key_scope": { $0.ApiKeyScope() },
    "apple_pay_merchant_detail": { $0.ApplePayMerchantDetail() },
    "apple_pay_session": { $0.ApplePaySession() },
    "dynamic_descriptor": { $0.DynamicDescriptor() },
    "iframe": { $0.Iframe() },
    "iframe_instance": { $0.IframeInstance() },
    "n3_d": { $0.N3D() },
    "record": { $0.Record() },
    "subscription": { $0.Subscription() },
    "three_d_secure_browser_authenticate": { $0.ThreeDSecureBrowserAuthenticate() },
    "three_d_secure_browser_init": { $0.ThreeDSecureBrowserInit() },
    "transaction_detail": { $0.TransactionDetail() },
    "transaction_meta": { $0.TransactionMeta() },
    "webhook": { $0.Webhook() },
  ]

  static func handle(_ entity: BluefinPayconexEntityBase, _ slot: String?) -> AnyHandle? {
    return nil
  }

  static func session(_ entity: BluefinPayconexEntityBase) -> AnySession? {
    return nil
  }
}
