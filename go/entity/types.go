// Typed models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields[] and per-op
// params (op.<name>.points[].args.params[]). Field/param types come from the
// canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
// @voxgig/apidef VALID_CANON). Do not edit by hand.
package entity

import (
	"encoding/json"

	"github.com/voxgig-sdk/bluefin-payconex-sdk/go/core"
)

// AccountUpdater is the typed data model for the account_updater entity.
type AccountUpdater struct {
}

// AccountUpdaterRemoveMatch is the typed request payload for AccountUpdater.RemoveTyped.
type AccountUpdaterRemoveMatch struct {
	AccountId string `json:"account_id"`
	RecordId *string `json:"record_id,omitempty"`
	SubscriptionId string `json:"subscription_id"`
}

// AccountUpdaterSchedule is the typed data model for the account_updater_schedule entity.
type AccountUpdaterSchedule struct {
	Enabled *bool `json:"enabled,omitempty"`
	PeriodDate *string `json:"periodDate,omitempty"`
	PeriodId string `json:"periodId"`
	ResponseFormat *string `json:"responseFormat,omitempty"`
	Tokens []any `json:"tokens"`
}

// AccountUpdaterScheduleCreateData is the typed request payload for AccountUpdaterSchedule.CreateTyped.
type AccountUpdaterScheduleCreateData struct {
	AccountId string `json:"account_id"`
	Enabled *bool `json:"enabled,omitempty"`
	PeriodDate *string `json:"periodDate,omitempty"`
	PeriodId string `json:"periodId"`
	ResponseFormat *string `json:"responseFormat,omitempty"`
	Tokens []any `json:"tokens"`
}

// AccountUpdaterScheduleWithResult is the typed data model for the account_updater_schedule_with_result entity.
type AccountUpdaterScheduleWithResult struct {
	Cards []any `json:"cards"`
	CreatedAt string `json:"createdAt"`
	Enabled *bool `json:"enabled,omitempty"`
	Expiry *string `json:"expiry,omitempty"`
	Id string `json:"id"`
	MostRecentUpdate *map[string]any `json:"mostRecentUpdate,omitempty"`
	PeriodDate *string `json:"periodDate,omitempty"`
	PeriodId string `json:"periodId"`
	ResponseFormat *string `json:"responseFormat,omitempty"`
	Token string `json:"token"`
	Tokens []any `json:"tokens"`
	Type string `json:"type"`
	UpdatedAt string `json:"updatedAt"`
}

// AccountUpdaterScheduleWithResultListMatch is the typed request payload for AccountUpdaterScheduleWithResult.ListTyped.
type AccountUpdaterScheduleWithResultListMatch struct {
	AccountId string `json:"account_id"`
	ScheduleId string `json:"schedule_id"`
}

// AccountUpdaterScheduleWithResultCreateData is the typed request payload for AccountUpdaterScheduleWithResult.CreateTyped.
type AccountUpdaterScheduleWithResultCreateData struct {
	AccountId string `json:"account_id"`
	Cards []any `json:"cards"`
	CreatedAt string `json:"createdAt"`
	Enabled *bool `json:"enabled,omitempty"`
	Expiry *string `json:"expiry,omitempty"`
	Id string `json:"id"`
	MostRecentUpdate *map[string]any `json:"mostRecentUpdate,omitempty"`
	PeriodDate *string `json:"periodDate,omitempty"`
	PeriodId string `json:"periodId"`
	ResponseFormat *string `json:"responseFormat,omitempty"`
	Token string `json:"token"`
	Tokens []any `json:"tokens"`
	Type string `json:"type"`
	UpdatedAt string `json:"updatedAt"`
}

