package core

var UtilityRegistrar func(u *Utility)

var NewBaseFeatureFunc func() Feature

var NewAuditFeatureFunc func() Feature

var NewClienttrackFeatureFunc func() Feature

var NewDebugFeatureFunc func() Feature

var NewHmacFeatureFunc func() Feature

var NewIdempotencyFeatureFunc func() Feature

var NewLogFeatureFunc func() Feature

var NewMetricsFeatureFunc func() Feature

var NewPagingFeatureFunc func() Feature

var NewRatelimitFeatureFunc func() Feature

var NewRetryFeatureFunc func() Feature

var NewTelemetryFeatureFunc func() Feature

var NewTestFeatureFunc func() Feature

var NewTimeoutFeatureFunc func() Feature

var NewAccountEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewAccountUpdaterScheduleWithResultEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewAccountUpdaterSubscriptionWithResultEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewAccountUpdaterUpdateEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewApiKeyEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewApiKeyScopeEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewApplePayMerchantDetailEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewApplePaySessionEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewDynamicDescriptorEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewIframeEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewIframeInstanceEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewN3DEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewRecordEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewSubscriptionEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewThreeDSecureBrowserAuthenticateEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewThreeDSecureBrowserInitEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewTransactionDetailEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewTransactionMetaEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

var NewWebhookEntityFunc func(client *BluefinPayconexSDK, entopts map[string]any) BluefinPayconexEntityBase

