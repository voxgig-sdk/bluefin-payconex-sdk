# frozen_string_literal: true

# Typed models for the BluefinPayconex SDK.
#
# GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
# params (op.<name>.points[].g.params[]). Member types come from the
# canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
# @voxgig/apidef VALID_CANON). Ruby types are unenforced; these YARD
# annotations document the shapes. Do not edit by hand.

# AccountUpdater entity data model.
class AccountUpdater
end

# Request payload for AccountUpdater#remove.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] record_id
#   @return [String, nil]
#
# @!attribute [rw] subscription_id
#   @return [String]
AccountUpdaterRemoveMatch = Struct.new(
  :account_id,
  :record_id,
  :subscription_id,
  keyword_init: true
)

# AccountUpdaterSchedule entity data model.
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] periodDate
#   @return [String, nil]
#
# @!attribute [rw] periodId
#   @return [String]
#
# @!attribute [rw] responseFormat
#   @return [String, nil]
#
# @!attribute [rw] tokens
#   @return [Array]
AccountUpdaterSchedule = Struct.new(
  :enabled,
  :periodDate,
  :periodId,
  :responseFormat,
  :tokens,
  keyword_init: true
)

# Request payload for AccountUpdaterSchedule#create.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] periodDate
#   @return [String, nil]
#
# @!attribute [rw] periodId
#   @return [String]
#
# @!attribute [rw] responseFormat
#   @return [String, nil]
#
# @!attribute [rw] tokens
#   @return [Array]
AccountUpdaterScheduleCreateData = Struct.new(
  :account_id,
  :enabled,
  :periodDate,
  :periodId,
  :responseFormat,
  :tokens,
  keyword_init: true
)

# AccountUpdaterScheduleWithResult entity data model.
#
# @!attribute [rw] cards
#   @return [Array]
#
# @!attribute [rw] createdAt
#   @return [String]
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] expiry
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String]
#
# @!attribute [rw] mostRecentUpdate
#   @return [Hash, nil]
#
# @!attribute [rw] periodDate
#   @return [String, nil]
#
# @!attribute [rw] periodId
#   @return [String]
#
# @!attribute [rw] responseFormat
#   @return [String, nil]
#
# @!attribute [rw] token
#   @return [String]
#
# @!attribute [rw] tokens
#   @return [Array]
#
# @!attribute [rw] type
#   @return [String]
#
# @!attribute [rw] updatedAt
#   @return [String]
AccountUpdaterScheduleWithResult = Struct.new(
  :cards,
  :createdAt,
  :enabled,
  :expiry,
  :id,
  :mostRecentUpdate,
  :periodDate,
  :periodId,
  :responseFormat,
  :token,
  :tokens,
  :type,
  :updatedAt,
  keyword_init: true
)

# Request payload for AccountUpdaterScheduleWithResult#list.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] schedule_id
#   @return [String]
AccountUpdaterScheduleWithResultListMatch = Struct.new(
  :account_id,
  :schedule_id,
  keyword_init: true
)

# Request payload for AccountUpdaterScheduleWithResult#create.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] cards
#   @return [Array]
#
# @!attribute [rw] createdAt
#   @return [String]
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] expiry
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String]
#
# @!attribute [rw] mostRecentUpdate
#   @return [Hash, nil]
#
# @!attribute [rw] periodDate
#   @return [String, nil]
#
# @!attribute [rw] periodId
#   @return [String]
#
# @!attribute [rw] responseFormat
#   @return [String, nil]
#
# @!attribute [rw] token
#   @return [String]
#
# @!attribute [rw] tokens
#   @return [Array]
#
# @!attribute [rw] type
#   @return [String]
#
# @!attribute [rw] updatedAt
#   @return [String]
AccountUpdaterScheduleWithResultCreateData = Struct.new(
  :account_id,
  :cards,
  :createdAt,
  :enabled,
  :expiry,
  :id,
  :mostRecentUpdate,
  :periodDate,
  :periodId,
  :responseFormat,
  :token,
  :tokens,
  :type,
  :updatedAt,
  keyword_init: true
)

