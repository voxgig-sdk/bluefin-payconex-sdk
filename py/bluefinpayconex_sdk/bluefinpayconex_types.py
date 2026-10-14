# Typed models for the BluefinPayconex SDK.
#
# GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
# params (op.<name>.points[].g.params[]). Field/param types come from the
# canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
# @voxgig/apidef VALID_CANON). Do not edit by hand.
#
# These are TypedDicts, not dataclasses: the SDK ops return/accept plain dicts
# at runtime, and a TypedDict IS a dict shape, so the types match the runtime.
# Optional (req:false) keys are modelled as TypedDict key-optionality
# (total=False), split into a required base + total=False subclass when a type
# has both required and optional keys.

from __future__ import annotations

from typing import TypedDict, Any


class AccountUpdater(TypedDict):
    pass


class AccountUpdaterRemoveMatchRequired(TypedDict):
    account_id: str
    subscription_id: str


class AccountUpdaterRemoveMatch(AccountUpdaterRemoveMatchRequired, total=False):
    record_id: str


class AccountUpdaterScheduleRequired(TypedDict):
    periodId: str
    tokens: list


class AccountUpdaterSchedule(AccountUpdaterScheduleRequired, total=False):
    enabled: bool
    periodDate: str
    responseFormat: str


class AccountUpdaterScheduleCreateDataRequired(TypedDict):
    account_id: str
    periodId: str
    tokens: list


class AccountUpdaterScheduleCreateData(AccountUpdaterScheduleCreateDataRequired, total=False):
    enabled: bool
    periodDate: str
    responseFormat: str


class AccountUpdaterScheduleWithResultRequired(TypedDict):
    cards: list
    createdAt: str
    id: str
    periodId: str
    token: str
    tokens: list
    type: str
    updatedAt: str


class AccountUpdaterScheduleWithResult(AccountUpdaterScheduleWithResultRequired, total=False):
    enabled: bool
    expiry: str
    mostRecentUpdate: dict
    periodDate: str
    responseFormat: str


class AccountUpdaterScheduleWithResultListMatch(TypedDict):
    account_id: str
    schedule_id: str


class AccountUpdaterScheduleWithResultCreateDataRequired(TypedDict):
    account_id: str
    cards: list
    createdAt: str
    id: str
    periodId: str
    token: str
    tokens: list
    type: str
    updatedAt: str


class AccountUpdaterScheduleWithResultCreateData(AccountUpdaterScheduleWithResultCreateDataRequired, total=False):
    enabled: bool
    expiry: str
    mostRecentUpdate: dict
    periodDate: str
    responseFormat: str


class AccountUpdaterSubscriptionWithResult(TypedDict, total=False):
    account_updater_pan_updates: list
    account_updater_shieldconex_updates: list
    account_updater_token_updates: list
    createdAt: str
    enabled: bool
    id: str
    periodDate: str
    periodId: str
    records: list
    responseFormat: str
    templateRef: str
    updatedAt: str


class AccountUpdaterSubscriptionWithResultLoadMatch(TypedDict):
    account_id: str
    subscription_id: str


class AccountUpdaterSubscriptionWithResultCreateDataRequired(TypedDict):
    account_id: str
    subscription_id: str


class AccountUpdaterSubscriptionWithResultCreateData(AccountUpdaterSubscriptionWithResultCreateDataRequired, total=False):
    account_updater_pan_updates: list
    account_updater_shieldconex_updates: list
    account_updater_token_updates: list
    createdAt: str
    enabled: bool
    id: str
    periodDate: str
    periodId: str
    records: list
    responseFormat: str
    templateRef: str
    updatedAt: str


class AccountUpdaterSubscriptionWithResultUpdateDataRequired(TypedDict):
    account_id: str
    subscription_id: str


class AccountUpdaterSubscriptionWithResultUpdateData(AccountUpdaterSubscriptionWithResultUpdateDataRequired, total=False):
    account_updater_pan_updates: list
    account_updater_shieldconex_updates: list
    account_updater_token_updates: list
    createdAt: str
    enabled: bool
    id: str
    periodDate: str
    periodId: str
    records: list
    responseFormat: str
    templateRef: str
    updatedAt: str


class AccountUpdaterUpdate(TypedDict, total=False):
    accountUpdaterScheduleRecordId: str
    format: str
    id: str
    newExpiry: str
    newToken: str
    oldExpiry: str
    oldToken: str
    recurringSchedules: list
    status: str
    updateId: str
    updatedAt: str


class AccountUpdaterUpdateLoadMatch(TypedDict):
    account_id: str
    id: str


class ApiKey(TypedDict, total=False):
    accounts: list
    enabled: bool
    expiresAt: str
    expiresIn: str
    id: str
    label: str
    methods: list
    scopes: list
    secret: str


class ApiKeyLoadMatch(TypedDict):
    account_id: str
    id: str


class ApiKeyListMatchRequired(TypedDict):
    account_id: str


