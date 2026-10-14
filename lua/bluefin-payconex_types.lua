-- Typed models for the BluefinPayconex SDK (LuaLS annotations).
--
-- GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
-- params (op.<name>.points[].g.params[]). Field/param types come from the
-- canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
-- @voxgig/apidef VALID_CANON). Annotations only — no runtime effect. Do not
-- edit by hand.

---@class AccountUpdater

---@class AccountUpdaterRemoveMatch
---@field account_id string
---@field record_id? string
---@field subscription_id string

---@class AccountUpdaterSchedule
---@field enabled? boolean
---@field periodDate? string
---@field periodId string
---@field responseFormat? string
---@field tokens table

---@class AccountUpdaterScheduleCreateData
---@field account_id string
---@field enabled? boolean
---@field periodDate? string
---@field periodId string
---@field responseFormat? string
---@field tokens table

---@class AccountUpdaterScheduleWithResult
---@field cards table
---@field createdAt string
---@field enabled? boolean
---@field expiry? string
---@field id string
---@field mostRecentUpdate? table
---@field periodDate? string
---@field periodId string
---@field responseFormat? string
---@field token string
---@field tokens table
---@field type string
---@field updatedAt string

---@class AccountUpdaterScheduleWithResultListMatch
---@field account_id string
---@field schedule_id string

---@class AccountUpdaterScheduleWithResultCreateData
---@field account_id string
---@field cards table
---@field createdAt string
---@field enabled? boolean
---@field expiry? string
---@field id string
---@field mostRecentUpdate? table
---@field periodDate? string
---@field periodId string
---@field responseFormat? string
---@field token string
---@field tokens table
---@field type string
---@field updatedAt string

---@class AccountUpdaterSubscriptionWithResult
---@field account_updater_pan_updates? table
---@field account_updater_shieldconex_updates? table
---@field account_updater_token_updates? table
---@field createdAt? string
---@field enabled? boolean
---@field id? string
---@field periodDate? string
---@field periodId? string
---@field records? table
---@field responseFormat? string
---@field templateRef? string
---@field updatedAt? string

---@class AccountUpdaterSubscriptionWithResultLoadMatch
---@field account_id string
---@field subscription_id string

---@class AccountUpdaterSubscriptionWithResultCreateData
---@field account_id string
---@field subscription_id string
---@field account_updater_pan_updates? table
---@field account_updater_shieldconex_updates? table
---@field account_updater_token_updates? table
---@field createdAt? string
---@field enabled? boolean
---@field id? string
---@field periodDate? string
---@field periodId? string
---@field records? table
---@field responseFormat? string
---@field templateRef? string
---@field updatedAt? string

---@class AccountUpdaterSubscriptionWithResultUpdateData
---@field account_id string
---@field subscription_id string
---@field account_updater_pan_updates? table
---@field account_updater_shieldconex_updates? table
---@field account_updater_token_updates? table
---@field createdAt? string
---@field enabled? boolean
---@field id? string
---@field periodDate? string
---@field periodId? string
---@field records? table
---@field responseFormat? string
---@field templateRef? string
---@field updatedAt? string

---@class AccountUpdaterUpdate
---@field accountUpdaterScheduleRecordId? string
---@field format? string
---@field id? string
---@field newExpiry? string
---@field newToken? string
---@field oldExpiry? string
---@field oldToken? string
---@field recurringSchedules? table
---@field status? string
---@field updateId? string
---@field updatedAt? string

---@class AccountUpdaterUpdateLoadMatch
---@field account_id string
---@field id string

---@class ApiKey
---@field accounts? table
---@field enabled? boolean
---@field expiresAt? string
---@field expiresIn? string
---@field id? string
---@field label? string
---@field methods? table
---@field scopes? table
---@field secret? string

---@class ApiKeyLoadMatch
---@field account_id string
---@field id string

---@class ApiKeyListMatch
---@field account_id string
---@field limit? number
---@field page? number
---@field query? string