# AccountUpdaterSubscriptionWithResult entity data model.
#
# @!attribute [rw] account_updater_pan_updates
#   @return [Array, nil]
#
# @!attribute [rw] account_updater_shieldconex_updates
#   @return [Array, nil]
#
# @!attribute [rw] account_updater_token_updates
#   @return [Array, nil]
#
# @!attribute [rw] createdAt
#   @return [String, nil]
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] periodDate
#   @return [String, nil]
#
# @!attribute [rw] periodId
#   @return [String, nil]
#
# @!attribute [rw] records
#   @return [Array, nil]
#
# @!attribute [rw] responseFormat
#   @return [String, nil]
#
# @!attribute [rw] templateRef
#   @return [String, nil]
#
# @!attribute [rw] updatedAt
#   @return [String, nil]
AccountUpdaterSubscriptionWithResult = Struct.new(
  :account_updater_pan_updates,
  :account_updater_shieldconex_updates,
  :account_updater_token_updates,
  :createdAt,
  :enabled,
  :id,
  :periodDate,
  :periodId,
  :records,
  :responseFormat,
  :templateRef,
  :updatedAt,
  keyword_init: true
)

# Request payload for AccountUpdaterSubscriptionWithResult#load.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] subscription_id
#   @return [String]
AccountUpdaterSubscriptionWithResultLoadMatch = Struct.new(
  :account_id,
  :subscription_id,
  keyword_init: true
)

# Request payload for AccountUpdaterSubscriptionWithResult#create.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] subscription_id
#   @return [String]
#
# @!attribute [rw] account_updater_pan_updates
#   @return [Array, nil]
#
# @!attribute [rw] account_updater_shieldconex_updates
#   @return [Array, nil]
#
# @!attribute [rw] account_updater_token_updates
#   @return [Array, nil]
#
# @!attribute [rw] createdAt
#   @return [String, nil]
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] periodDate
#   @return [String, nil]
#
# @!attribute [rw] periodId
#   @return [String, nil]
#
# @!attribute [rw] records
#   @return [Array, nil]
#
# @!attribute [rw] responseFormat
#   @return [String, nil]
#
# @!attribute [rw] templateRef
#   @return [String, nil]
#
# @!attribute [rw] updatedAt
#   @return [String, nil]
AccountUpdaterSubscriptionWithResultCreateData = Struct.new(
  :account_id,
  :subscription_id,
  :account_updater_pan_updates,
  :account_updater_shieldconex_updates,
  :account_updater_token_updates,
  :createdAt,
  :enabled,
  :id,
  :periodDate,
  :periodId,
  :records,
  :responseFormat,
  :templateRef,
  :updatedAt,
  keyword_init: true
)

# Request payload for AccountUpdaterSubscriptionWithResult#update.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] subscription_id
#   @return [String]
#
# @!attribute [rw] account_updater_pan_updates
#   @return [Array, nil]
#
# @!attribute [rw] account_updater_shieldconex_updates
#   @return [Array, nil]
#
# @!attribute [rw] account_updater_token_updates
#   @return [Array, nil]
#
# @!attribute [rw] createdAt
#   @return [String, nil]
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] periodDate
#   @return [String, nil]
#
# @!attribute [rw] periodId
#   @return [String, nil]
#
# @!attribute [rw] records
#   @return [Array, nil]
#
# @!attribute [rw] responseFormat
#   @return [String, nil]
#
# @!attribute [rw] templateRef
#   @return [String, nil]
#
# @!attribute [rw] updatedAt
#   @return [String, nil]
AccountUpdaterSubscriptionWithResultUpdateData = Struct.new(
  :account_id,
  :subscription_id,
  :account_updater_pan_updates,
  :account_updater_shieldconex_updates,
  :account_updater_token_updates,
  :createdAt,
  :enabled,
  :id,
  :periodDate,
  :periodId,
  :records,
  :responseFormat,
  :templateRef,
  :updatedAt,
  keyword_init: true
)

# AccountUpdaterUpdate entity data model.
#
# @!attribute [rw] accountUpdaterScheduleRecordId
#   @return [String, nil]
#
# @!attribute [rw] format
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] newExpiry
#   @return [String, nil]
#
# @!attribute [rw] newToken
#   @return [String, nil]
#
# @!attribute [rw] oldExpiry
#   @return [String, nil]
#
# @!attribute [rw] oldToken
#   @return [String, nil]
#
# @!attribute [rw] recurringSchedules
#   @return [Array, nil]
#
# @!attribute [rw] status
#   @return [String, nil]
#
# @!attribute [rw] updateId
#   @return [String, nil]
#
# @!attribute [rw] updatedAt
#   @return [String, nil]
AccountUpdaterUpdate = Struct.new(
  :accountUpdaterScheduleRecordId,
  :format,
  :id,
  :newExpiry,
  :newToken,
  :oldExpiry,
  :oldToken,
  :recurringSchedules,
  :status,
  :updateId,
  :updatedAt,
  keyword_init: true
)

