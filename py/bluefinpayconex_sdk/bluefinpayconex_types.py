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


class Account(TypedDict, total=False):
    id: str


class AccountCreateDataRequired(TypedDict):
    id: str


class AccountCreateData(AccountCreateDataRequired, total=False):
    cards: Any
    enabled: Any
    periodDate: Any
    periodId: Any
    responseFormat: Any
    tokens: Any


class AccountUpdaterScheduleWithResultRequired(TypedDict):
    createdAt: str
    enabled: bool
    id: str
    token: str
    type: str
    updatedAt: str


class AccountUpdaterScheduleWithResult(AccountUpdaterScheduleWithResultRequired, total=False):
    expiry: str
    mostRecentUpdate: dict


class AccountUpdaterScheduleWithResultListMatch(TypedDict):
    account_id: str
    schedule_id: str


class AccountUpdaterSubscriptionWithResult(TypedDict, total=False):
    account_updater_pan_updates: list
    createdAt: str
    enabled: bool
    id: str
    periodDate: str
    periodId: str
    records: list
    responseFormat: str
    templateRef: str
    updatedAt: str


class AccountUpdaterSubscriptionWithResultCreateDataRequired(TypedDict):
    account_id: str
    subscription_id: str


class AccountUpdaterSubscriptionWithResultCreateData(AccountUpdaterSubscriptionWithResultCreateDataRequired, total=False):
    account_updater_pan_updates: list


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


class AccountUpdaterUpdateListMatch(TypedDict):
    account_id: str
    update_id: str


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
    label: str
    scopes: list


class ApiKeyCreateData(ApiKeyCreateDataRequired, total=False):
    accounts: list
    enabled: bool
    expiresAt: str
    expiresIn: str
    methods: list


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


class ApiKeyRemoveMatch(TypedDict):
    account_id: str
    id: str


class ApiKeyScope(TypedDict, total=False):
    category: str
    description: str
    enabled: bool
    level: int
    scope: str


class ApiKeyScopeListMatch(TypedDict, total=False):
    category: str
    description: str
    enabled: bool
    level: int
    scope: str


class ApplePayMerchantDetailRequired(TypedDict):
    domains: list
    merchantUrl: str
    payconexAccountId: str


class ApplePayMerchantDetail(ApplePayMerchantDetailRequired, total=False):
    partnerMerchantName: str


class ApplePayMerchantDetailLoadMatch(TypedDict):
    account_id: int


class ApplePayMerchantDetailCreateDataRequired(TypedDict):
    account_id: int
    domains: list


class ApplePayMerchantDetailCreateData(ApplePayMerchantDetailCreateDataRequired, total=False):
    merchantUrl: str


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
    display_name: str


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


class DynamicDescriptorCreateData(TypedDict):
    account_id: str
    city: str
    descriptor: str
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
    label: str
    language: str
    timeout: float


class IframeRemoveMatch(TypedDict):
    account_id: str
    iframe_id: str


class IframeInstanceRequired(TypedDict):
    label: str


class IframeInstance(IframeInstanceRequired, total=False):
    amount: str
    currency: str
    customer: dict
    id: str
    initializeTransaction: bool
    language: str
    reference: str
    timeout: float
    tokens: list


class IframeInstanceLoadMatch(TypedDict):
    account_id: str
    id: str
    payment_iframe_id: str


class IframeInstanceCreateDataRequired(TypedDict):
    account_id: str
    payment_iframe_id: str
    label: str


class IframeInstanceCreateData(IframeInstanceCreateDataRequired, total=False):
    amount: str
    currency: str
    customer: dict
    initializeTransaction: bool
    language: str
    reference: str
    timeout: float
    tokens: list


class N3D(TypedDict):
    pass


class N3DLoadMatch(TypedDict):
    account_id: str
    resource_id: str


class Record(TypedDict, total=False):
    id: str


class RecordRemoveMatch(TypedDict):
    account_id: str
    id: str
    subscription_id: str


class Subscription(TypedDict, total=False):
    createdAt: str
    enabled: bool
    id: str
    periodDate: str
    periodId: str
    records: list
    responseFormat: str
    templateRef: str
    updatedAt: str


class SubscriptionLoadMatch(TypedDict):
    account_id: str
    id: str


class SubscriptionUpdateDataRequired(TypedDict):
    account_id: str
    id: str


class SubscriptionUpdateData(SubscriptionUpdateDataRequired, total=False):
    enabled: bool
    periodDate: str
    periodId: str
    responseFormat: str


class SubscriptionRemoveMatch(TypedDict):
    account_id: str
    id: str


class ThreeDSecureBrowserAuthenticate(TypedDict, total=False):
    browser: dict
    card: dict
    challenge: dict
    customer: dict | None
    purchase: dict
    serverTransactionID: str
    shipping: dict
    status: str
    threeDSecureChallengeIndicator: str
    threeDSecureId: str
    trace: dict


class ThreeDSecureBrowserAuthenticateCreateDataRequired(TypedDict):
    account_id: str
    resource_id: str


class ThreeDSecureBrowserAuthenticateCreateData(ThreeDSecureBrowserAuthenticateCreateDataRequired, total=False):
    browser: dict
    card: dict
    customer: dict | None
    purchase: dict
    shipping: dict
    threeDSecureChallengeIndicator: str
    trace: dict


class ThreeDSecureBrowserInitRequired(TypedDict):
    expiry: str
    pan: str


class ThreeDSecureBrowserInit(ThreeDSecureBrowserInitRequired, total=False):
    acsResultUrl: str | None
    acsUrl: str | None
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
    cvv: str


class TransactionDetailRequired(TypedDict):
    status: str


class TransactionDetail(TransactionDetailRequired, total=False):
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
    timestamp: str
    trace: dict


class TransactionDetailLoadMatch(TypedDict):
    account_id: str
    transaction_id: str


class TransactionDetailUpdateDataRequired(TypedDict):
    account_id: str
    transaction_id: str


class TransactionDetailUpdateData(TransactionDetailUpdateDataRequired, total=False):
    customer: dict
    description: str
    items: list
    level3: dict
    overrides: dict
    shippingAddress: dict


class TransactionMeta(TypedDict, total=False):
    customer: dict
    description: str
    items: list
    level2: dict
    level3: dict
    shippingAddress: dict
    trace: dict


class TransactionMetaCreateDataRequired(TypedDict):
    account_id: str


class TransactionMetaCreateData(TransactionMetaCreateDataRequired, total=False):
    customer: dict
    description: str
    items: list
    level2: dict
    level3: dict
    shippingAddress: dict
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


class WebhookCreateData(TypedDict):
    account_id: str
    event: str
    url: str


class WebhookUpdateDataRequired(TypedDict):
    account_id: str
    id: str


class WebhookUpdateData(WebhookUpdateDataRequired, total=False):
    event: str
    url: str


class WebhookRemoveMatch(TypedDict):
    account_id: str
    id: str
