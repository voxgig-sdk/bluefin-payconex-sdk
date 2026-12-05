// Typed models for the BluefinPayconex SDK (JSDoc typedefs).
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
// @voxgig/apidef VALID_CANON). Annotations only — no runtime effect. Do not
// edit by hand.

/**
 * @typedef {Object} Account
 * @property {string} [id]
 */

/**
 * @typedef {Object} AccountCreateData
 * @property {string} id
 * @property {*} [cards]
 * @property {*} [enabled]
 * @property {*} [periodDate]
 * @property {*} [periodId]
 * @property {*} [responseFormat]
 * @property {*} [tokens]
 */

/**
 * @typedef {Object} AccountUpdaterScheduleWithResult
 * @property {string} createdAt
 * @property {boolean} enabled
 * @property {string} [expiry]
 * @property {string} id
 * @property {Object} [mostRecentUpdate]
 * @property {string} token
 * @property {string} type
 * @property {string} updatedAt
 */

/**
 * @typedef {Object} AccountUpdaterScheduleWithResultListMatch
 * @property {string} account_id
 * @property {string} schedule_id
 */

/**
 * @typedef {Object} AccountUpdaterSubscriptionWithResult
 * @property {Array} [account_updater_pan_updates]
 * @property {string} [createdAt]
 * @property {boolean} [enabled]
 * @property {string} [id]
 * @property {string} [periodDate]
 * @property {string} [periodId]
 * @property {Array} [records]
 * @property {string} [responseFormat]
 * @property {string} [templateRef]
 * @property {string} [updatedAt]
 */

/**
 * @typedef {Object} AccountUpdaterSubscriptionWithResultCreateData
 * @property {string} account_id
 * @property {string} subscription_id
 * @property {Array} [account_updater_pan_updates]
 */

/**
 * @typedef {Object} AccountUpdaterUpdate
 * @property {string} [accountUpdaterScheduleRecordId]
 * @property {string} [format]
 * @property {string} [id]
 * @property {string} [newExpiry]
 * @property {string} [newToken]
 * @property {string} [oldExpiry]
 * @property {string} [oldToken]
 * @property {Array} [recurringSchedules]
 * @property {string} [status]
 * @property {string} [updateId]
 * @property {string} [updatedAt]
 */

/**
 * @typedef {Object} AccountUpdaterUpdateListMatch
 * @property {string} account_id
 * @property {string} update_id
 */

/**
 * @typedef {Object} ApiKey
 * @property {Array} [accounts]
 * @property {boolean} [enabled]
 * @property {string} [expiresAt]
 * @property {string} [expiresIn]
 * @property {string} [id]
 * @property {string} [label]
 * @property {Array} [methods]
 * @property {Array} [scopes]
 * @property {string} [secret]
 */

/**
 * @typedef {Object} ApiKeyLoadMatch
 * @property {string} account_id
 * @property {string} id
 */

/**
 * @typedef {Object} ApiKeyListMatch
 * @property {string} account_id
 * @property {number} [limit]
 * @property {number} [page]
 * @property {string} [query]
 */

/**
 * @typedef {Object} ApiKeyCreateData
 * @property {string} account_id
 * @property {Array} [accounts]
 * @property {boolean} [enabled]
 * @property {string} [expiresAt]
 * @property {string} [expiresIn]
 * @property {string} label
 * @property {Array} [methods]
 * @property {Array} scopes
 */

/**
 * @typedef {Object} ApiKeyUpdateData
 * @property {string} account_id
 * @property {string} id
 * @property {Array} [accounts]
 * @property {boolean} [enabled]
 * @property {string} [expiresAt]
 * @property {string} [expiresIn]
 * @property {string} [label]
 * @property {Array} [methods]
 * @property {Array} [scopes]
 */

/**
 * @typedef {Object} ApiKeyRemoveMatch
 * @property {string} account_id
 * @property {string} id
 */

/**
 * @typedef {Object} ApiKeyScope
 * @property {string} [category]
 * @property {string} [description]
 * @property {boolean} [enabled]
 * @property {number} [level]
 * @property {string} [scope]
 */

/**
 * @typedef {Object} ApiKeyScopeListMatch
 * @property {string} [category]
 * @property {string} [description]
 * @property {boolean} [enabled]
 * @property {number} [level]
 * @property {string} [scope]
 */

/**
 * @typedef {Object} ApplePayMerchantDetail
 * @property {Array} domains
 * @property {string} merchantUrl
 * @property {string} [partnerMerchantName]
 * @property {string} payconexAccountId
 */

/**
 * @typedef {Object} ApplePayMerchantDetailLoadMatch
 * @property {number} account_id
 */

/**
 * @typedef {Object} ApplePayMerchantDetailCreateData
 * @property {number} account_id
 * @property {Array} domains
 * @property {string} [merchantUrl]
 */