# Request payload for AccountUpdaterUpdate#load.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
AccountUpdaterUpdateLoadMatch = Struct.new(
  :account_id,
  :id,
  keyword_init: true
)

# ApiKey entity data model.
#
# @!attribute [rw] accounts
#   @return [Array, nil]
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] expiresAt
#   @return [String, nil]
#
# @!attribute [rw] expiresIn
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] label
#   @return [String, nil]
#
# @!attribute [rw] methods
#   @return [Array, nil]
#
# @!attribute [rw] scopes
#   @return [Array, nil]
#
# @!attribute [rw] secret
#   @return [String, nil]
ApiKey = Struct.new(
  :accounts,
  :enabled,
  :expiresAt,
  :expiresIn,
  :id,
  :label,
  :methods,
  :scopes,
  :secret,
  keyword_init: true
)

# Request payload for ApiKey#load.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
ApiKeyLoadMatch = Struct.new(
  :account_id,
  :id,
  keyword_init: true
)

# Request payload for ApiKey#list.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] limit
#   @return [Integer, nil]
#
# @!attribute [rw] page
#   @return [Integer, nil]
#
# @!attribute [rw] query
#   @return [String, nil]
ApiKeyListMatch = Struct.new(
  :account_id,
  :limit,
  :page,
  :query,
  keyword_init: true
)

# Request payload for ApiKey#create.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] accounts
#   @return [Array, nil]
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] expiresAt
#   @return [String, nil]
#
# @!attribute [rw] expiresIn
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] label
#   @return [String, nil]
#
# @!attribute [rw] methods
#   @return [Array, nil]
#
# @!attribute [rw] scopes
#   @return [Array, nil]
#
# @!attribute [rw] secret
#   @return [String, nil]
ApiKeyCreateData = Struct.new(
  :account_id,
  :accounts,
  :enabled,
  :expiresAt,
  :expiresIn,
  :id,
  :label,
  :methods,
  :scopes,
  :secret,
  keyword_init: true
)

# Request payload for ApiKey#update.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
#
# @!attribute [rw] accounts
#   @return [Array, nil]
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] expiresAt
#   @return [String, nil]
#
# @!attribute [rw] expiresIn
#   @return [String, nil]
#
# @!attribute [rw] label
#   @return [String, nil]
#
# @!attribute [rw] methods
#   @return [Array, nil]
#
# @!attribute [rw] scopes
#   @return [Array, nil]
#
# @!attribute [rw] secret
#   @return [String, nil]
ApiKeyUpdateData = Struct.new(
  :account_id,
  :id,
  :accounts,
  :enabled,
  :expiresAt,
  :expiresIn,
  :label,
  :methods,
  :scopes,
  :secret,
  keyword_init: true
)

# Request payload for ApiKey#remove.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
ApiKeyRemoveMatch = Struct.new(
  :account_id,
  :id,
  keyword_init: true
)

# ApplePayMerchantDetail entity data model.
#
# @!attribute [rw] domains
#   @return [Array]
#
# @!attribute [rw] merchantUrl
#   @return [String]
#
# @!attribute [rw] partnerMerchantName
#   @return [String, nil]
#
# @!attribute [rw] payconexAccountId
#   @return [String]
ApplePayMerchantDetail = Struct.new(
  :domains,
  :merchantUrl,
  :partnerMerchantName,
  :payconexAccountId,
  keyword_init: true
)

# Request payload for ApplePayMerchantDetail#list.
#
# @!attribute [rw] account_id
#   @return [Integer]
ApplePayMerchantDetailListMatch = Struct.new(
  :account_id,
  keyword_init: true
)

# Request payload for ApplePayMerchantDetail#create.
#
# @!attribute [rw] account_id
#   @return [Integer]
#
# @!attribute [rw] domains
#   @return [Array]
#
# @!attribute [rw] merchantUrl
#   @return [String]
#
# @!attribute [rw] partnerMerchantName
#   @return [String, nil]
#
# @!attribute [rw] payconexAccountId
#   @return [String]
ApplePayMerchantDetailCreateData = Struct.new(
  :account_id,
  :domains,
  :merchantUrl,
  :partnerMerchantName,
  :payconexAccountId,
  keyword_init: true
)