---@class ApiKeyCreateData
---@field account_id string
---@field accounts? table
---@field enabled? boolean
---@field expiresAt? string
---@field expiresIn? string
---@field id? string
---@field label? string
---@field methods? table
---@field scopes? table
---@field secret? string

---@class ApiKeyUpdateData
---@field account_id string
---@field id string
---@field accounts? table
---@field enabled? boolean
---@field expiresAt? string
---@field expiresIn? string
---@field label? string
---@field methods? table
---@field scopes? table
---@field secret? string

---@class ApiKeyRemoveMatch
---@field account_id string
---@field id string

---@class ApplePayMerchantDetail
---@field domains table
---@field merchantUrl string
---@field partnerMerchantName? string
---@field payconexAccountId string

---@class ApplePayMerchantDetailListMatch
---@field account_id number

---@class ApplePayMerchantDetailCreateData
---@field account_id number
---@field domains table
---@field merchantUrl string
---@field partnerMerchantName? string
---@field payconexAccountId string

---@class ApplePaySession
---@field displayName? string
---@field display_name? string
---@field domainName? string
---@field epochTimestamp? number
---@field expiresAt? number
---@field merchantIdentifier? string
---@field merchantSessionIdentifier? string
---@field nonce? number
---@field operationalAnalyticsIdentifier? string
---@field referrer string
---@field retries? number
---@field signature? string

---@class ApplePaySessionCreateData
---@field account_id number
---@field displayName? string
---@field display_name? string
---@field domainName? string
---@field epochTimestamp? number
---@field expiresAt? number
---@field merchantIdentifier? string
---@field merchantSessionIdentifier? string
---@field nonce? number
---@field operationalAnalyticsIdentifier? string
---@field referrer string
---@field retries? number
---@field signature? string

---@class DynamicDescriptor
---@field city? string
---@field descriptor? string
---@field id? string
---@field name? string
---@field state? string

---@class DynamicDescriptorLoadMatch
---@field account_id string
---@field id string

---@class DynamicDescriptorListMatch
---@field account_id string
---@field limit? number
---@field page? number
---@field query? string

---@class DynamicDescriptorCreateData
---@field account_id string
---@field city? string
---@field descriptor? string
---@field id? string
---@field name? string
---@field state? string

---@class DynamicDescriptorUpdateData
---@field account_id string
---@field id string
---@field city? string
---@field descriptor? string
---@field name? string
---@field state? string

---@class DynamicDescriptorRemoveMatch
---@field account_id string
---@field id string

---@class IFrameCreateInstance
---@field amount? string
---@field currency? string
---@field customer? table
---@field initializeTransaction? boolean
---@field label string
---@field language? string
---@field reference? string
---@field timeout? number
---@field tokens? table

---@class IFrameCreateInstanceCreateData
---@field account_id string
---@field payment_iframe_id string
---@field amount? string
---@field currency? string
---@field customer? table
---@field initializeTransaction? boolean
---@field label string
---@field language? string
---@field reference? string
---@field timeout? number
---@field tokens? table

---@class IFrameInstance
---@field id? string

---@class IFrameInstanceLoadMatch
---@field account_id string
---@field id string
---@field payment_iframe_id string

---@class Iframe
---@field achSettings? table
---@field allowedParentDomains table
---@field allowedPaymentMethods table
---@field cardSettings? table
---@field clickToPaySettings? table
---@field currency? string
---@field id? string
---@field label string
---@field language? string
---@field timeout? number

---@class IframeLoadMatch
---@field account_id string
---@field iframe_id string

---@class IframeListMatch
---@field account_id string

---@class IframeCreateData
---@field account_id string
---@field achSettings? table
---@field allowedParentDomains table
---@field allowedPaymentMethods table
---@field cardSettings? table
---@field clickToPaySettings? table
---@field currency? string
---@field id? string
---@field label string
---@field language? string
---@field timeout? number

