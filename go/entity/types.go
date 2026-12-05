// Typed models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
// @voxgig/apidef VALID_CANON). Do not edit by hand.
package entity

import (
	"encoding/json"

	"github.com/voxgig-sdk/bluefin-payconex-sdk/go/core"
)

// Account is the typed data model for the account entity.
type Account struct {
	Id *string `json:"id,omitempty"`
}

// AccountCreateData is the typed request payload for AccountEntity.CreateTyped.
type AccountCreateData struct {
	Id string `json:"id"`
	Cards *any `json:"cards,omitempty"`
	Enabled *any `json:"enabled,omitempty"`
	PeriodDate *any `json:"periodDate,omitempty"`
	PeriodId *any `json:"periodId,omitempty"`
	ResponseFormat *any `json:"responseFormat,omitempty"`
	Tokens *any `json:"tokens,omitempty"`
}

// AccountUpdaterScheduleWithResult is the typed data model for the account_updater_schedule_with_result entity.
type AccountUpdaterScheduleWithResult struct {
	CreatedAt string `json:"createdAt"`
	Enabled bool `json:"enabled"`
	Expiry *string `json:"expiry,omitempty"`
	Id string `json:"id"`
	MostRecentUpdate *map[string]any `json:"mostRecentUpdate,omitempty"`
	Token string `json:"token"`
	Type string `json:"type"`
	UpdatedAt string `json:"updatedAt"`
}

// AccountUpdaterScheduleWithResultListMatch is the typed request payload for AccountUpdaterScheduleWithResultEntity.ListTyped.
type AccountUpdaterScheduleWithResultListMatch struct {
	AccountId string `json:"account_id"`
	ScheduleId string `json:"schedule_id"`
}