# ApplePaySession entity data model.
#
# @!attribute [rw] displayName
#   @return [String, nil]
#
# @!attribute [rw] display_name
#   @return [String, nil]
#
# @!attribute [rw] domainName
#   @return [String, nil]
#
# @!attribute [rw] epochTimestamp
#   @return [Integer, nil]
#
# @!attribute [rw] expiresAt
#   @return [Integer, nil]
#
# @!attribute [rw] merchantIdentifier
#   @return [String, nil]
#
# @!attribute [rw] merchantSessionIdentifier
#   @return [String, nil]
#
# @!attribute [rw] nonce
#   @return [Integer, nil]
#
# @!attribute [rw] operationalAnalyticsIdentifier
#   @return [String, nil]
#
# @!attribute [rw] referrer
#   @return [String]
#
# @!attribute [rw] retries
#   @return [Integer, nil]
#
# @!attribute [rw] signature
#   @return [String, nil]
ApplePaySession = Struct.new(
  :displayName,
  :display_name,
  :domainName,
  :epochTimestamp,
  :expiresAt,
  :merchantIdentifier,
  :merchantSessionIdentifier,
  :nonce,
  :operationalAnalyticsIdentifier,
  :referrer,
  :retries,
  :signature,
  keyword_init: true
)

# Request payload for ApplePaySession#create.
#
# @!attribute [rw] account_id
#   @return [Integer]
#
# @!attribute [rw] displayName
#   @return [String, nil]
#
# @!attribute [rw] display_name
#   @return [String, nil]
#
# @!attribute [rw] domainName
#   @return [String, nil]
#
# @!attribute [rw] epochTimestamp
#   @return [Integer, nil]
#
# @!attribute [rw] expiresAt
#   @return [Integer, nil]
#
# @!attribute [rw] merchantIdentifier
#   @return [String, nil]
#
# @!attribute [rw] merchantSessionIdentifier
#   @return [String, nil]
#
# @!attribute [rw] nonce
#   @return [Integer, nil]
#
# @!attribute [rw] operationalAnalyticsIdentifier
#   @return [String, nil]
#
# @!attribute [rw] referrer
#   @return [String]
#
# @!attribute [rw] retries
#   @return [Integer, nil]
#
# @!attribute [rw] signature
#   @return [String, nil]
ApplePaySessionCreateData = Struct.new(
  :account_id,
  :displayName,
  :display_name,
  :domainName,
  :epochTimestamp,
  :expiresAt,
  :merchantIdentifier,
  :merchantSessionIdentifier,
  :nonce,
  :operationalAnalyticsIdentifier,
  :referrer,
  :retries,
  :signature,
  keyword_init: true
)

# DynamicDescriptor entity data model.
#
# @!attribute [rw] city
#   @return [String, nil]
#
# @!attribute [rw] descriptor
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] name
#   @return [String, nil]
#
# @!attribute [rw] state
#   @return [String, nil]
DynamicDescriptor = Struct.new(
  :city,
  :descriptor,
  :id,
  :name,
  :state,
  keyword_init: true
)

# Request payload for DynamicDescriptor#load.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
DynamicDescriptorLoadMatch = Struct.new(
  :account_id,
  :id,
  keyword_init: true
)

# Request payload for DynamicDescriptor#list.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] limit
#   @return [Integer, nil]
#
# @!attribute [rw] page
#   @return [Integer, nil]
#
# @!attribute [rw] query
#   @return [String, nil]
DynamicDescriptorListMatch = Struct.new(
  :account_id,
  :limit,
  :page,
  :query,
  keyword_init: true
)

# Request payload for DynamicDescriptor#create.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] city
#   @return [String, nil]
#
# @!attribute [rw] descriptor
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] name
#   @return [String, nil]
#
# @!attribute [rw] state
#   @return [String, nil]
DynamicDescriptorCreateData = Struct.new(
  :account_id,
  :city,
  :descriptor,
  :id,
  :name,
  :state,
  keyword_init: true
)

# Request payload for DynamicDescriptor#update.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
#
# @!attribute [rw] city
#   @return [String, nil]
#
# @!attribute [rw] descriptor
#   @return [String, nil]
#
# @!attribute [rw] name
#   @return [String, nil]
#
# @!attribute [rw] state
#   @return [String, nil]
DynamicDescriptorUpdateData = Struct.new(
  :account_id,
  :id,
  :city,
  :descriptor,
  :name,
  :state,
  keyword_init: true
)