// AccountUpdaterSubscriptionWithResult is the typed data model for the account_updater_subscription_with_result entity.
type AccountUpdaterSubscriptionWithResult struct {
	CreatedAt *string `json:"createdAt,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	Id *string `json:"id,omitempty"`
	PeriodDate *string `json:"periodDate,omitempty"`
	PeriodId *string `json:"periodId,omitempty"`
	Records *[]any `json:"records,omitempty"`
	ResponseFormat *string `json:"responseFormat,omitempty"`
	TemplateRef *string `json:"templateRef,omitempty"`
	UpdatedAt *string `json:"updatedAt,omitempty"`
}

// AccountUpdaterSubscriptionWithResultLoadMatch is the typed request payload for AccountUpdaterSubscriptionWithResult.LoadTyped.
type AccountUpdaterSubscriptionWithResultLoadMatch struct {
	AccountId string `json:"account_id"`
	SubscriptionId string `json:"subscription_id"`
}

// AccountUpdaterSubscriptionWithResultCreateData is the typed request payload for AccountUpdaterSubscriptionWithResult.CreateTyped.
type AccountUpdaterSubscriptionWithResultCreateData struct {
	AccountId string `json:"account_id"`
	SubscriptionId string `json:"subscription_id"`
	CreatedAt *string `json:"createdAt,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	Id *string `json:"id,omitempty"`
	PeriodDate *string `json:"periodDate,omitempty"`
	PeriodId *string `json:"periodId,omitempty"`
	Records *[]any `json:"records,omitempty"`
	ResponseFormat *string `json:"responseFormat,omitempty"`
	TemplateRef *string `json:"templateRef,omitempty"`
	UpdatedAt *string `json:"updatedAt,omitempty"`
}

// AccountUpdaterSubscriptionWithResultUpdateData is the typed request payload for AccountUpdaterSubscriptionWithResult.UpdateTyped.
type AccountUpdaterSubscriptionWithResultUpdateData struct {
	AccountId string `json:"account_id"`
	SubscriptionId string `json:"subscription_id"`
	CreatedAt *string `json:"createdAt,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	Id *string `json:"id,omitempty"`
	PeriodDate *string `json:"periodDate,omitempty"`
	PeriodId *string `json:"periodId,omitempty"`
	Records *[]any `json:"records,omitempty"`
	ResponseFormat *string `json:"responseFormat,omitempty"`
	TemplateRef *string `json:"templateRef,omitempty"`
	UpdatedAt *string `json:"updatedAt,omitempty"`
}

// AccountUpdaterUpdate is the typed data model for the account_updater_update entity.
type AccountUpdaterUpdate struct {
	AccountUpdaterScheduleRecordId *string `json:"accountUpdaterScheduleRecordId,omitempty"`
	Format *string `json:"format,omitempty"`
	Id *string `json:"id,omitempty"`
	NewExpiry *string `json:"newExpiry,omitempty"`
	NewToken *string `json:"newToken,omitempty"`
	OldExpiry *string `json:"oldExpiry,omitempty"`
	OldToken *string `json:"oldToken,omitempty"`
	RecurringSchedules *[]any `json:"recurringSchedules,omitempty"`
	Status *string `json:"status,omitempty"`
	UpdateId *string `json:"updateId,omitempty"`
	UpdatedAt *string `json:"updatedAt,omitempty"`
}

// AccountUpdaterUpdateLoadMatch is the typed request payload for AccountUpdaterUpdate.LoadTyped.
type AccountUpdaterUpdateLoadMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// ApiKey is the typed data model for the api_key entity.
type ApiKey struct {
	Accounts *[]any `json:"accounts,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	ExpiresAt *string `json:"expiresAt,omitempty"`
	ExpiresIn *string `json:"expiresIn,omitempty"`
	Id *string `json:"id,omitempty"`
	Label *string `json:"label,omitempty"`
	Methods *[]any `json:"methods,omitempty"`
	Scopes *[]any `json:"scopes,omitempty"`
	Secret *string `json:"secret,omitempty"`
}

// ApiKeyLoadMatch is the typed request payload for ApiKey.LoadTyped.
type ApiKeyLoadMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// ApiKeyListMatch is the typed request payload for ApiKey.ListTyped.
type ApiKeyListMatch struct {
	AccountId string `json:"account_id"`
	Limit *int `json:"limit,omitempty"`
	Page *int `json:"page,omitempty"`
	Query *string `json:"query,omitempty"`
}