---@class IframeUpdateData
---@field account_id string
---@field iframe_id string
---@field achSettings? table
---@field allowedParentDomains? table
---@field allowedPaymentMethods? table
---@field cardSettings? table
---@field clickToPaySettings? table
---@field currency? string
---@field id? string
---@field label? string
---@field language? string
---@field timeout? number

---@class Init
---@field customer? table
---@field description? string
---@field items? table
---@field level2? table
---@field level3? table
---@field shippingAddress table
---@field trace? table

---@class InitCreateData
---@field account_id string
---@field customer? table
---@field description? string
---@field items? table
---@field level2? table
---@field level3? table
---@field shippingAddress table
---@field trace? table

---@class ListApiKeyScopesEntry
---@field category? string
---@field description? string
---@field enabled? boolean
---@field level? number
---@field scope? string

---@class ListApiKeyScopesEntryListMatch
---@field category? string
---@field description? string
---@field enabled? boolean
---@field level? number
---@field scope? string

---@class PaymentIframe
---@field id? string

---@class PaymentIframeRemoveMatch
---@field account_id string
---@field id string

---@class ThreeDSecureAuth
---@field browser table
---@field card table
---@field challenge? table
---@field customer? table
---@field purchase table
---@field serverTransactionID? string
---@field shipping table
---@field status? string
---@field threeDSecureChallengeIndicator? string
---@field threeDSecureId? string
---@field trace? table

---@class ThreeDSecureAuthCreateData
---@field account_id string
---@field resource_id string
---@field browser table
---@field card table
---@field challenge? table
---@field customer? table
---@field purchase table
---@field serverTransactionID? string
---@field shipping table
---@field status? string
---@field threeDSecureChallengeIndicator? string
---@field threeDSecureId? string
---@field trace? table

---@class ThreeDSecureBrowserInit
---@field acsResultUrl? string
---@field acsUrl? string
---@field cvv? string
---@field expiry string
---@field pan string
---@field paymentDetailsReference? string
---@field serverTransactionID? string
---@field status? string
---@field threeDSecureData? string
---@field threeDSecureId? string

---@class ThreeDSecureBrowserInitCreateData
---@field account_id string
---@field acsResultUrl? string
---@field acsUrl? string
---@field cvv? string
---@field expiry string
---@field pan string
---@field paymentDetailsReference? string
---@field serverTransactionID? string
---@field status? string
---@field threeDSecureData? string
---@field threeDSecureId? string

---@class ThreeDSecureStatus
---@field error? table
---@field info? table
---@field serverTransactionID? string
---@field status? string
---@field threeDSecure? table
---@field threeDSecureId? string

---@class ThreeDSecureStatusLoadMatch
---@field account_id string
---@field resource_id string

---@class TransactionDetail
---@field amounts table
---@field auth table
---@field card? table
---@field customer? table
---@field description? string
---@field id? string
---@field items? table
---@field level2? table
---@field level3? table
---@field overrides? table
---@field shippingAddress table
---@field status string
---@field timestamp? string
---@field trace? table

---@class TransactionDetailLoadMatch
---@field account_id string
---@field transaction_id string

---@class TransactionDetailUpdateData
---@field account_id string
---@field transaction_id string
---@field amounts? table
---@field auth? table
---@field card? table
---@field customer? table
---@field description? string
---@field id? string
---@field items? table
---@field level2? table
---@field level3? table
---@field overrides? table
---@field shippingAddress? table
---@field status? string
---@field timestamp? string
---@field trace? table

---@class Webhook
---@field event string
---@field id? string
---@field url string

---@class WebhookLoadMatch
---@field account_id string
---@field id string

---@class WebhookListMatch
---@field account_id string

---@class WebhookCreateData
---@field account_id string
---@field event string
---@field id? string
---@field url string

---@class WebhookUpdateData
---@field account_id string
---@field id string
---@field event? string
---@field url? string

---@class WebhookRemoveMatch
---@field account_id string
---@field id string

local M = {}

return M