# Request payload for DynamicDescriptor#remove.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
DynamicDescriptorRemoveMatch = Struct.new(
  :account_id,
  :id,
  keyword_init: true
)

# IFrameCreateInstance entity data model.
#
# @!attribute [rw] amount
#   @return [String, nil]
#
# @!attribute [rw] currency
#   @return [String, nil]
#
# @!attribute [rw] customer
#   @return [Hash, nil]
#
# @!attribute [rw] initializeTransaction
#   @return [Boolean, nil]
#
# @!attribute [rw] label
#   @return [String]
#
# @!attribute [rw] language
#   @return [String, nil]
#
# @!attribute [rw] reference
#   @return [String, nil]
#
# @!attribute [rw] timeout
#   @return [Float, nil]
#
# @!attribute [rw] tokens
#   @return [Array, nil]
IFrameCreateInstance = Struct.new(
  :amount,
  :currency,
  :customer,
  :initializeTransaction,
  :label,
  :language,
  :reference,
  :timeout,
  :tokens,
  keyword_init: true
)

# Request payload for IFrameCreateInstance#create.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] payment_iframe_id
#   @return [String]
#
# @!attribute [rw] amount
#   @return [String, nil]
#
# @!attribute [rw] currency
#   @return [String, nil]
#
# @!attribute [rw] customer
#   @return [Hash, nil]
#
# @!attribute [rw] initializeTransaction
#   @return [Boolean, nil]
#
# @!attribute [rw] label
#   @return [String]
#
# @!attribute [rw] language
#   @return [String, nil]
#
# @!attribute [rw] reference
#   @return [String, nil]
#
# @!attribute [rw] timeout
#   @return [Float, nil]
#
# @!attribute [rw] tokens
#   @return [Array, nil]
IFrameCreateInstanceCreateData = Struct.new(
  :account_id,
  :payment_iframe_id,
  :amount,
  :currency,
  :customer,
  :initializeTransaction,
  :label,
  :language,
  :reference,
  :timeout,
  :tokens,
  keyword_init: true
)

# IFrameInstance entity data model.
#
# @!attribute [rw] id
#   @return [String, nil]
IFrameInstance = Struct.new(
  :id,
  keyword_init: true
)

# Request payload for IFrameInstance#load.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
#
# @!attribute [rw] payment_iframe_id
#   @return [String]
IFrameInstanceLoadMatch = Struct.new(
  :account_id,
  :id,
  :payment_iframe_id,
  keyword_init: true
)

# Iframe entity data model.
#
# @!attribute [rw] achSettings
#   @return [Hash, nil]
#
# @!attribute [rw] allowedParentDomains
#   @return [Array]
#
# @!attribute [rw] allowedPaymentMethods
#   @return [Array]
#
# @!attribute [rw] cardSettings
#   @return [Hash, nil]
#
# @!attribute [rw] clickToPaySettings
#   @return [Hash, nil]
#
# @!attribute [rw] currency
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] label
#   @return [String]
#
# @!attribute [rw] language
#   @return [String, nil]
#
# @!attribute [rw] timeout
#   @return [Float, nil]
Iframe = Struct.new(
  :achSettings,
  :allowedParentDomains,
  :allowedPaymentMethods,
  :cardSettings,
  :clickToPaySettings,
  :currency,
  :id,
  :label,
  :language,
  :timeout,
  keyword_init: true
)

# Request payload for Iframe#load.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] iframe_id
#   @return [String]
IframeLoadMatch = Struct.new(
  :account_id,
  :iframe_id,
  keyword_init: true
)

# Request payload for Iframe#list.
#
# @!attribute [rw] account_id
#   @return [String]
IframeListMatch = Struct.new(
  :account_id,
  keyword_init: true
)

# Request payload for Iframe#create.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] achSettings
#   @return [Hash, nil]
#
# @!attribute [rw] allowedParentDomains
#   @return [Array]
#
# @!attribute [rw] allowedPaymentMethods
#   @return [Array]
#
# @!attribute [rw] cardSettings
#   @return [Hash, nil]
#
# @!attribute [rw] clickToPaySettings
#   @return [Hash, nil]
#
# @!attribute [rw] currency
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] label
#   @return [String]
#
# @!attribute [rw] language
#   @return [String, nil]
#
# @!attribute [rw] timeout
#   @return [Float, nil]
IframeCreateData = Struct.new(
  :account_id,
  :achSettings,
  :allowedParentDomains,
  :allowedPaymentMethods,
  :cardSettings,
  :clickToPaySettings,
  :currency,
  :id,
  :label,
  :language,
  :timeout,
  keyword_init: true
)