// ApiKeyCreateData is the typed request payload for ApiKey.CreateTyped.
type ApiKeyCreateData struct {
	AccountId string `json:"account_id"`
	Accounts *[]any `json:"accounts,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	ExpiresAt *string `json:"expiresAt,omitempty"`
	ExpiresIn *string `json:"expiresIn,omitempty"`
	Id *string `json:"id,omitempty"`
	Label *string `json:"label,omitempty"`
	Methods *[]any `json:"methods,omitempty"`
	Scopes *[]any `json:"scopes,omitempty"`
	Secret *string `json:"secret,omitempty"`
}

// ApiKeyUpdateData is the typed request payload for ApiKey.UpdateTyped.
type ApiKeyUpdateData struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
	Accounts *[]any `json:"accounts,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	ExpiresAt *string `json:"expiresAt,omitempty"`
	ExpiresIn *string `json:"expiresIn,omitempty"`
	Label *string `json:"label,omitempty"`
	Methods *[]any `json:"methods,omitempty"`
	Scopes *[]any `json:"scopes,omitempty"`
	Secret *string `json:"secret,omitempty"`
}

// ApiKeyRemoveMatch is the typed request payload for ApiKey.RemoveTyped.
type ApiKeyRemoveMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// ApplePayMerchantDetail is the typed data model for the apple_pay_merchant_detail entity.
type ApplePayMerchantDetail struct {
	Domains []any `json:"domains"`
	MerchantUrl string `json:"merchantUrl"`
	PartnerMerchantName *string `json:"partnerMerchantName,omitempty"`
	PayconexAccountId string `json:"payconexAccountId"`
}

// ApplePayMerchantDetailListMatch is the typed request payload for ApplePayMerchantDetail.ListTyped.
type ApplePayMerchantDetailListMatch struct {
	AccountId int `json:"account_id"`
}

// ApplePayMerchantDetailCreateData is the typed request payload for ApplePayMerchantDetail.CreateTyped.
type ApplePayMerchantDetailCreateData struct {
	AccountId int `json:"account_id"`
	Domains []any `json:"domains"`
	MerchantUrl string `json:"merchantUrl"`
	PartnerMerchantName *string `json:"partnerMerchantName,omitempty"`
	PayconexAccountId string `json:"payconexAccountId"`
}

// ApplePaySession is the typed data model for the apple_pay_session entity.
type ApplePaySession struct {
	DisplayName *string `json:"displayName,omitempty"`
	DisplayName2 *string `json:"display_name,omitempty"`
	DomainName *string `json:"domainName,omitempty"`
	EpochTimestamp *int `json:"epochTimestamp,omitempty"`
	ExpiresAt *int `json:"expiresAt,omitempty"`
	MerchantIdentifier *string `json:"merchantIdentifier,omitempty"`
	MerchantSessionIdentifier *string `json:"merchantSessionIdentifier,omitempty"`
	Nonce *int `json:"nonce,omitempty"`
	OperationalAnalyticsIdentifier *string `json:"operationalAnalyticsIdentifier,omitempty"`
	Referrer string `json:"referrer"`
	Retries *int `json:"retries,omitempty"`
	Signature *string `json:"signature,omitempty"`
}

// ApplePaySessionCreateData is the typed request payload for ApplePaySession.CreateTyped.
type ApplePaySessionCreateData struct {
	AccountId int `json:"account_id"`
	DisplayName *string `json:"displayName,omitempty"`
	DisplayName2 *string `json:"display_name,omitempty"`
	DomainName *string `json:"domainName,omitempty"`
	EpochTimestamp *int `json:"epochTimestamp,omitempty"`
	ExpiresAt *int `json:"expiresAt,omitempty"`
	MerchantIdentifier *string `json:"merchantIdentifier,omitempty"`
	MerchantSessionIdentifier *string `json:"merchantSessionIdentifier,omitempty"`
	Nonce *int `json:"nonce,omitempty"`
	OperationalAnalyticsIdentifier *string `json:"operationalAnalyticsIdentifier,omitempty"`
	Referrer string `json:"referrer"`
	Retries *int `json:"retries,omitempty"`
	Signature *string `json:"signature,omitempty"`
}

// DynamicDescriptor is the typed data model for the dynamic_descriptor entity.
type DynamicDescriptor struct {
	City *string `json:"city,omitempty"`
	Descriptor *string `json:"descriptor,omitempty"`
	Id *string `json:"id,omitempty"`
	Name *string `json:"name,omitempty"`
	State *string `json:"state,omitempty"`
}

