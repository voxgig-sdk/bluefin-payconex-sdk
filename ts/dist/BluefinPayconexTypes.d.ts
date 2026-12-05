export interface Account {
    id?: string;
}
export interface AccountCreateData {
    id: string;
    cards?: any;
    enabled?: any;
    periodDate?: any;
    periodId?: any;
    responseFormat?: any;
    tokens?: any;
    $action?: string;
    [action: string]: any;
}
export interface AccountUpdaterScheduleWithResult {
    createdAt: string;
    enabled: boolean;
    expiry?: string;
    id: string;
    mostRecentUpdate?: Record<string, any>;
    token: string;
    type: string;
    updatedAt: string;
}
export interface AccountUpdaterScheduleWithResultListMatch {
    account_id: string;
    schedule_id: string;
}
export interface AccountUpdaterSubscriptionWithResult {
    account_updater_pan_updates?: any[];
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
export interface AccountUpdaterSubscriptionWithResultCreateData {
    account_id: string;
    subscription_id: string;
    account_updater_pan_updates?: any[];
    $action?: string;
    [action: string]: any;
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
export interface AccountUpdaterUpdateListMatch {
    account_id: string;
    update_id: string;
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
    label: string;
    methods?: any[];
    scopes: any[];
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
}
export interface ApiKeyRemoveMatch {
    account_id: string;
    id: string;
}
export interface ApiKeyScope {
    category?: string;
    description?: string;
    enabled?: boolean;
    level?: number;
    scope?: string;
}
export interface ApiKeyScopeListMatch {
    category?: string;
    description?: string;
    enabled?: boolean;
    level?: number;
    scope?: string;
}
export interface ApplePayMerchantDetail {
    domains: any[];
    merchantUrl: string;
    partnerMerchantName?: string;
    payconexAccountId: string;
}
export interface ApplePayMerchantDetailLoadMatch {
    account_id: number;
}
export interface ApplePayMerchantDetailCreateData {
    account_id: number;
    domains: any[];
    merchantUrl?: string;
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
    display_name?: string;
    referrer: string;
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
    city: string;
    descriptor: string;
    name: string;
    state: string;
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
    label?: string;
    language?: string;
    timeout?: number;
}
export interface IframeRemoveMatch {
    account_id: string;
    iframe_id: string;
}
export interface IframeInstance {
    amount?: string;
    currency?: string;
    customer?: Record<string, any>;
    id?: string;
    initializeTransaction?: boolean;
    label: string;
    language?: string;
    reference?: string;
    timeout?: number;
    tokens?: any[];
}
export interface IframeInstanceLoadMatch {
    account_id: string;
    id: string;
    payment_iframe_id: string;
}
export interface IframeInstanceCreateData {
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
export interface N3D {
}
export interface N3DLoadMatch {
    account_id: string;
    resource_id: string;
    $action?: string;
    [action: string]: any;
}
export interface RecordType {
    id?: string;
}
export interface RecordRemoveMatch {
    account_id: string;
    id: string;
    subscription_id: string;
}
export interface Subscription {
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
export interface SubscriptionLoadMatch {
    account_id: string;
    id: string;
}
export interface SubscriptionUpdateData {
    account_id: string;
    id: string;
    enabled?: boolean;
    periodDate?: string;
    periodId?: string;
    responseFormat?: string;
}
export interface SubscriptionRemoveMatch {
    account_id: string;
    id: string;
}
export interface ThreeDSecureBrowserAuthenticate {
    browser?: Record<string, any>;
    card?: Record<string, any>;
    challenge?: Record<string, any>;
    customer?: Record<string, any> | null;
    purchase?: Record<string, any>;
    serverTransactionID?: string;
    shipping?: Record<string, any>;
    status?: string;
    threeDSecureChallengeIndicator?: string;
    threeDSecureId?: string;
    trace?: Record<string, any>;
}
export interface ThreeDSecureBrowserAuthenticateCreateData {
    account_id: string;
    resource_id: string;
    browser?: Record<string, any>;
    card?: Record<string, any>;
    customer?: Record<string, any> | null;
    purchase?: Record<string, any>;
    shipping?: Record<string, any>;
    threeDSecureChallengeIndicator?: string;
    trace?: Record<string, any>;
}
export interface ThreeDSecureBrowserInit {
    acsResultUrl?: string | null;
    acsUrl?: string | null;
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
    cvv?: string;
    expiry: string;
    pan: string;
}
export interface TransactionDetail {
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
    customer?: Record<string, any>;
    description?: string;
    items?: any[];
    level3?: Record<string, any>;
    overrides?: Record<string, any>;
    shippingAddress?: Record<string, any>;
}
export interface TransactionMeta {
    customer?: Record<string, any>;
    description?: string;
    items?: any[];
    level2?: Record<string, any>;
    level3?: Record<string, any>;
    shippingAddress?: Record<string, any>;
    trace?: Record<string, any>;
}
export interface TransactionMetaCreateData {
    account_id: string;
    customer?: Record<string, any>;
    description?: string;
    items?: any[];
    level2?: Record<string, any>;
    level3?: Record<string, any>;
    shippingAddress?: Record<string, any>;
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
