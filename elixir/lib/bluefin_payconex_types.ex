# Typed models for the BluefinPayconex SDK.
#
# GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
# params (op.<name>.points[].g.params[]). Member types come from the
# canonical type sentinels. The SDK carries data as string-keyed struct value
# nodes, so each alias is an open string-keyed map; the @typedoc member lists
# document the concrete shapes. Do not edit by hand.

defmodule BluefinPayconex.Types do
  @moduledoc """
  Documented shapes for the BluefinPayconex SDK entities and operation payloads.

  Every alias resolves to an open string-keyed map because the SDK carries
  data as string-keyed struct value nodes; consult each type's member list for
  the concrete field/param types.
  """

  @typedoc """
  Account entity data model.

  Members:
    * `"id"` — String.t() (optional)
  """
  @type account :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Account create.

  Members:
    * `"id"` — String.t() (required)
    * `"cards"` — any() (optional)
    * `"enabled"` — any() (optional)
    * `"periodDate"` — any() (optional)
    * `"periodId"` — any() (optional)
    * `"responseFormat"` — any() (optional)
    * `"tokens"` — any() (optional)
  """
  @type account_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  AccountUpdaterScheduleWithResult entity data model.

  Members:
    * `"createdAt"` — String.t() (required)
    * `"enabled"` — boolean() (required)
    * `"expiry"` — String.t() (optional)
    * `"id"` — String.t() (required)
    * `"mostRecentUpdate"` — map() (optional)
    * `"token"` — String.t() (required)
    * `"type"` — String.t() (required)
    * `"updatedAt"` — String.t() (required)
  """
  @type account_updater_schedule_with_result :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for AccountUpdaterScheduleWithResult list.

  Members:
    * `"account_id"` — String.t() (required)
    * `"schedule_id"` — String.t() (required)
  """
  @type account_updater_schedule_with_result_list_match :: %{optional(String.t()) => any()}

  @typedoc """
  AccountUpdaterSubscriptionWithResult entity data model.

  Members:
    * `"account_updater_pan_updates"` — list() (optional)
    * `"createdAt"` — String.t() (optional)
    * `"enabled"` — boolean() (optional)
    * `"id"` — String.t() (optional)
    * `"periodDate"` — String.t() (optional)
    * `"periodId"` — String.t() (optional)
    * `"records"` — list() (optional)
    * `"responseFormat"` — String.t() (optional)
    * `"templateRef"` — String.t() (optional)
    * `"updatedAt"` — String.t() (optional)
  """
  @type account_updater_subscription_with_result :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for AccountUpdaterSubscriptionWithResult create.

  Members:
    * `"account_id"` — String.t() (required)
    * `"subscription_id"` — String.t() (required)
    * `"account_updater_pan_updates"` — list() (optional)
  """
  @type account_updater_subscription_with_result_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  AccountUpdaterUpdate entity data model.

  Members:
    * `"accountUpdaterScheduleRecordId"` — String.t() (optional)
    * `"format"` — String.t() (optional)
    * `"id"` — String.t() (optional)
    * `"newExpiry"` — String.t() (optional)
    * `"newToken"` — String.t() (optional)
    * `"oldExpiry"` — String.t() (optional)
    * `"oldToken"` — String.t() (optional)
    * `"recurringSchedules"` — list() (optional)
    * `"status"` — String.t() (optional)
    * `"updateId"` — String.t() (optional)
    * `"updatedAt"` — String.t() (optional)
  """
  @type account_updater_update :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for AccountUpdaterUpdate list.

  Members:
    * `"account_id"` — String.t() (required)
    * `"update_id"` — String.t() (required)
  """
  @type account_updater_update_list_match :: %{optional(String.t()) => any()}

  @typedoc """
  ApiKey entity data model.

  Members:
    * `"accounts"` — list() (optional)
    * `"enabled"` — boolean() (optional)
    * `"expiresAt"` — String.t() (optional)
    * `"expiresIn"` — String.t() (optional)
    * `"id"` — String.t() (optional)
    * `"label"` — String.t() (optional)
    * `"methods"` — list() (optional)
    * `"scopes"` — list() (optional)
    * `"secret"` — String.t() (optional)
  """
  @type api_key :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for ApiKey load.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
  """
  @type api_key_load_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for ApiKey list.

  Members:
    * `"account_id"` — String.t() (required)
    * `"limit"` — integer() (optional)
    * `"page"` — integer() (optional)
    * `"query"` — String.t() (optional)
  """
  @type api_key_list_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for ApiKey create.

  Members:
    * `"account_id"` — String.t() (required)
    * `"accounts"` — list() (optional)
    * `"enabled"` — boolean() (optional)
    * `"expiresAt"` — String.t() (optional)
    * `"expiresIn"` — String.t() (optional)
    * `"label"` — String.t() (required)
    * `"methods"` — list() (optional)
    * `"scopes"` — list() (required)
  """
  @type api_key_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for ApiKey update.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
    * `"accounts"` — list() (optional)
    * `"enabled"` — boolean() (optional)
    * `"expiresAt"` — String.t() (optional)
    * `"expiresIn"` — String.t() (optional)
    * `"label"` — String.t() (optional)
    * `"methods"` — list() (optional)
    * `"scopes"` — list() (optional)
  """
  @type api_key_update_data :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for ApiKey remove.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
  """
  @type api_key_remove_match :: %{optional(String.t()) => any()}

  @typedoc """
  ApiKeyScope entity data model.

  Members:
    * `"category"` — String.t() (optional)
    * `"description"` — String.t() (optional)
    * `"enabled"` — boolean() (optional)
    * `"level"` — integer() (optional)
    * `"scope"` — String.t() (optional)
  """
  @type api_key_scope :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for ApiKeyScope list.

  Members:
    * `"category"` — String.t() (optional)
    * `"description"` — String.t() (optional)
    * `"enabled"` — boolean() (optional)
    * `"level"` — integer() (optional)
    * `"scope"` — String.t() (optional)
  """
  @type api_key_scope_list_match :: %{optional(String.t()) => any()}

  @typedoc """
  ApplePayMerchantDetail entity data model.

  Members:
    * `"domains"` — list() (required)
    * `"merchantUrl"` — String.t() (required)
    * `"partnerMerchantName"` — String.t() (optional)
    * `"payconexAccountId"` — String.t() (required)
  """
  @type apple_pay_merchant_detail :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for ApplePayMerchantDetail load.

  Members:
    * `"account_id"` — integer() (required)
  """
  @type apple_pay_merchant_detail_load_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for ApplePayMerchantDetail create.

  Members:
    * `"account_id"` — integer() (required)
    * `"domains"` — list() (required)
    * `"merchantUrl"` — String.t() (optional)
  """
  @type apple_pay_merchant_detail_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  ApplePaySession entity data model.

  Members:
    * `"displayName"` — String.t() (optional)
    * `"display_name"` — String.t() (optional)
    * `"domainName"` — String.t() (optional)
    * `"epochTimestamp"` — integer() (optional)
    * `"expiresAt"` — integer() (optional)
    * `"merchantIdentifier"` — String.t() (optional)
    * `"merchantSessionIdentifier"` — String.t() (optional)
    * `"nonce"` — integer() (optional)
    * `"operationalAnalyticsIdentifier"` — String.t() (optional)
    * `"referrer"` — String.t() (required)
    * `"retries"` — integer() (optional)
    * `"signature"` — String.t() (optional)
  """
  @type apple_pay_session :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for ApplePaySession create.

  Members:
    * `"account_id"` — integer() (required)
    * `"display_name"` — String.t() (optional)
    * `"referrer"` — String.t() (required)
  """
  @type apple_pay_session_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  DynamicDescriptor entity data model.

  Members:
    * `"city"` — String.t() (optional)
    * `"descriptor"` — String.t() (optional)
    * `"id"` — String.t() (optional)
    * `"name"` — String.t() (optional)
    * `"state"` — String.t() (optional)
  """
  @type dynamic_descriptor :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for DynamicDescriptor load.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
  """
  @type dynamic_descriptor_load_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for DynamicDescriptor list.

  Members:
    * `"account_id"` — String.t() (required)
    * `"limit"` — integer() (optional)
    * `"page"` — integer() (optional)
    * `"query"` — String.t() (optional)
  """
  @type dynamic_descriptor_list_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for DynamicDescriptor create.

  Members:
    * `"account_id"` — String.t() (required)
    * `"city"` — String.t() (required)
    * `"descriptor"` — String.t() (required)
    * `"name"` — String.t() (required)
    * `"state"` — String.t() (required)
  """
  @type dynamic_descriptor_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for DynamicDescriptor update.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
    * `"city"` — String.t() (optional)
    * `"descriptor"` — String.t() (optional)
    * `"name"` — String.t() (optional)
    * `"state"` — String.t() (optional)
  """
  @type dynamic_descriptor_update_data :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for DynamicDescriptor remove.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
  """
  @type dynamic_descriptor_remove_match :: %{optional(String.t()) => any()}

  @typedoc """
  Iframe entity data model.

  Members:
    * `"achSettings"` — map() (optional)
    * `"allowedParentDomains"` — list() (required)
    * `"allowedPaymentMethods"` — list() (required)
    * `"cardSettings"` — map() (optional)
    * `"clickToPaySettings"` — map() (optional)
    * `"currency"` — String.t() (optional)
    * `"id"` — String.t() (optional)
    * `"label"` — String.t() (required)
    * `"language"` — String.t() (optional)
    * `"timeout"` — float() (optional)
  """
  @type iframe :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Iframe load.

  Members:
    * `"account_id"` — String.t() (required)
    * `"iframe_id"` — String.t() (required)
  """
  @type iframe_load_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Iframe list.

  Members:
    * `"account_id"` — String.t() (required)
  """
  @type iframe_list_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Iframe create.

  Members:
    * `"account_id"` — String.t() (required)
    * `"achSettings"` — map() (optional)
    * `"allowedParentDomains"` — list() (required)
    * `"allowedPaymentMethods"` — list() (required)
    * `"cardSettings"` — map() (optional)
    * `"clickToPaySettings"` — map() (optional)
    * `"currency"` — String.t() (optional)
    * `"label"` — String.t() (required)
    * `"language"` — String.t() (optional)
    * `"timeout"` — float() (optional)
  """
  @type iframe_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Iframe update.

  Members:
    * `"account_id"` — String.t() (required)
    * `"iframe_id"` — String.t() (required)
    * `"achSettings"` — map() (optional)
    * `"allowedParentDomains"` — list() (optional)
    * `"allowedPaymentMethods"` — list() (optional)
    * `"cardSettings"` — map() (optional)
    * `"clickToPaySettings"` — map() (optional)
    * `"currency"` — String.t() (optional)
    * `"label"` — String.t() (optional)
    * `"language"` — String.t() (optional)
    * `"timeout"` — float() (optional)
  """
  @type iframe_update_data :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Iframe remove.

  Members:
    * `"account_id"` — String.t() (required)
    * `"iframe_id"` — String.t() (required)
  """
  @type iframe_remove_match :: %{optional(String.t()) => any()}

  @typedoc """
  IframeInstance entity data model.

  Members:
    * `"amount"` — String.t() (optional)
    * `"currency"` — String.t() (optional)
    * `"customer"` — map() (optional)
    * `"id"` — String.t() (optional)
    * `"initializeTransaction"` — boolean() (optional)
    * `"label"` — String.t() (required)
    * `"language"` — String.t() (optional)
    * `"reference"` — String.t() (optional)
    * `"timeout"` — float() (optional)
    * `"tokens"` — list() (optional)
  """
  @type iframe_instance :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for IframeInstance load.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
    * `"payment_iframe_id"` — String.t() (required)
  """
  @type iframe_instance_load_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for IframeInstance create.

  Members:
    * `"account_id"` — String.t() (required)
    * `"payment_iframe_id"` — String.t() (required)
    * `"amount"` — String.t() (optional)
    * `"currency"` — String.t() (optional)
    * `"customer"` — map() (optional)
    * `"initializeTransaction"` — boolean() (optional)
    * `"label"` — String.t() (required)
    * `"language"` — String.t() (optional)
    * `"reference"` — String.t() (optional)
    * `"timeout"` — float() (optional)
    * `"tokens"` — list() (optional)
  """
  @type iframe_instance_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  N3D entity data model.
  """
  @type n3_d :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for N3D load.

  Members:
    * `"account_id"` — String.t() (required)
    * `"resource_id"` — String.t() (required)
  """
  @type n3_d_load_match :: %{optional(String.t()) => any()}

  @typedoc """
  Record entity data model.

  Members:
    * `"id"` — String.t() (optional)
  """
  @type record_type :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Record remove.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
    * `"subscription_id"` — String.t() (required)
  """
  @type record_remove_match :: %{optional(String.t()) => any()}

  @typedoc """
  Subscription entity data model.

  Members:
    * `"createdAt"` — String.t() (optional)
    * `"enabled"` — boolean() (optional)
    * `"id"` — String.t() (optional)
    * `"periodDate"` — String.t() (optional)
    * `"periodId"` — String.t() (optional)
    * `"records"` — list() (optional)
    * `"responseFormat"` — String.t() (optional)
    * `"templateRef"` — String.t() (optional)
    * `"updatedAt"` — String.t() (optional)
  """
  @type subscription :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Subscription load.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
  """
  @type subscription_load_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Subscription update.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
    * `"enabled"` — boolean() (optional)
    * `"periodDate"` — String.t() (optional)
    * `"periodId"` — String.t() (optional)
    * `"responseFormat"` — String.t() (optional)
  """
  @type subscription_update_data :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Subscription remove.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
  """
  @type subscription_remove_match :: %{optional(String.t()) => any()}

  @typedoc """
  ThreeDSecureBrowserAuthenticate entity data model.

  Members:
    * `"browser"` — map() (optional)
    * `"card"` — map() (optional)
    * `"challenge"` — map() (optional)
    * `"customer"` — map() | nil (optional)
    * `"purchase"` — map() (optional)
    * `"serverTransactionID"` — String.t() (optional)
    * `"shipping"` — map() (optional)
    * `"status"` — String.t() (optional)
    * `"threeDSecureChallengeIndicator"` — String.t() (optional)
    * `"threeDSecureId"` — String.t() (optional)
    * `"trace"` — map() (optional)
  """
  @type three_d_secure_browser_authenticate :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for ThreeDSecureBrowserAuthenticate create.

  Members:
    * `"account_id"` — String.t() (required)
    * `"resource_id"` — String.t() (required)
    * `"browser"` — map() (optional)
    * `"card"` — map() (optional)
    * `"customer"` — map() | nil (optional)
    * `"purchase"` — map() (optional)
    * `"shipping"` — map() (optional)
    * `"threeDSecureChallengeIndicator"` — String.t() (optional)
    * `"trace"` — map() (optional)
  """
  @type three_d_secure_browser_authenticate_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  ThreeDSecureBrowserInit entity data model.

  Members:
    * `"acsResultUrl"` — String.t() | nil (optional)
    * `"acsUrl"` — String.t() | nil (optional)
    * `"cvv"` — String.t() (optional)
    * `"expiry"` — String.t() (required)
    * `"pan"` — String.t() (required)
    * `"paymentDetailsReference"` — String.t() (optional)
    * `"serverTransactionID"` — String.t() (optional)
    * `"status"` — String.t() (optional)
    * `"threeDSecureData"` — String.t() (optional)
    * `"threeDSecureId"` — String.t() (optional)
  """
  @type three_d_secure_browser_init :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for ThreeDSecureBrowserInit create.

  Members:
    * `"account_id"` — String.t() (required)
    * `"cvv"` — String.t() (optional)
    * `"expiry"` — String.t() (required)
    * `"pan"` — String.t() (required)
  """
  @type three_d_secure_browser_init_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  TransactionDetail entity data model.

  Members:
    * `"amounts"` — map() (optional)
    * `"auth"` — map() (optional)
    * `"card"` — map() (optional)
    * `"customer"` — map() (optional)
    * `"description"` — String.t() (optional)
    * `"id"` — String.t() (optional)
    * `"items"` — list() (optional)
    * `"level2"` — map() (optional)
    * `"level3"` — map() (optional)
    * `"overrides"` — map() (optional)
    * `"shippingAddress"` — map() (optional)
    * `"status"` — String.t() (required)
    * `"timestamp"` — String.t() (optional)
    * `"trace"` — map() (optional)
  """
  @type transaction_detail :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for TransactionDetail load.

  Members:
    * `"account_id"` — String.t() (required)
    * `"transaction_id"` — String.t() (required)
  """
  @type transaction_detail_load_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for TransactionDetail update.

  Members:
    * `"account_id"` — String.t() (required)
    * `"transaction_id"` — String.t() (required)
    * `"customer"` — map() (optional)
    * `"description"` — String.t() (optional)
    * `"items"` — list() (optional)
    * `"level3"` — map() (optional)
    * `"overrides"` — map() (optional)
    * `"shippingAddress"` — map() (optional)
  """
  @type transaction_detail_update_data :: %{optional(String.t()) => any()}

  @typedoc """
  TransactionMeta entity data model.

  Members:
    * `"customer"` — map() (optional)
    * `"description"` — String.t() (optional)
    * `"items"` — list() (optional)
    * `"level2"` — map() (optional)
    * `"level3"` — map() (optional)
    * `"shippingAddress"` — map() (optional)
    * `"trace"` — map() (optional)
  """
  @type transaction_meta :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for TransactionMeta create.

  Members:
    * `"account_id"` — String.t() (required)
    * `"customer"` — map() (optional)
    * `"description"` — String.t() (optional)
    * `"items"` — list() (optional)
    * `"level2"` — map() (optional)
    * `"level3"` — map() (optional)
    * `"shippingAddress"` — map() (optional)
    * `"trace"` — map() (optional)
  """
  @type transaction_meta_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  Webhook entity data model.

  Members:
    * `"event"` — String.t() (required)
    * `"id"` — String.t() (optional)
    * `"url"` — String.t() (required)
  """
  @type webhook :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Webhook load.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
  """
  @type webhook_load_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Webhook list.

  Members:
    * `"account_id"` — String.t() (required)
  """
  @type webhook_list_match :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Webhook create.

  Members:
    * `"account_id"` — String.t() (required)
    * `"event"` — String.t() (required)
    * `"url"` — String.t() (required)
  """
  @type webhook_create_data :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Webhook update.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
    * `"event"` — String.t() (optional)
    * `"url"` — String.t() (optional)
  """
  @type webhook_update_data :: %{optional(String.t()) => any()}

  @typedoc """
  Request payload for Webhook remove.

  Members:
    * `"account_id"` — String.t() (required)
    * `"id"` — String.t() (required)
  """
  @type webhook_remove_match :: %{optional(String.t()) => any()}

end