// DynamicDescriptorLoadMatch is the typed request payload for DynamicDescriptor.LoadTyped.
type DynamicDescriptorLoadMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// DynamicDescriptorListMatch is the typed request payload for DynamicDescriptor.ListTyped.
type DynamicDescriptorListMatch struct {
	AccountId string `json:"account_id"`
	Limit *int `json:"limit,omitempty"`
	Page *int `json:"page,omitempty"`
	Query *string `json:"query,omitempty"`
}

// DynamicDescriptorCreateData is the typed request payload for DynamicDescriptor.CreateTyped.
type DynamicDescriptorCreateData struct {
	AccountId string `json:"account_id"`
	City *string `json:"city,omitempty"`
	Descriptor *string `json:"descriptor,omitempty"`
	Id *string `json:"id,omitempty"`
	Name *string `json:"name,omitempty"`
	State *string `json:"state,omitempty"`
}

// DynamicDescriptorUpdateData is the typed request payload for DynamicDescriptor.UpdateTyped.
type DynamicDescriptorUpdateData struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
	City *string `json:"city,omitempty"`
	Descriptor *string `json:"descriptor,omitempty"`
	Name *string `json:"name,omitempty"`
	State *string `json:"state,omitempty"`
}

// DynamicDescriptorRemoveMatch is the typed request payload for DynamicDescriptor.RemoveTyped.
type DynamicDescriptorRemoveMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// IFrameCreateInstance is the typed data model for the i_frame_create_instance entity.
type IFrameCreateInstance struct {
	Amount *string `json:"amount,omitempty"`
	Currency *string `json:"currency,omitempty"`
	Customer *map[string]any `json:"customer,omitempty"`
	InitializeTransaction *bool `json:"initializeTransaction,omitempty"`
	Label string `json:"label"`
	Language *string `json:"language,omitempty"`
	Reference *string `json:"reference,omitempty"`
	Timeout *float64 `json:"timeout,omitempty"`
	Tokens *[]any `json:"tokens,omitempty"`
}

// IFrameCreateInstanceCreateData is the typed request payload for IFrameCreateInstance.CreateTyped.
type IFrameCreateInstanceCreateData struct {
	AccountId string `json:"account_id"`
	PaymentIframeId string `json:"payment_iframe_id"`
	Amount *string `json:"amount,omitempty"`
	Currency *string `json:"currency,omitempty"`
	Customer *map[string]any `json:"customer,omitempty"`
	InitializeTransaction *bool `json:"initializeTransaction,omitempty"`
	Label string `json:"label"`
	Language *string `json:"language,omitempty"`
	Reference *string `json:"reference,omitempty"`
	Timeout *float64 `json:"timeout,omitempty"`
	Tokens *[]any `json:"tokens,omitempty"`
}

// IFrameInstance is the typed data model for the i_frame_instance entity.
type IFrameInstance struct {
	Id *string `json:"id,omitempty"`
}

// IFrameInstanceLoadMatch is the typed request payload for IFrameInstance.LoadTyped.
type IFrameInstanceLoadMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
	PaymentIframeId string `json:"payment_iframe_id"`
}

// Iframe is the typed data model for the iframe entity.
type Iframe struct {
	AchSettings *map[string]any `json:"achSettings,omitempty"`
	AllowedParentDomains []any `json:"allowedParentDomains"`
	AllowedPaymentMethods []any `json:"allowedPaymentMethods"`
	CardSettings *map[string]any `json:"cardSettings,omitempty"`
	ClickToPaySettings *map[string]any `json:"clickToPaySettings,omitempty"`
	Currency *string `json:"currency,omitempty"`
	Id *string `json:"id,omitempty"`
	Label string `json:"label"`
	Language *string `json:"language,omitempty"`
	Timeout *float64 `json:"timeout,omitempty"`
}

// IframeLoadMatch is the typed request payload for Iframe.LoadTyped.
type IframeLoadMatch struct {
	AccountId string `json:"account_id"`
	IframeId string `json:"iframe_id"`
}

// IframeListMatch is the typed request payload for Iframe.ListTyped.
type IframeListMatch struct {
	AccountId string `json:"account_id"`
}