/**
 * @typedef {Object} ApplePaySession
 * @property {string} [displayName]
 * @property {string} [display_name]
 * @property {string} [domainName]
 * @property {number} [epochTimestamp]
 * @property {number} [expiresAt]
 * @property {string} [merchantIdentifier]
 * @property {string} [merchantSessionIdentifier]
 * @property {number} [nonce]
 * @property {string} [operationalAnalyticsIdentifier]
 * @property {string} referrer
 * @property {number} [retries]
 * @property {string} [signature]
 */

/**
 * @typedef {Object} ApplePaySessionCreateData
 * @property {number} account_id
 * @property {string} [display_name]
 * @property {string} referrer
 */

/**
 * @typedef {Object} DynamicDescriptor
 * @property {string} [city]
 * @property {string} [descriptor]
 * @property {string} [id]
 * @property {string} [name]
 * @property {string} [state]
 */

/**
 * @typedef {Object} DynamicDescriptorLoadMatch
 * @property {string} account_id
 * @property {string} id
 */

/**
 * @typedef {Object} DynamicDescriptorListMatch
 * @property {string} account_id
 * @property {number} [limit]
 * @property {number} [page]
 * @property {string} [query]
 */

/**
 * @typedef {Object} DynamicDescriptorCreateData
 * @property {string} account_id
 * @property {string} city
 * @property {string} descriptor
 * @property {string} name
 * @property {string} state
 */

/**
 * @typedef {Object} DynamicDescriptorUpdateData
 * @property {string} account_id
 * @property {string} id
 * @property {string} [city]
 * @property {string} [descriptor]
 * @property {string} [name]
 * @property {string} [state]
 */

/**
 * @typedef {Object} DynamicDescriptorRemoveMatch
 * @property {string} account_id
 * @property {string} id
 */

/**
 * @typedef {Object} Iframe
 * @property {Object} [achSettings]
 * @property {Array} allowedParentDomains
 * @property {Array} allowedPaymentMethods
 * @property {Object} [cardSettings]
 * @property {Object} [clickToPaySettings]
 * @property {string} [currency]
 * @property {string} [id]
 * @property {string} label
 * @property {string} [language]
 * @property {number} [timeout]
 */

/**
 * @typedef {Object} IframeLoadMatch
 * @property {string} account_id
 * @property {string} iframe_id
 */

/**
 * @typedef {Object} IframeListMatch
 * @property {string} account_id
 */

/**
 * @typedef {Object} IframeCreateData
 * @property {string} account_id
 * @property {Object} [achSettings]
 * @property {Array} allowedParentDomains
 * @property {Array} allowedPaymentMethods
 * @property {Object} [cardSettings]
 * @property {Object} [clickToPaySettings]
 * @property {string} [currency]
 * @property {string} label
 * @property {string} [language]
 * @property {number} [timeout]
 */

/**
 * @typedef {Object} IframeUpdateData
 * @property {string} account_id
 * @property {string} iframe_id
 * @property {Object} [achSettings]
 * @property {Array} [allowedParentDomains]
 * @property {Array} [allowedPaymentMethods]
 * @property {Object} [cardSettings]
 * @property {Object} [clickToPaySettings]
 * @property {string} [currency]
 * @property {string} [label]
 * @property {string} [language]
 * @property {number} [timeout]
 */

/**
 * @typedef {Object} IframeRemoveMatch
 * @property {string} account_id
 * @property {string} iframe_id
 */

/**
 * @typedef {Object} IframeInstance
 * @property {string} [amount]
 * @property {string} [currency]
 * @property {Object} [customer]
 * @property {string} [id]
 * @property {boolean} [initializeTransaction]
 * @property {string} label
 * @property {string} [language]
 * @property {string} [reference]
 * @property {number} [timeout]
 * @property {Array} [tokens]
 */

/**
 * @typedef {Object} IframeInstanceLoadMatch
 * @property {string} account_id
 * @property {string} id
 * @property {string} payment_iframe_id
 */

/**
 * @typedef {Object} IframeInstanceCreateData
 * @property {string} account_id
 * @property {string} payment_iframe_id
 * @property {string} [amount]
 * @property {string} [currency]
 * @property {Object} [customer]
 * @property {boolean} [initializeTransaction]
 * @property {string} label
 * @property {string} [language]
 * @property {string} [reference]
 * @property {number} [timeout]
 * @property {Array} [tokens]
 */

/**
 * @typedef {Object} N3D
 */

/**
 * @typedef {Object} N3DLoadMatch
 * @property {string} account_id
 * @property {string} resource_id
 */

/**
 * @typedef {Object} Record
 * @property {string} [id]
 */

/**
 * @typedef {Object} RecordRemoveMatch
 * @property {string} account_id
 * @property {string} id
 * @property {string} subscription_id
 */