# Request payload for Iframe#update.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] iframe_id
#   @return [String]
#
# @!attribute [rw] achSettings
#   @return [Hash, nil]
#
# @!attribute [rw] allowedParentDomains
#   @return [Array, nil]
#
# @!attribute [rw] allowedPaymentMethods
#   @return [Array, nil]
#
# @!attribute [rw] cardSettings
#   @return [Hash, nil]
#
# @!attribute [rw] clickToPaySettings
#   @return [Hash, nil]
#
# @!attribute [rw] currency
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] label
#   @return [String, nil]
#
# @!attribute [rw] language
#   @return [String, nil]
#
# @!attribute [rw] timeout
#   @return [Float, nil]
IframeUpdateData = Struct.new(
  :account_id,
  :iframe_id,
  :achSettings,
  :allowedParentDomains,
  :allowedPaymentMethods,
  :cardSettings,
  :clickToPaySettings,
  :currency,
  :id,
  :label,
  :language,
  :timeout,
  keyword_init: true
)

# Init entity data model.
#
# @!attribute [rw] customer
#   @return [Hash, nil]
#
# @!attribute [rw] description
#   @return [String, nil]
#
# @!attribute [rw] items
#   @return [Array, nil]
#
# @!attribute [rw] level2
#   @return [Hash, nil]
#
# @!attribute [rw] level3
#   @return [Hash, nil]
#
# @!attribute [rw] shippingAddress
#   @return [Hash]
#
# @!attribute [rw] trace
#   @return [Hash, nil]
Init = Struct.new(
  :customer,
  :description,
  :items,
  :level2,
  :level3,
  :shippingAddress,
  :trace,
  keyword_init: true
)

# Request payload for Init#create.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] customer
#   @return [Hash, nil]
#
# @!attribute [rw] description
#   @return [String, nil]
#
# @!attribute [rw] items
#   @return [Array, nil]
#
# @!attribute [rw] level2
#   @return [Hash, nil]
#
# @!attribute [rw] level3
#   @return [Hash, nil]
#
# @!attribute [rw] shippingAddress
#   @return [Hash]
#
# @!attribute [rw] trace
#   @return [Hash, nil]
InitCreateData = Struct.new(
  :account_id,
  :customer,
  :description,
  :items,
  :level2,
  :level3,
  :shippingAddress,
  :trace,
  keyword_init: true
)

# ListApiKeyScopesEntry entity data model.
#
# @!attribute [rw] category
#   @return [String, nil]
#
# @!attribute [rw] description
#   @return [String, nil]
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] level
#   @return [Integer, nil]
#
# @!attribute [rw] scope
#   @return [String, nil]
ListApiKeyScopesEntry = Struct.new(
  :category,
  :description,
  :enabled,
  :level,
  :scope,
  keyword_init: true
)

# Request payload for ListApiKeyScopesEntry#list.
#
# @!attribute [rw] category
#   @return [String, nil]
#
# @!attribute [rw] description
#   @return [String, nil]
#
# @!attribute [rw] enabled
#   @return [Boolean, nil]
#
# @!attribute [rw] level
#   @return [Integer, nil]
#
# @!attribute [rw] scope
#   @return [String, nil]
ListApiKeyScopesEntryListMatch = Struct.new(
  :category,
  :description,
  :enabled,
  :level,
  :scope,
  keyword_init: true
)

# PaymentIframe entity data model.
#
# @!attribute [rw] id
#   @return [String, nil]
PaymentIframe = Struct.new(
  :id,
  keyword_init: true
)

# Request payload for PaymentIframe#remove.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
PaymentIframeRemoveMatch = Struct.new(
  :account_id,
  :id,
  keyword_init: true
)

# ThreeDSecureAuth entity data model.
#
# @!attribute [rw] browser
#   @return [Hash]
#
# @!attribute [rw] card
#   @return [Hash]
#
# @!attribute [rw] challenge
#   @return [Hash, nil]
#
# @!attribute [rw] customer
#   @return [Hash, nil]
#
# @!attribute [rw] purchase
#   @return [Hash]
#
# @!attribute [rw] serverTransactionID
#   @return [String, nil]
#
# @!attribute [rw] shipping
#   @return [Hash]
#
# @!attribute [rw] status
#   @return [String, nil]
#
# @!attribute [rw] threeDSecureChallengeIndicator
#   @return [String, nil]
#
# @!attribute [rw] threeDSecureId
#   @return [String, nil]
#
# @!attribute [rw] trace
#   @return [Hash, nil]
ThreeDSecureAuth = Struct.new(
  :browser,
  :card,
  :challenge,
  :customer,
  :purchase,
  :serverTransactionID,
  :shipping,
  :status,
  :threeDSecureChallengeIndicator,
  :threeDSecureId,
  :trace,
  keyword_init: true
)