// IframeCreateData is the typed request payload for Iframe.CreateTyped.
type IframeCreateData struct {
	AccountId string `json:"account_id"`
	AchSettings *map[string]any `json:"achSettings,omitempty"`
	AllowedParentDomains []any `json:"allowedParentDomains"`
	AllowedPaymentMethods []any `json:"allowedPaymentMethods"`
	CardSettings *map[string]any `json:"cardSettings,omitempty"`
	ClickToPaySettings *map[string]any `json:"clickToPaySettings,omitempty"`
	Currency *string `json:"currency,omitempty"`
	Id *string `json:"id,omitempty"`
	Label string `json:"label"`
	Language *string `json:"language,omitempty"`
	Timeout *float64 `json:"timeout,omitempty"`
}

// IframeUpdateData is the typed request payload for Iframe.UpdateTyped.
type IframeUpdateData struct {
	AccountId string `json:"account_id"`
	IframeId string `json:"iframe_id"`
	AchSettings *map[string]any `json:"achSettings,omitempty"`
	AllowedParentDomains *[]any `json:"allowedParentDomains,omitempty"`
	AllowedPaymentMethods *[]any `json:"allowedPaymentMethods,omitempty"`
	CardSettings *map[string]any `json:"cardSettings,omitempty"`
	ClickToPaySettings *map[string]any `json:"clickToPaySettings,omitempty"`
	Currency *string `json:"currency,omitempty"`
	Id *string `json:"id,omitempty"`
	Label *string `json:"label,omitempty"`
	Language *string `json:"language,omitempty"`
	Timeout *float64 `json:"timeout,omitempty"`
}

// Init is the typed data model for the init entity.
type Init struct {
	Customer *map[string]any `json:"customer,omitempty"`
	Description *string `json:"description,omitempty"`
	Items *[]any `json:"items,omitempty"`
	Level2 *map[string]any `json:"level2,omitempty"`
	Level3 *map[string]any `json:"level3,omitempty"`
	ShippingAddress map[string]any `json:"shippingAddress"`
	Trace *map[string]any `json:"trace,omitempty"`
}

// InitCreateData is the typed request payload for Init.CreateTyped.
type InitCreateData struct {
	AccountId string `json:"account_id"`
	Customer *map[string]any `json:"customer,omitempty"`
	Description *string `json:"description,omitempty"`
	Items *[]any `json:"items,omitempty"`
	Level2 *map[string]any `json:"level2,omitempty"`
	Level3 *map[string]any `json:"level3,omitempty"`
	ShippingAddress map[string]any `json:"shippingAddress"`
	Trace *map[string]any `json:"trace,omitempty"`
}

// ListApiKeyScopesEntry is the typed data model for the list_api_key_scopes_entry entity.
type ListApiKeyScopesEntry struct {
	Category *string `json:"category,omitempty"`
	Description *string `json:"description,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	Level *int `json:"level,omitempty"`
	Scope *string `json:"scope,omitempty"`
}

// ListApiKeyScopesEntryListMatch is the typed request payload for ListApiKeyScopesEntry.ListTyped.
type ListApiKeyScopesEntryListMatch struct {
	Category *string `json:"category,omitempty"`
	Description *string `json:"description,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	Level *int `json:"level,omitempty"`
	Scope *string `json:"scope,omitempty"`
}

// PaymentIframe is the typed data model for the payment_iframe entity.
type PaymentIframe struct {
	Id *string `json:"id,omitempty"`
}

// PaymentIframeRemoveMatch is the typed request payload for PaymentIframe.RemoveTyped.
type PaymentIframeRemoveMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// ThreeDSecureAuth is the typed data model for the three_d_secure_auth entity.
type ThreeDSecureAuth struct {
	Browser map[string]any `json:"browser"`
	Card map[string]any `json:"card"`
	Customer *map[string]any `json:"customer,omitempty"`
	Form *any `json:"form,omitempty"`
	Purchase map[string]any `json:"purchase"`
	ResponseCode *string `json:"responseCode,omitempty"`
	ResponseMessage *string `json:"responseMessage,omitempty"`
	Shipping map[string]any `json:"shipping"`
	ThreeDSecureChallengeIndicator *string `json:"threeDSecureChallengeIndicator,omitempty"`
	Trace *map[string]any `json:"trace,omitempty"`
	TransactionID *string `json:"transactionID,omitempty"`
}