// AccountUpdaterSubscriptionWithResult is the typed data model for the account_updater_subscription_with_result entity.
type AccountUpdaterSubscriptionWithResult struct {
	AccountUpdaterPanUpdates *[]any `json:"account_updater_pan_updates,omitempty"`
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

// AccountUpdaterSubscriptionWithResultCreateData is the typed request payload for AccountUpdaterSubscriptionWithResultEntity.CreateTyped.
type AccountUpdaterSubscriptionWithResultCreateData struct {
	AccountId string `json:"account_id"`
	SubscriptionId string `json:"subscription_id"`
	AccountUpdaterPanUpdates *[]any `json:"account_updater_pan_updates,omitempty"`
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

// AccountUpdaterUpdateListMatch is the typed request payload for AccountUpdaterUpdateEntity.ListTyped.
type AccountUpdaterUpdateListMatch struct {
	AccountId string `json:"account_id"`
	UpdateId string `json:"update_id"`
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

// ApiKeyLoadMatch is the typed request payload for ApiKeyEntity.LoadTyped.
type ApiKeyLoadMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// ApiKeyListMatch is the typed request payload for ApiKeyEntity.ListTyped.
type ApiKeyListMatch struct {
	AccountId string `json:"account_id"`
	Limit *int `json:"limit,omitempty"`
	Page *int `json:"page,omitempty"`
	Query *string `json:"query,omitempty"`
}

// ApiKeyCreateData is the typed request payload for ApiKeyEntity.CreateTyped.
type ApiKeyCreateData struct {
	AccountId string `json:"account_id"`
	Accounts *[]any `json:"accounts,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	ExpiresAt *string `json:"expiresAt,omitempty"`
	ExpiresIn *string `json:"expiresIn,omitempty"`
	Label string `json:"label"`
	Methods *[]any `json:"methods,omitempty"`
	Scopes []any `json:"scopes"`
}

// ApiKeyUpdateData is the typed request payload for ApiKeyEntity.UpdateTyped.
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
}

// ApiKeyRemoveMatch is the typed request payload for ApiKeyEntity.RemoveTyped.
type ApiKeyRemoveMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// ApiKeyScope is the typed data model for the api_key_scope entity.
type ApiKeyScope struct {
	Category *string `json:"category,omitempty"`
	Description *string `json:"description,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	Level *int `json:"level,omitempty"`
	Scope *string `json:"scope,omitempty"`
}

// ApiKeyScopeListMatch is the typed request payload for ApiKeyScopeEntity.ListTyped.
type ApiKeyScopeListMatch struct {
	Category *string `json:"category,omitempty"`
	Description *string `json:"description,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	Level *int `json:"level,omitempty"`
	Scope *string `json:"scope,omitempty"`
}

// ApplePayMerchantDetail is the typed data model for the apple_pay_merchant_detail entity.
type ApplePayMerchantDetail struct {
	Domains []any `json:"domains"`
	MerchantUrl string `json:"merchantUrl"`
	PartnerMerchantName *string `json:"partnerMerchantName,omitempty"`
	PayconexAccountId string `json:"payconexAccountId"`
}

// ApplePayMerchantDetailLoadMatch is the typed request payload for ApplePayMerchantDetailEntity.LoadTyped.
type ApplePayMerchantDetailLoadMatch struct {
	AccountId int `json:"account_id"`
}

// ApplePayMerchantDetailCreateData is the typed request payload for ApplePayMerchantDetailEntity.CreateTyped.
type ApplePayMerchantDetailCreateData struct {
	AccountId int `json:"account_id"`
	Domains []any `json:"domains"`
	MerchantUrl *string `json:"merchantUrl,omitempty"`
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

// ApplePaySessionCreateData is the typed request payload for ApplePaySessionEntity.CreateTyped.
type ApplePaySessionCreateData struct {
	AccountId int `json:"account_id"`
	DisplayName *string `json:"display_name,omitempty"`
	Referrer string `json:"referrer"`
}

// DynamicDescriptor is the typed data model for the dynamic_descriptor entity.
type DynamicDescriptor struct {
	City *string `json:"city,omitempty"`
	Descriptor *string `json:"descriptor,omitempty"`
	Id *string `json:"id,omitempty"`
	Name *string `json:"name,omitempty"`
	State *string `json:"state,omitempty"`
}

// DynamicDescriptorLoadMatch is the typed request payload for DynamicDescriptorEntity.LoadTyped.
type DynamicDescriptorLoadMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// DynamicDescriptorListMatch is the typed request payload for DynamicDescriptorEntity.ListTyped.
type DynamicDescriptorListMatch struct {
	AccountId string `json:"account_id"`
	Limit *int `json:"limit,omitempty"`
	Page *int `json:"page,omitempty"`
	Query *string `json:"query,omitempty"`
}

// DynamicDescriptorCreateData is the typed request payload for DynamicDescriptorEntity.CreateTyped.
type DynamicDescriptorCreateData struct {
	AccountId string `json:"account_id"`
	City string `json:"city"`
	Descriptor string `json:"descriptor"`
	Name string `json:"name"`
	State string `json:"state"`
}

// DynamicDescriptorUpdateData is the typed request payload for DynamicDescriptorEntity.UpdateTyped.
type DynamicDescriptorUpdateData struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
	City *string `json:"city,omitempty"`
	Descriptor *string `json:"descriptor,omitempty"`
	Name *string `json:"name,omitempty"`
	State *string `json:"state,omitempty"`
}

// DynamicDescriptorRemoveMatch is the typed request payload for DynamicDescriptorEntity.RemoveTyped.
type DynamicDescriptorRemoveMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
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

// IframeLoadMatch is the typed request payload for IframeEntity.LoadTyped.
type IframeLoadMatch struct {
	AccountId string `json:"account_id"`
	IframeId string `json:"iframe_id"`
}

// IframeListMatch is the typed request payload for IframeEntity.ListTyped.
type IframeListMatch struct {
	AccountId string `json:"account_id"`
}

// IframeCreateData is the typed request payload for IframeEntity.CreateTyped.
type IframeCreateData struct {
	AccountId string `json:"account_id"`
	AchSettings *map[string]any `json:"achSettings,omitempty"`
	AllowedParentDomains []any `json:"allowedParentDomains"`
	AllowedPaymentMethods []any `json:"allowedPaymentMethods"`
	CardSettings *map[string]any `json:"cardSettings,omitempty"`
	ClickToPaySettings *map[string]any `json:"clickToPaySettings,omitempty"`
	Currency *string `json:"currency,omitempty"`
	Label string `json:"label"`
	Language *string `json:"language,omitempty"`
	Timeout *float64 `json:"timeout,omitempty"`
}

// IframeUpdateData is the typed request payload for IframeEntity.UpdateTyped.
type IframeUpdateData struct {
	AccountId string `json:"account_id"`
	IframeId string `json:"iframe_id"`
	AchSettings *map[string]any `json:"achSettings,omitempty"`
	AllowedParentDomains *[]any `json:"allowedParentDomains,omitempty"`
	AllowedPaymentMethods *[]any `json:"allowedPaymentMethods,omitempty"`
	CardSettings *map[string]any `json:"cardSettings,omitempty"`
	ClickToPaySettings *map[string]any `json:"clickToPaySettings,omitempty"`
	Currency *string `json:"currency,omitempty"`
	Label *string `json:"label,omitempty"`
	Language *string `json:"language,omitempty"`
	Timeout *float64 `json:"timeout,omitempty"`
}

// IframeRemoveMatch is the typed request payload for IframeEntity.RemoveTyped.
type IframeRemoveMatch struct {
	AccountId string `json:"account_id"`
	IframeId string `json:"iframe_id"`
}

// IframeInstance is the typed data model for the iframe_instance entity.
type IframeInstance struct {
	Amount *string `json:"amount,omitempty"`
	Currency *string `json:"currency,omitempty"`
	Customer *map[string]any `json:"customer,omitempty"`
	Id *string `json:"id,omitempty"`
	InitializeTransaction *bool `json:"initializeTransaction,omitempty"`
	Label string `json:"label"`
	Language *string `json:"language,omitempty"`
	Reference *string `json:"reference,omitempty"`
	Timeout *float64 `json:"timeout,omitempty"`
	Tokens *[]any `json:"tokens,omitempty"`
}

// IframeInstanceLoadMatch is the typed request payload for IframeInstanceEntity.LoadTyped.
type IframeInstanceLoadMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
	PaymentIframeId string `json:"payment_iframe_id"`
}

// IframeInstanceCreateData is the typed request payload for IframeInstanceEntity.CreateTyped.
type IframeInstanceCreateData struct {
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

// N3D is the typed data model for the n3_d entity.
type N3D struct {
}

// N3DLoadMatch is the typed request payload for N3DEntity.LoadTyped.
type N3DLoadMatch struct {
	AccountId string `json:"account_id"`
	ResourceId string `json:"resource_id"`
}

// Record is the typed data model for the record entity.
type Record struct {
	Id *string `json:"id,omitempty"`
}

// RecordRemoveMatch is the typed request payload for RecordEntity.RemoveTyped.
type RecordRemoveMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
	SubscriptionId string `json:"subscription_id"`
}

// Subscription is the typed data model for the subscription entity.
type Subscription struct {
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

// SubscriptionLoadMatch is the typed request payload for SubscriptionEntity.LoadTyped.
type SubscriptionLoadMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// SubscriptionUpdateData is the typed request payload for SubscriptionEntity.UpdateTyped.
type SubscriptionUpdateData struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
	Enabled *bool `json:"enabled,omitempty"`
	PeriodDate *string `json:"periodDate,omitempty"`
	PeriodId *string `json:"periodId,omitempty"`
	ResponseFormat *string `json:"responseFormat,omitempty"`
}

// SubscriptionRemoveMatch is the typed request payload for SubscriptionEntity.RemoveTyped.
type SubscriptionRemoveMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// ThreeDSecureBrowserAuthenticate is the typed data model for the three_d_secure_browser_authenticate entity.
type ThreeDSecureBrowserAuthenticate struct {
	Browser *map[string]any `json:"browser,omitempty"`
	Card *map[string]any `json:"card,omitempty"`
	Challenge *map[string]any `json:"challenge,omitempty"`
	Customer *any `json:"customer,omitempty"`
	Purchase *map[string]any `json:"purchase,omitempty"`
	ServerTransactionID *string `json:"serverTransactionID,omitempty"`
	Shipping *map[string]any `json:"shipping,omitempty"`
	Status *string `json:"status,omitempty"`
	ThreeDSecureChallengeIndicator *string `json:"threeDSecureChallengeIndicator,omitempty"`
	ThreeDSecureId *string `json:"threeDSecureId,omitempty"`
	Trace *map[string]any `json:"trace,omitempty"`
}

// ThreeDSecureBrowserAuthenticateCreateData is the typed request payload for ThreeDSecureBrowserAuthenticateEntity.CreateTyped.
type ThreeDSecureBrowserAuthenticateCreateData struct {
	AccountId string `json:"account_id"`
	ResourceId string `json:"resource_id"`
	Browser *map[string]any `json:"browser,omitempty"`
	Card *map[string]any `json:"card,omitempty"`
	Customer *any `json:"customer,omitempty"`
	Purchase *map[string]any `json:"purchase,omitempty"`
	Shipping *map[string]any `json:"shipping,omitempty"`
	ThreeDSecureChallengeIndicator *string `json:"threeDSecureChallengeIndicator,omitempty"`
	Trace *map[string]any `json:"trace,omitempty"`
}

// ThreeDSecureBrowserInit is the typed data model for the three_d_secure_browser_init entity.
type ThreeDSecureBrowserInit struct {
	AcsResultUrl *any `json:"acsResultUrl,omitempty"`
	AcsUrl *any `json:"acsUrl,omitempty"`
	Cvv *string `json:"cvv,omitempty"`
	Expiry string `json:"expiry"`
	Pan string `json:"pan"`
	PaymentDetailsReference *string `json:"paymentDetailsReference,omitempty"`
	ServerTransactionID *string `json:"serverTransactionID,omitempty"`
	Status *string `json:"status,omitempty"`
	ThreeDSecureData *string `json:"threeDSecureData,omitempty"`
	ThreeDSecureId *string `json:"threeDSecureId,omitempty"`
}

// ThreeDSecureBrowserInitCreateData is the typed request payload for ThreeDSecureBrowserInitEntity.CreateTyped.
type ThreeDSecureBrowserInitCreateData struct {
	AccountId string `json:"account_id"`
	Cvv *string `json:"cvv,omitempty"`
	Expiry string `json:"expiry"`
	Pan string `json:"pan"`
}

// TransactionDetail is the typed data model for the transaction_detail entity.
type TransactionDetail struct {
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
	Status string `json:"status"`
	Timestamp *string `json:"timestamp,omitempty"`
	Trace *map[string]any `json:"trace,omitempty"`
}

// TransactionDetailLoadMatch is the typed request payload for TransactionDetailEntity.LoadTyped.
type TransactionDetailLoadMatch struct {
	AccountId string `json:"account_id"`
	TransactionId string `json:"transaction_id"`
}

// TransactionDetailUpdateData is the typed request payload for TransactionDetailEntity.UpdateTyped.
type TransactionDetailUpdateData struct {
	AccountId string `json:"account_id"`
	TransactionId string `json:"transaction_id"`
	Customer *map[string]any `json:"customer,omitempty"`
	Description *string `json:"description,omitempty"`
	Items *[]any `json:"items,omitempty"`
	Level3 *map[string]any `json:"level3,omitempty"`
	Overrides *map[string]any `json:"overrides,omitempty"`
	ShippingAddress *map[string]any `json:"shippingAddress,omitempty"`
}

// TransactionMeta is the typed data model for the transaction_meta entity.
type TransactionMeta struct {
	Customer *map[string]any `json:"customer,omitempty"`
	Description *string `json:"description,omitempty"`
	Items *[]any `json:"items,omitempty"`
	Level2 *map[string]any `json:"level2,omitempty"`
	Level3 *map[string]any `json:"level3,omitempty"`
	ShippingAddress *map[string]any `json:"shippingAddress,omitempty"`
	Trace *map[string]any `json:"trace,omitempty"`
}

// TransactionMetaCreateData is the typed request payload for TransactionMetaEntity.CreateTyped.
type TransactionMetaCreateData struct {
	AccountId string `json:"account_id"`
	Customer *map[string]any `json:"customer,omitempty"`
	Description *string `json:"description,omitempty"`
	Items *[]any `json:"items,omitempty"`
	Level2 *map[string]any `json:"level2,omitempty"`
	Level3 *map[string]any `json:"level3,omitempty"`
	ShippingAddress *map[string]any `json:"shippingAddress,omitempty"`
	Trace *map[string]any `json:"trace,omitempty"`
}

// Webhook is the typed data model for the webhook entity.
type Webhook struct {
	Event string `json:"event"`
	Id *string `json:"id,omitempty"`
	Url string `json:"url"`
}

// WebhookLoadMatch is the typed request payload for WebhookEntity.LoadTyped.
type WebhookLoadMatch struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
}

// WebhookListMatch is the typed request payload for WebhookEntity.ListTyped.
type WebhookListMatch struct {
	AccountId string `json:"account_id"`
}

// WebhookCreateData is the typed request payload for WebhookEntity.CreateTyped.
type WebhookCreateData struct {
	AccountId string `json:"account_id"`
	Event string `json:"event"`
	Url string `json:"url"`
}

// WebhookUpdateData is the typed request payload for WebhookEntity.UpdateTyped.
type WebhookUpdateData struct {
	AccountId string `json:"account_id"`
	Id string `json:"id"`
	Event *string `json:"event,omitempty"`
	Url *string `json:"url,omitempty"`
}

// WebhookRemoveMatch is the typed request payload for WebhookEntity.RemoveTyped.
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
// Operations resolve to the ENTITY, not the raw data, and an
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