/**
 * @typedef {Object} Subscription
 * @property {string} [createdAt]
 * @property {boolean} [enabled]
 * @property {string} [id]
 * @property {string} [periodDate]
 * @property {string} [periodId]
 * @property {Array} [records]
 * @property {string} [responseFormat]
 * @property {string} [templateRef]
 * @property {string} [updatedAt]
 */

/**
 * @typedef {Object} SubscriptionLoadMatch
 * @property {string} account_id
 * @property {string} id
 */

/**
 * @typedef {Object} SubscriptionUpdateData
 * @property {string} account_id
 * @property {string} id
 * @property {boolean} [enabled]
 * @property {string} [periodDate]
 * @property {string} [periodId]
 * @property {string} [responseFormat]
 */

/**
 * @typedef {Object} SubscriptionRemoveMatch
 * @property {string} account_id
 * @property {string} id
 */

/**
 * @typedef {Object} ThreeDSecureBrowserAuthenticate
 * @property {Object} [browser]
 * @property {Object} [card]
 * @property {Object} [challenge]
 * @property {Object|null} [customer]
 * @property {Object} [purchase]
 * @property {string} [serverTransactionID]
 * @property {Object} [shipping]
 * @property {string} [status]
 * @property {string} [threeDSecureChallengeIndicator]
 * @property {string} [threeDSecureId]
 * @property {Object} [trace]
 */

/**
 * @typedef {Object} ThreeDSecureBrowserAuthenticateCreateData
 * @property {string} account_id
 * @property {string} resource_id
 * @property {Object} [browser]
 * @property {Object} [card]
 * @property {Object|null} [customer]
 * @property {Object} [purchase]
 * @property {Object} [shipping]
 * @property {string} [threeDSecureChallengeIndicator]
 * @property {Object} [trace]
 */

/**
 * @typedef {Object} ThreeDSecureBrowserInit
 * @property {string|null} [acsResultUrl]
 * @property {string|null} [acsUrl]
 * @property {string} [cvv]
 * @property {string} expiry
 * @property {string} pan
 * @property {string} [paymentDetailsReference]
 * @property {string} [serverTransactionID]
 * @property {string} [status]
 * @property {string} [threeDSecureData]
 * @property {string} [threeDSecureId]
 */

/**
 * @typedef {Object} ThreeDSecureBrowserInitCreateData
 * @property {string} account_id
 * @property {string} [cvv]
 * @property {string} expiry
 * @property {string} pan
 */

/**
 * @typedef {Object} TransactionDetail
 * @property {Object} [amounts]
 * @property {Object} [auth]
 * @property {Object} [card]
 * @property {Object} [customer]
 * @property {string} [description]
 * @property {string} [id]
 * @property {Array} [items]
 * @property {Object} [level2]
 * @property {Object} [level3]
 * @property {Object} [overrides]
 * @property {Object} [shippingAddress]
 * @property {string} status
 * @property {string} [timestamp]
 * @property {Object} [trace]
 */

/**
 * @typedef {Object} TransactionDetailLoadMatch
 * @property {string} account_id
 * @property {string} transaction_id
 */

/**
 * @typedef {Object} TransactionDetailUpdateData
 * @property {string} account_id
 * @property {string} transaction_id
 * @property {Object} [customer]
 * @property {string} [description]
 * @property {Array} [items]
 * @property {Object} [level3]
 * @property {Object} [overrides]
 * @property {Object} [shippingAddress]
 */

/**
 * @typedef {Object} TransactionMeta
 * @property {Object} [customer]
 * @property {string} [description]
 * @property {Array} [items]
 * @property {Object} [level2]
 * @property {Object} [level3]
 * @property {Object} [shippingAddress]
 * @property {Object} [trace]
 */

/**
 * @typedef {Object} TransactionMetaCreateData
 * @property {string} account_id
 * @property {Object} [customer]
 * @property {string} [description]
 * @property {Array} [items]
 * @property {Object} [level2]
 * @property {Object} [level3]
 * @property {Object} [shippingAddress]
 * @property {Object} [trace]
 */

/**
 * @typedef {Object} Webhook
 * @property {string} event
 * @property {string} [id]
 * @property {string} url
 */

/**
 * @typedef {Object} WebhookLoadMatch
 * @property {string} account_id
 * @property {string} id
 */

/**
 * @typedef {Object} WebhookListMatch
 * @property {string} account_id
 */

/**
 * @typedef {Object} WebhookCreateData
 * @property {string} account_id
 * @property {string} event
 * @property {string} url
 */

/**
 * @typedef {Object} WebhookUpdateData
 * @property {string} account_id
 * @property {string} id
 * @property {string} [event]
 * @property {string} [url]
 */

/**
 * @typedef {Object} WebhookRemoveMatch
 * @property {string} account_id
 * @property {string} id
 */