// ThreeDSecureAuthCreateData is the typed request payload for ThreeDSecureAuth.CreateTyped.
type ThreeDSecureAuthCreateData struct {
	F3DId string `json:"3_d_id"`
	AccountId string `json:"account_id"`
	Browser map[string]any `json:"browser"`
	Card map[string]any `json:"card"`
	Customer *map[string]any `json:"customer,omitempty"`
	Form *any `json:"form,omitempty"`
	Purchase map[string]any `json:"purchase"`
	ResponseCode *string `json:"responseCode,omitempty"`
	ResponseMessage *string `json:"responseMessage,omitempty"`
	Shipping map[string]any `json:"shipping"`
	ThreeDSecureChallengeIndicator *string `json:"threeDSecureChallengeIndicator,omitempty"`
	Trace *map[string]any `json:"trace,omitempty"`
	TransactionID *string `json:"transactionID,omitempty"`
}

// ThreeDSecureBrowserInit is the typed data model for the three_d_secure_browser_init entity.
type ThreeDSecureBrowserInit struct {
	AcsResultUrl *string `json:"acsResultUrl,omitempty"`
	AcsUrl *string `json:"acsUrl,omitempty"`
	Cvv *string `json:"cvv,omitempty"`
	Expiry string `json:"expiry"`
	Pan string `json:"pan"`
	PaymentDetailsReference *string `json:"paymentDetailsReference,omitempty"`
	ServerTransactionID *string `json:"serverTransactionID,omitempty"`
	Status *string `json:"status,omitempty"`
	ThreeDSecureData *string `json:"threeDSecureData,omitempty"`
	ThreeDSecureId *string `json:"threeDSecureId,omitempty"`
}

// ThreeDSecureBrowserInitCreateData is the typed request payload for ThreeDSecureBrowserInit.CreateTyped.
type ThreeDSecureBrowserInitCreateData struct {
	AccountId string `json:"account_id"`
	AcsResultUrl *string `json:"acsResultUrl,omitempty"`
	AcsUrl *string `json:"acsUrl,omitempty"`
	Cvv *string `json:"cvv,omitempty"`
	Expiry string `json:"expiry"`
	Pan string `json:"pan"`
	PaymentDetailsReference *string `json:"paymentDetailsReference,omitempty"`
	ServerTransactionID *string `json:"serverTransactionID,omitempty"`
	Status *string `json:"status,omitempty"`
	ThreeDSecureData *string `json:"threeDSecureData,omitempty"`
	ThreeDSecureId *string `json:"threeDSecureId,omitempty"`
}

// ThreeDSecureStatus is the typed data model for the three_d_secure_status entity.
type ThreeDSecureStatus struct {
	Error *map[string]any `json:"error,omitempty"`
	Info *map[string]any `json:"info,omitempty"`
	ServerTransactionID *string `json:"serverTransactionID,omitempty"`
	Status *string `json:"status,omitempty"`
	ThreeDSecure *map[string]any `json:"threeDSecure,omitempty"`
	ThreeDSecureId *string `json:"threeDSecureId,omitempty"`
}

// ThreeDSecureStatusLoadMatch is the typed request payload for ThreeDSecureStatus.LoadTyped.
type ThreeDSecureStatusLoadMatch struct {
	F3DId string `json:"3_d_id"`
	AccountId string `json:"account_id"`
}

// TransactionDetail is the typed data model for the transaction_detail entity.
type TransactionDetail struct {
	Amounts map[string]any `json:"amounts"`
	Auth map[string]any `json:"auth"`
	Card *map[string]any `json:"card,omitempty"`
	Customer *map[string]any `json:"customer,omitempty"`
	Description *string `json:"description,omitempty"`
	Id *string `json:"id,omitempty"`
	Items *[]any `json:"items,omitempty"`
	Level2 *map[string]any `json:"level2,omitempty"`
	Level3 *map[string]any `json:"level3,omitempty"`
	Overrides *map[string]any `json:"overrides,omitempty"`
	ShippingAddress map[string]any `json:"shippingAddress"`
	Status string `json:"status"`
	Timestamp *string `json:"timestamp,omitempty"`
	Trace *map[string]any `json:"trace,omitempty"`
}