class ApiKeyListMatch(ApiKeyListMatchRequired, total=False):
    limit: int
    page: int
    query: str


class ApiKeyCreateDataRequired(TypedDict):
    account_id: str


class ApiKeyCreateData(ApiKeyCreateDataRequired, total=False):
    accounts: list
    enabled: bool
    expiresAt: str
    expiresIn: str
    id: str
    label: str
    methods: list
    scopes: list
    secret: str


class ApiKeyUpdateDataRequired(TypedDict):
    account_id: str
    id: str


class ApiKeyUpdateData(ApiKeyUpdateDataRequired, total=False):
    accounts: list
    enabled: bool
    expiresAt: str
    expiresIn: str
    label: str
    methods: list
    scopes: list
    secret: str


class ApiKeyRemoveMatch(TypedDict):
    account_id: str
    id: str


class ApplePayMerchantDetailRequired(TypedDict):
    domains: list
    merchantUrl: str
    payconexAccountId: str


class ApplePayMerchantDetail(ApplePayMerchantDetailRequired, total=False):
    partnerMerchantName: str


class ApplePayMerchantDetailListMatch(TypedDict):
    account_id: int


class ApplePayMerchantDetailCreateDataRequired(TypedDict):
    account_id: int
    domains: list
    merchantUrl: str
    payconexAccountId: str


class ApplePayMerchantDetailCreateData(ApplePayMerchantDetailCreateDataRequired, total=False):
    partnerMerchantName: str


class ApplePaySessionRequired(TypedDict):
    referrer: str


class ApplePaySession(ApplePaySessionRequired, total=False):
    displayName: str
    display_name: str
    domainName: str
    epochTimestamp: int
    expiresAt: int
    merchantIdentifier: str
    merchantSessionIdentifier: str
    nonce: int
    operationalAnalyticsIdentifier: str
    retries: int
    signature: str


class ApplePaySessionCreateDataRequired(TypedDict):
    account_id: int
    referrer: str


class ApplePaySessionCreateData(ApplePaySessionCreateDataRequired, total=False):
    displayName: str
    display_name: str
    domainName: str
    epochTimestamp: int
    expiresAt: int
    merchantIdentifier: str
    merchantSessionIdentifier: str
    nonce: int
    operationalAnalyticsIdentifier: str
    retries: int
    signature: str


class DynamicDescriptor(TypedDict, total=False):
    city: str
    descriptor: str
    id: str
    name: str
    state: str


class DynamicDescriptorLoadMatch(TypedDict):
    account_id: str
    id: str


class DynamicDescriptorListMatchRequired(TypedDict):
    account_id: str


class DynamicDescriptorListMatch(DynamicDescriptorListMatchRequired, total=False):
    limit: int
    page: int
    query: str


class DynamicDescriptorCreateDataRequired(TypedDict):
    account_id: str


class DynamicDescriptorCreateData(DynamicDescriptorCreateDataRequired, total=False):
    city: str
    descriptor: str
    id: str
    name: str
    state: str


class DynamicDescriptorUpdateDataRequired(TypedDict):
    account_id: str
    id: str


class DynamicDescriptorUpdateData(DynamicDescriptorUpdateDataRequired, total=False):
    city: str
    descriptor: str
    name: str
    state: str


class DynamicDescriptorRemoveMatch(TypedDict):
    account_id: str
    id: str


class IFrameCreateInstanceRequired(TypedDict):
    label: str


class IFrameCreateInstance(IFrameCreateInstanceRequired, total=False):
    amount: str
    currency: str
    customer: dict
    initializeTransaction: bool
    language: str
    reference: str
    timeout: float
    tokens: list


class IFrameCreateInstanceCreateDataRequired(TypedDict):
    account_id: str
    payment_iframe_id: str
    label: str


class IFrameCreateInstanceCreateData(IFrameCreateInstanceCreateDataRequired, total=False):
    amount: str
    currency: str
    customer: dict
    initializeTransaction: bool
    language: str
    reference: str
    timeout: float
    tokens: list


class IFrameInstance(TypedDict, total=False):
    id: str


class IFrameInstanceLoadMatch(TypedDict):
    account_id: str
    id: str
    payment_iframe_id: str


class IframeRequired(TypedDict):
    allowedParentDomains: list
    allowedPaymentMethods: list
    label: str


class Iframe(IframeRequired, total=False):
    achSettings: dict
    cardSettings: dict
    clickToPaySettings: dict
    currency: str
    id: str
    language: str
    timeout: float


class IframeLoadMatch(TypedDict):
    account_id: str
    iframe_id: str


class IframeListMatch(TypedDict):
    account_id: str


class IframeCreateDataRequired(TypedDict):
    account_id: str
    allowedParentDomains: list
    allowedPaymentMethods: list
    label: str


class IframeCreateData(IframeCreateDataRequired, total=False):
    achSettings: dict
    cardSettings: dict
    clickToPaySettings: dict
    currency: str
    id: str
    language: str
    timeout: float