# Request payload for ThreeDSecureAuth#create.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] resource_id
#   @return [String]
#
# @!attribute [rw] browser
#   @return [Hash]
#
# @!attribute [rw] card
#   @return [Hash]
#
# @!attribute [rw] challenge
#   @return [Hash, nil]
#
# @!attribute [rw] customer
#   @return [Hash, nil]
#
# @!attribute [rw] purchase
#   @return [Hash]
#
# @!attribute [rw] serverTransactionID
#   @return [String, nil]
#
# @!attribute [rw] shipping
#   @return [Hash]
#
# @!attribute [rw] status
#   @return [String, nil]
#
# @!attribute [rw] threeDSecureChallengeIndicator
#   @return [String, nil]
#
# @!attribute [rw] threeDSecureId
#   @return [String, nil]
#
# @!attribute [rw] trace
#   @return [Hash, nil]
ThreeDSecureAuthCreateData = Struct.new(
  :account_id,
  :resource_id,
  :browser,
  :card,
  :challenge,
  :customer,
  :purchase,
  :serverTransactionID,
  :shipping,
  :status,
  :threeDSecureChallengeIndicator,
  :threeDSecureId,
  :trace,
  keyword_init: true
)

# ThreeDSecureBrowserInit entity data model.
#
# @!attribute [rw] acsResultUrl
#   @return [String, nil]
#
# @!attribute [rw] acsUrl
#   @return [String, nil]
#
# @!attribute [rw] cvv
#   @return [String, nil]
#
# @!attribute [rw] expiry
#   @return [String]
#
# @!attribute [rw] pan
#   @return [String]
#
# @!attribute [rw] paymentDetailsReference
#   @return [String, nil]
#
# @!attribute [rw] serverTransactionID
#   @return [String, nil]
#
# @!attribute [rw] status
#   @return [String, nil]
#
# @!attribute [rw] threeDSecureData
#   @return [String, nil]
#
# @!attribute [rw] threeDSecureId
#   @return [String, nil]
ThreeDSecureBrowserInit = Struct.new(
  :acsResultUrl,
  :acsUrl,
  :cvv,
  :expiry,
  :pan,
  :paymentDetailsReference,
  :serverTransactionID,
  :status,
  :threeDSecureData,
  :threeDSecureId,
  keyword_init: true
)

# Request payload for ThreeDSecureBrowserInit#create.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] acsResultUrl
#   @return [String, nil]
#
# @!attribute [rw] acsUrl
#   @return [String, nil]
#
# @!attribute [rw] cvv
#   @return [String, nil]
#
# @!attribute [rw] expiry
#   @return [String]
#
# @!attribute [rw] pan
#   @return [String]
#
# @!attribute [rw] paymentDetailsReference
#   @return [String, nil]
#
# @!attribute [rw] serverTransactionID
#   @return [String, nil]
#
# @!attribute [rw] status
#   @return [String, nil]
#
# @!attribute [rw] threeDSecureData
#   @return [String, nil]
#
# @!attribute [rw] threeDSecureId
#   @return [String, nil]
ThreeDSecureBrowserInitCreateData = Struct.new(
  :account_id,
  :acsResultUrl,
  :acsUrl,
  :cvv,
  :expiry,
  :pan,
  :paymentDetailsReference,
  :serverTransactionID,
  :status,
  :threeDSecureData,
  :threeDSecureId,
  keyword_init: true
)

# ThreeDSecureStatus entity data model.
#
# @!attribute [rw] error
#   @return [Hash, nil]
#
# @!attribute [rw] info
#   @return [Hash, nil]
#
# @!attribute [rw] serverTransactionID
#   @return [String, nil]
#
# @!attribute [rw] status
#   @return [String, nil]
#
# @!attribute [rw] threeDSecure
#   @return [Hash, nil]
#
# @!attribute [rw] threeDSecureId
#   @return [String, nil]
ThreeDSecureStatus = Struct.new(
  :error,
  :info,
  :serverTransactionID,
  :status,
  :threeDSecure,
  :threeDSecureId,
  keyword_init: true
)