// TransactionDetailLoadMatch is the typed request payload for TransactionDetail.LoadTyped.
type TransactionDetailLoadMatch struct {
	AccountId string `json:"account_id"`
	TransactionId string `json:"transaction_id"`
}

// TransactionDetailUpdateData is the typed request payload for TransactionDetail.UpdateTyped.
type TransactionDetailUpdateData struct {
	AccountId string `json:"account_id"`
	TransactionId string `json:"transaction_id"`
	Amounts *map[string]any `json:"amounts,omitempty"`
	Auth *map[string]any `json:"auth,omitempty"`
	Card *map[string]any `json:"card,omitempty"`
	Customer *map[string]any `json:"customer,omitempty"`
	Description *string `json:"description,omitempty"`
	Id *string `json:"id,omitempty"`
	Items *[]any `json:"items,omitempty"`
	Level2 *map[string]any `json:"level2,omitempty"`
	Level3 *map[string]any `json:"level3,omitempty"`
	Overrides *map[string]any `json:"overrides,omitempty"`
	ShippingAddress *map[string]any `json:"shippingAddress,omitempty"`
	Status *string `json:"status,omitempty"`
	Timestamp *string `json:"timestamp,omitempty"`
	Trace *map[string]any `json:"trace,omitempty"`
}

// Webhook is the typed data model for the webhook entity.
type Webhook struct {
	Event string `json:"event"`
	Id *string `json:"id,omitempty"`
	Url string `json:"url"`
}

// WebhookLoadMatch is the typed request payload for Webhook.LoadTyped.
type WebhookLoadMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// WebhookListMatch is the typed request payload for Webhook.ListTyped.
type WebhookListMatch struct {
	AccountId string `json:"account_id"`
}

// WebhookCreateData is the typed request payload for Webhook.CreateTyped.
type WebhookCreateData struct {
	AccountId string `json:"account_id"`
	Event string `json:"event"`
	Id *string `json:"id,omitempty"`
	Url string `json:"url"`
}

// WebhookUpdateData is the typed request payload for Webhook.UpdateTyped.
type WebhookUpdateData struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
	Event *string `json:"event,omitempty"`
	Url *string `json:"url,omitempty"`
}

// WebhookRemoveMatch is the typed request payload for Webhook.RemoveTyped.
type WebhookRemoveMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// asMap turns a typed request/data struct into the map[string]any the
// runtime op pipeline consumes, honouring the json tags above.
func asMap(v any) map[string]any {
	out := map[string]any{}
	b, err := json.Marshal(v)
	if err != nil {
		return out
	}
	_ = json.Unmarshal(b, &out)
	return out
}

// entityData unwraps an entity to its data map.
//
// Operations resolve to the ENTITY, not the raw data (see AGENTS.md), and an
// entity's fields are UNEXPORTED — marshalling one directly yields `{}`, so
// every typed accessor would silently hand back a zero-valued struct. The
// typed boundary therefore takes the data hop first.
func entityData(v any) any {
	if ent, ok := v.(core.Entity); ok {
		return ent.Data()
	}
	return v
}

// typedFrom decodes a runtime value (an entity, or the map[string]any the op
// pipeline produced) into a typed model T via a JSON round-trip. On any error
// it returns the zero value of T; the op's own (value, error) tuple carries
// the real error.
func typedFrom[T any](v any) T {
	var out T
	v = entityData(v)
	if v == nil {
		return out
	}
	b, err := json.Marshal(v)
	if err != nil {
		return out
	}
	_ = json.Unmarshal(b, &out)
	return out
}

// typedSliceFrom decodes a runtime list value into a typed slice []T via a
// JSON round-trip, for list ops. `list` resolves to a slice of ENTITY
// instances, so each element takes the data hop.
func typedSliceFrom[T any](v any) []T {
	var out []T
	if v == nil {
		return out
	}
	if list, ok := v.([]any); ok {
		unwrapped := make([]any, 0, len(list))
		for _, item := range list {
			unwrapped = append(unwrapped, entityData(item))
		}
		v = unwrapped
	}
	b, err := json.Marshal(v)
	if err != nil {
		return out
	}
	_ = json.Unmarshal(b, &out)
	return out
}