class IframeUpdateDataRequired(TypedDict):
    account_id: str
    iframe_id: str


class IframeUpdateData(IframeUpdateDataRequired, total=False):
    achSettings: dict
    allowedParentDomains: list
    allowedPaymentMethods: list
    cardSettings: dict
    clickToPaySettings: dict
    currency: str
    id: str
    label: str
    language: str
    timeout: float


class InitRequired(TypedDict):
    shippingAddress: dict


class Init(InitRequired, total=False):
    customer: dict
    description: str
    items: list
    level2: dict
    level3: dict
    trace: dict


class InitCreateDataRequired(TypedDict):
    account_id: str
    shippingAddress: dict


class InitCreateData(InitCreateDataRequired, total=False):
    customer: dict
    description: str
    items: list
    level2: dict
    level3: dict
    trace: dict


class ListApiKeyScopesEntry(TypedDict, total=False):
    category: str
    description: str
    enabled: bool
    level: int
    scope: str


class ListApiKeyScopesEntryListMatch(TypedDict, total=False):
    category: str
    description: str
    enabled: bool
    level: int
    scope: str


class PaymentIframe(TypedDict, total=False):
    id: str


class PaymentIframeRemoveMatch(TypedDict):
    account_id: str
    id: str


class ThreeDSecureAuthRequired(TypedDict):
    browser: dict
    card: dict
    purchase: dict
    shipping: dict


class ThreeDSecureAuth(ThreeDSecureAuthRequired, total=False):
    challenge: dict
    customer: dict
    serverTransactionID: str
    status: str
    threeDSecureChallengeIndicator: str
    threeDSecureId: str
    trace: dict


class ThreeDSecureAuthCreateDataRequired(TypedDict):
    account_id: str
    resource_id: str
    browser: dict
    card: dict
    purchase: dict
    shipping: dict


class ThreeDSecureAuthCreateData(ThreeDSecureAuthCreateDataRequired, total=False):
    challenge: dict
    customer: dict
    serverTransactionID: str
    status: str
    threeDSecureChallengeIndicator: str
    threeDSecureId: str
    trace: dict


class ThreeDSecureBrowserInitRequired(TypedDict):
    expiry: str
    pan: str


class ThreeDSecureBrowserInit(ThreeDSecureBrowserInitRequired, total=False):
    acsResultUrl: str
    acsUrl: str
    cvv: str
    paymentDetailsReference: str
    serverTransactionID: str
    status: str
    threeDSecureData: str
    threeDSecureId: str


class ThreeDSecureBrowserInitCreateDataRequired(TypedDict):
    account_id: str
    expiry: str
    pan: str


class ThreeDSecureBrowserInitCreateData(ThreeDSecureBrowserInitCreateDataRequired, total=False):
    acsResultUrl: str
    acsUrl: str
    cvv: str
    paymentDetailsReference: str
    serverTransactionID: str
    status: str
    threeDSecureData: str
    threeDSecureId: str


class ThreeDSecureStatus(TypedDict, total=False):
    error: dict
    info: dict
    serverTransactionID: str
    status: str
    threeDSecure: dict
    threeDSecureId: str


class ThreeDSecureStatusLoadMatch(TypedDict):
    account_id: str
    resource_id: str


class TransactionDetailRequired(TypedDict):
    amounts: dict
    auth: dict
    shippingAddress: dict
    status: str


class TransactionDetail(TransactionDetailRequired, total=False):
    card: dict
    customer: dict
    description: str
    id: str
    items: list
    level2: dict
    level3: dict
    overrides: dict
    timestamp: str
    trace: dict


class TransactionDetailLoadMatch(TypedDict):
    account_id: str
    transaction_id: str


class TransactionDetailUpdateDataRequired(TypedDict):
    account_id: str
    transaction_id: str


class TransactionDetailUpdateData(TransactionDetailUpdateDataRequired, total=False):
    amounts: dict
    auth: dict
    card: dict
    customer: dict
    description: str
    id: str
    items: list
    level2: dict
    level3: dict
    overrides: dict
    shippingAddress: dict
    status: str
    timestamp: str
    trace: dict


class WebhookRequired(TypedDict):
    event: str
    url: str


class Webhook(WebhookRequired, total=False):
    id: str


class WebhookLoadMatch(TypedDict):
    account_id: str
    id: str


class WebhookListMatch(TypedDict):
    account_id: str


class WebhookCreateDataRequired(TypedDict):
    account_id: str
    event: str
    url: str


class WebhookCreateData(WebhookCreateDataRequired, total=False):
    id: str


class WebhookUpdateDataRequired(TypedDict):
    account_id: str
    id: str


class WebhookUpdateData(WebhookUpdateDataRequired, total=False):
    event: str
    url: str


class WebhookRemoveMatch(TypedDict):
    account_id: str
    id: str