# Request payload for ThreeDSecureStatus#load.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] resource_id
#   @return [String]
ThreeDSecureStatusLoadMatch = Struct.new(
  :account_id,
  :resource_id,
  keyword_init: true
)

# TransactionDetail entity data model.
#
# @!attribute [rw] amounts
#   @return [Hash]
#
# @!attribute [rw] auth
#   @return [Hash]
#
# @!attribute [rw] card
#   @return [Hash, nil]
#
# @!attribute [rw] customer
#   @return [Hash, nil]
#
# @!attribute [rw] description
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] items
#   @return [Array, nil]
#
# @!attribute [rw] level2
#   @return [Hash, nil]
#
# @!attribute [rw] level3
#   @return [Hash, nil]
#
# @!attribute [rw] overrides
#   @return [Hash, nil]
#
# @!attribute [rw] shippingAddress
#   @return [Hash]
#
# @!attribute [rw] status
#   @return [String]
#
# @!attribute [rw] timestamp
#   @return [String, nil]
#
# @!attribute [rw] trace
#   @return [Hash, nil]
TransactionDetail = Struct.new(
  :amounts,
  :auth,
  :card,
  :customer,
  :description,
  :id,
  :items,
  :level2,
  :level3,
  :overrides,
  :shippingAddress,
  :status,
  :timestamp,
  :trace,
  keyword_init: true
)

# Request payload for TransactionDetail#load.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] transaction_id
#   @return [String]
TransactionDetailLoadMatch = Struct.new(
  :account_id,
  :transaction_id,
  keyword_init: true
)

# Request payload for TransactionDetail#update.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] transaction_id
#   @return [String]
#
# @!attribute [rw] amounts
#   @return [Hash, nil]
#
# @!attribute [rw] auth
#   @return [Hash, nil]
#
# @!attribute [rw] card
#   @return [Hash, nil]
#
# @!attribute [rw] customer
#   @return [Hash, nil]
#
# @!attribute [rw] description
#   @return [String, nil]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] items
#   @return [Array, nil]
#
# @!attribute [rw] level2
#   @return [Hash, nil]
#
# @!attribute [rw] level3
#   @return [Hash, nil]
#
# @!attribute [rw] overrides
#   @return [Hash, nil]
#
# @!attribute [rw] shippingAddress
#   @return [Hash, nil]
#
# @!attribute [rw] status
#   @return [String, nil]
#
# @!attribute [rw] timestamp
#   @return [String, nil]
#
# @!attribute [rw] trace
#   @return [Hash, nil]
TransactionDetailUpdateData = Struct.new(
  :account_id,
  :transaction_id,
  :amounts,
  :auth,
  :card,
  :customer,
  :description,
  :id,
  :items,
  :level2,
  :level3,
  :overrides,
  :shippingAddress,
  :status,
  :timestamp,
  :trace,
  keyword_init: true
)

# Webhook entity data model.
#
# @!attribute [rw] event
#   @return [String]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] url
#   @return [String]
Webhook = Struct.new(
  :event,
  :id,
  :url,
  keyword_init: true
)

# Request payload for Webhook#load.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
WebhookLoadMatch = Struct.new(
  :account_id,
  :id,
  keyword_init: true
)

# Request payload for Webhook#list.
#
# @!attribute [rw] account_id
#   @return [String]
WebhookListMatch = Struct.new(
  :account_id,
  keyword_init: true
)

# Request payload for Webhook#create.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] event
#   @return [String]
#
# @!attribute [rw] id
#   @return [String, nil]
#
# @!attribute [rw] url
#   @return [String]
WebhookCreateData = Struct.new(
  :account_id,
  :event,
  :id,
  :url,
  keyword_init: true
)

# Request payload for Webhook#update.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
#
# @!attribute [rw] event
#   @return [String, nil]
#
# @!attribute [rw] url
#   @return [String, nil]
WebhookUpdateData = Struct.new(
  :account_id,
  :id,
  :event,
  :url,
  keyword_init: true
)

# Request payload for Webhook#remove.
#
# @!attribute [rw] account_id
#   @return [String]
#
# @!attribute [rw] id
#   @return [String]
WebhookRemoveMatch = Struct.new(
  :account_id,
  :id,
  keyword_init: true
)

