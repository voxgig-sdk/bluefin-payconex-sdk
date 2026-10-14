export interface AccountUpdater {
}
export interface AccountUpdaterRemoveMatch {
    account_id: string;
    record_id?: string;
    subscription_id: string;
}
export interface AccountUpdaterSchedule {
    enabled?: boolean;
    periodDate?: string;
    periodId: string;
    responseFormat?: string;
    tokens: any[];
}
export interface AccountUpdaterScheduleCreateData {
    account_id: string;
    enabled?: boolean;
    periodDate?: string;
    periodId: string;
    responseFormat?: string;
    tokens: any[];
}
export interface AccountUpdaterScheduleWithResult {
    cards: any[];
    createdAt: string;
    enabled?: boolean;
    expiry?: string;
    id: string;
    mostRecentUpdate?: Record<string, any>;
    periodDate?: string;
    periodId: string;
    responseFormat?: string;
    token: string;
    tokens: any[];
    type: string;
    updatedAt: string;
}
export interface AccountUpdaterScheduleWithResultListMatch {
    account_id: string;
    schedule_id: string;
}
export interface AccountUpdaterScheduleWithResultCreateData {
    account_id: string;
    cards: any[];
    createdAt: string;
    enabled?: boolean;
    expiry?: string;
    id: string;
    mostRecentUpdate?: Record<string, any>;
    periodDate?: string;
    periodId: string;
    responseFormat?: string;
    token: string;
    tokens: any[];
    type: string;
    updatedAt: string;
}
export interface AccountUpdaterSubscriptionWithResult {
    account_updater_pan_updates?: any[];
    account_updater_shieldconex_updates?: any[];
    account_updater_token_updates?: any[];
    createdAt?: string;
    enabled?: boolean;
    id?: string;
    periodDate?: string;
    periodId?: string;
    records?: any[];
    responseFormat?: string;
    templateRef?: string;
    updatedAt?: string;
}
export interface AccountUpdaterSubscriptionWithResultLoadMatch {
    account_id: string;
    subscription_id: string;
}
export interface AccountUpdaterSubscriptionWithResultCreateData {
    account_id: string;
    subscription_id: string;
    account_updater_pan_updates?: any[];
    account_updater_shieldconex_updates?: any[];
    account_updater_token_updates?: any[];
    createdAt?: string;
    enabled?: boolean;
    id?: string;
    periodDate?: string;
    periodId?: string;
    records?: any[];
    responseFormat?: string;
    templateRef?: string;
    updatedAt?: string;
}
export interface AccountUpdaterSubscriptionWithResultUpdateData {
    account_id: string;
    subscription_id: string;
    account_updater_pan_updates?: any[];
    account_updater_shieldconex_updates?: any[];
    account_updater_token_updates?: any[];
    createdAt?: string;
    enabled?: boolean;
    id?: string;
    periodDate?: string;
    periodId?: string;
    records?: any[];
    responseFormat?: string;
    templateRef?: string;
    updatedAt?: string;
}
export interface AccountUpdaterUpdate {
    accountUpdaterScheduleRecordId?: string;
    format?: string;
    id?: string;
    newExpiry?: string;
    newToken?: string;
    oldExpiry?: string;
    oldToken?: string;
    recurringSchedules?: any[];
    status?: string;
    updateId?: string;
    updatedAt?: string;
}
export interface AccountUpdaterUpdateLoadMatch {
    account_id: string;
    id: string;
}
export interface ApiKey {
    accounts?: any[];
    enabled?: boolean;
    expiresAt?: string;
    expiresIn?: string;
    id?: string;
    label?: string;
    methods?: any[];
    scopes?: any[];
    secret?: string;
}
export interface ApiKeyLoadMatch {
    account_id: string;
    id: string;
}
export interface ApiKeyListMatch {
    account_id: string;
    limit?: number;
    page?: number;
    query?: string;
}
export interface ApiKeyCreateData {
    account_id: string;
    accounts?: any[];
    enabled?: boolean;
    expiresAt?: string;
    expiresIn?: string;
    id?: string;
    label?: string;
    methods?: any[];
    scopes?: any[];
    secret?: string;
}
export interface ApiKeyUpdateData {
    account_id: string;
    id: string;
    accounts?: any[];
    enabled?: boolean;
    expiresAt?: string;
    expiresIn?: string;
    label?: string;
    methods?: any[];
    scopes?: any[];
    secret?: string;
}
export interface ApiKeyRemoveMatch {
    account_id: string;
    id: string;
}
export interface ApplePayMerchantDetail {
    domains: any[];
    merchantUrl: string;
    partnerMerchantName?: string;
    payconexAccountId: string;
}
export interface ApplePayMerchantDetailListMatch {
    account_id: number;
}
export interface ApplePayMerchantDetailCreateData {
    account_id: number;
    domains: any[];
    merchantUrl: string;
    partnerMerchantName?: string;
    payconexAccountId: string;
}
export interface ApplePaySession {
    displayName?: string;
    display_name?: string;
    domainName?: string;
    epochTimestamp?: number;
    expiresAt?: number;
    merchantIdentifier?: string;
    merchantSessionIdentifier?: string;
    nonce?: number;
    operationalAnalyticsIdentifier?: string;
    referrer: string;
    retries?: number;
    signature?: string;
}
export interface ApplePaySessionCreateData {
    account_id: number;
    displayName?: string;
    display_name?: string;
    domainName?: string;
    epochTimestamp?: number;
    expiresAt?: number;
    merchantIdentifier?: string;
    merchantSessionIdentifier?: string;
    nonce?: number;
    operationalAnalyticsIdentifier?: string;
    referrer: string;
    retries?: number;
    signature?: string;
}
export interface DynamicDescriptor {
    city?: string;
    descriptor?: string;
    id?: string;
    name?: string;
    state?: string;
}
export interface DynamicDescriptorLoadMatch {
    account_id: string;
    id: string;
}
export interface DynamicDescriptorListMatch {
    account_id: string;
    limit?: number;
    page?: number;
    query?: string;
}
export interface DynamicDescriptorCreateData {
    account_id: string;
    city?: string;
    descriptor?: string;
    id?: string;
    name?: string;
    state?: string;
}
export interface DynamicDescriptorUpdateData {
    account_id: string;
    id: string;
    city?: string;
    descriptor?: string;
    name?: string;
    state?: string;
}
export interface DynamicDescriptorRemoveMatch {
    account_id: string;
    id: string;
}
export interface IFrameCreateInstance {
    amount?: string;
    currency?: string;
    customer?: Record<string, any>;
    initializeTransaction?: boolean;
    label: string;
    language?: string;
    reference?: string;
    timeout?: number;
    tokens?: any[];
}
export interface IFrameCreateInstanceCreateData {
    account_id: string;
    payment_iframe_id: string;
    amount?: string;
    currency?: string;
    customer?: Record<string, any>;
    initializeTransaction?: boolean;
    label: string;
    language?: string;
    reference?: string;
    timeout?: number;
    tokens?: any[];
}
export interface IFrameInstance {
    id?: string;
}
export interface IFrameInstanceLoadMatch {
    account_id: string;
    id: string;
    payment_iframe_id: string;
}
export interface Iframe {
    achSettings?: Record<string, any>;
    allowedParentDomains: any[];
    allowedPaymentMethods: any[];
    cardSettings?: Record<string, any>;
    clickToPaySettings?: Record<string, any>;
    currency?: string;
    id?: string;
    label: string;
    language?: string;
    timeout?: number;
}
export interface IframeLoadMatch {
    account_id: string;
    iframe_id: string;
}
export interface IframeListMatch {
    account_id: string;
}
export interface IframeCreateData {
    account_id: string;
    achSettings?: Record<string, any>;
    allowedParentDomains: any[];
    allowedPaymentMethods: any[];
    cardSettings?: Record<string, any>;
    clickToPaySettings?: Record<string, any>;
    currency?: string;
    id?: string;
    label: string;
    language?: string;
    timeout?: number;
}
export interface IframeUpdateData {
    account_id: string;
    iframe_id: string;
    achSettings?: Record<string, any>;
    allowedParentDomains?: any[];
    allowedPaymentMethods?: any[];
    cardSettings?: Record<string, any>;
    clickToPaySettings?: Record<string, any>;
    currency?: string;
    id?: string;
    label?: string;
    language?: string;
    timeout?: number;
}
export interface Init {
    customer?: Record<string, any>;
    description?: string;
    items?: any[];
    level2?: Record<string, any>;
    level3?: Record<string, any>;
    shippingAddress: Record<string, any>;
    trace?: Record<string, any>;
}
export interface InitCreateData {
    account_id: string;
    customer?: Record<string, any>;
    description?: string;
    items?: any[];
    level2?: Record<string, any>;
    level3?: Record<string, any>;
    shippingAddress: Record<string, any>;
    trace?: Record<string, any>;
}
export interface ListApiKeyScopesEntry {
    category?: string;
    description?: string;
    enabled?: boolean;
    level?: number;
    scope?: string;
}
export interface ListApiKeyScopesEntryListMatch {
    category?: string;
    description?: string;
    enabled?: boolean;
    level?: number;
    scope?: string;
}
export interface PaymentIframe {
    id?: string;
}
export interface PaymentIframeRemoveMatch {
    account_id: string;
    id: string;
}
export interface ThreeDSecureAuth {
    browser: Record<string, any>;
    card: Record<string, any>;
    challenge?: Record<string, any>;
    customer?: Record<string, any>;
    purchase: Record<string, any>;
    serverTransactionID?: string;
    shipping: Record<string, any>;
    status?: string;
    threeDSecureChallengeIndicator?: string;
    threeDSecureId?: string;
    trace?: Record<string, any>;
}
export interface ThreeDSecureAuthCreateData {
    account_id: string;
    resource_id: string;
    browser: Record<string, any>;
    card: Record<string, any>;
    challenge?: Record<string, any>;
    customer?: Record<string, any>;
    purchase: Record<string, any>;
    serverTransactionID?: string;
    shipping: Record<string, any>;
    status?: string;
    threeDSecureChallengeIndicator?: string;
    threeDSecureId?: string;
    trace?: Record<string, any>;
}
export interface ThreeDSecureBrowserInit {
    acsResultUrl?: string;
    acsUrl?: string;
    cvv?: string;
    expiry: string;
    pan: string;
    paymentDetailsReference?: string;
    serverTransactionID?: string;
    status?: string;
    threeDSecureData?: string;
    threeDSecureId?: string;
}
export interface ThreeDSecureBrowserInitCreateData {
    account_id: string;
    acsResultUrl?: string;
    acsUrl?: string;
    cvv?: string;
    expiry: string;
    pan: string;
    paymentDetailsReference?: string;
    serverTransactionID?: string;
    status?: string;
    threeDSecureData?: string;
    threeDSecureId?: string;
}
export interface ThreeDSecureStatus {
    error?: Record<string, any>;
    info?: Record<string, any>;
    serverTransactionID?: string;
    status?: string;
    threeDSecure?: Record<string, any>;
    threeDSecureId?: string;
}
export interface ThreeDSecureStatusLoadMatch {
    account_id: string;
    resource_id: string;
}
export interface TransactionDetail {
    amounts: Record<string, any>;
    auth: Record<string, any>;
    card?: Record<string, any>;
    customer?: Record<string, any>;
    description?: string;
    id?: string;
    items?: any[];
    level2?: Record<string, any>;
    level3?: Record<string, any>;
    overrides?: Record<string, any>;
    shippingAddress: Record<string, any>;
    status: string;
    timestamp?: string;
    trace?: Record<string, any>;
}
export interface TransactionDetailLoadMatch {
    account_id: string;
    transaction_id: string;
}
export interface TransactionDetailUpdateData {
    account_id: string;
    transaction_id: string;
    amounts?: Record<string, any>;
    auth?: Record<string, any>;
    card?: Record<string, any>;
    customer?: Record<string, any>;
    description?: string;
    id?: string;
    items?: any[];
    level2?: Record<string, any>;
    level3?: Record<string, any>;
    overrides?: Record<string, any>;
    shippingAddress?: Record<string, any>;
    status?: string;
    timestamp?: string;
    trace?: Record<string, any>;
}
export interface Webhook {
    event: string;
    id?: string;
    url: string;
}
export interface WebhookLoadMatch {
    account_id: string;
    id: string;
}
export interface WebhookListMatch {
    account_id: string;
}
export interface WebhookCreateData {
    account_id: string;
    event: string;
    id?: string;
    url: string;
}
export interface WebhookUpdateData {
    account_id: string;
    id: string;
    event?: string;
    url?: string;
}
export interface WebhookRemoveMatch {
    account_id: string;
    id: string;
}
