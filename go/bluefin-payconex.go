// Package voxgigbluefinpayconexsdk: Unofficial generated Go SDK for the PayConex 4 public API. Not affiliated with or endorsed by the upstream API provider.
package voxgigbluefinpayconexsdk

import (
	"github.com/voxgig-sdk/bluefin-payconex-sdk/go/core"
	"github.com/voxgig-sdk/bluefin-payconex-sdk/go/entity"
	"github.com/voxgig-sdk/bluefin-payconex-sdk/go/feature"
	_ "github.com/voxgig-sdk/bluefin-payconex-sdk/go/utility"
)

// Type aliases preserve external API.
type BluefinPayconexSDK = core.BluefinPayconexSDK
type Context = core.Context
type Utility = core.Utility
type Feature = core.Feature
type Entity = core.Entity
type BluefinPayconexEntityBase = core.BluefinPayconexEntityBase

// Deprecated: use BluefinPayconexEntityBase.
type BluefinPayconexEntity = core.BluefinPayconexEntityBase

type StreamItem = core.StreamItem
type FetcherFunc = core.FetcherFunc
type Spec = core.Spec
type Result = core.Result
type Response = core.Response
type Operation = core.Operation
type Control = core.Control
type BluefinPayconexError = core.BluefinPayconexError
type BinarySource = core.BinarySource
type ParamDef = core.ParamDef

// BaseFeature from feature package.
type BaseFeature = feature.BaseFeature

func init() {
	core.NewBaseFeatureFunc = func() core.Feature {
		return feature.NewBaseFeature()
	}
	core.NewAuditFeatureFunc = func() core.Feature {
		return feature.NewAuditFeature()
	}
	core.NewClienttrackFeatureFunc = func() core.Feature {
		return feature.NewClienttrackFeature()
	}
	core.NewDebugFeatureFunc = func() core.Feature {
		return feature.NewDebugFeature()
	}
	core.NewHmacFeatureFunc = func() core.Feature {
		return feature.NewHmacFeature()
	}
	core.NewIdempotencyFeatureFunc = func() core.Feature {
		return feature.NewIdempotencyFeature()
	}
	core.NewLogFeatureFunc = func() core.Feature {
		return feature.NewLogFeature()
	}
	core.NewMetricsFeatureFunc = func() core.Feature {
		return feature.NewMetricsFeature()
	}
	core.NewPagingFeatureFunc = func() core.Feature {
		return feature.NewPagingFeature()
	}
	core.NewRatelimitFeatureFunc = func() core.Feature {
		return feature.NewRatelimitFeature()
	}
	core.NewRetryFeatureFunc = func() core.Feature {
		return feature.NewRetryFeature()
	}
	core.NewTelemetryFeatureFunc = func() core.Feature {
		return feature.NewTelemetryFeature()
	}
	core.NewTestFeatureFunc = func() core.Feature {
		return feature.NewTestFeature()
	}
	core.NewTimeoutFeatureFunc = func() core.Feature {
		return feature.NewTimeoutFeature()
	}
	core.NewAccountEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewAccountEntity(client, entopts)
	}
	core.NewAccountUpdaterScheduleWithResultEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewAccountUpdaterScheduleWithResultEntity(client, entopts)
	}
	core.NewAccountUpdaterSubscriptionWithResultEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewAccountUpdaterSubscriptionWithResultEntity(client, entopts)
	}
	core.NewAccountUpdaterUpdateEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewAccountUpdaterUpdateEntity(client, entopts)
	}
	core.NewApiKeyEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewApiKeyEntity(client, entopts)
	}
	core.NewApiKeyScopeEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewApiKeyScopeEntity(client, entopts)
	}
	core.NewApplePayMerchantDetailEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewApplePayMerchantDetailEntity(client, entopts)
	}
	core.NewApplePaySessionEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewApplePaySessionEntity(client, entopts)
	}
	core.NewDynamicDescriptorEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewDynamicDescriptorEntity(client, entopts)
	}
	core.NewIframeEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewIframeEntity(client, entopts)
	}
	core.NewIframeInstanceEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewIframeInstanceEntity(client, entopts)
	}
	core.NewN3DEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewN3DEntity(client, entopts)
	}
	core.NewRecordEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewRecordEntity(client, entopts)
	}
	core.NewSubscriptionEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewSubscriptionEntity(client, entopts)
	}
	core.NewThreeDSecureBrowserAuthenticateEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewThreeDSecureBrowserAuthenticateEntity(client, entopts)
	}
	core.NewThreeDSecureBrowserInitEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewThreeDSecureBrowserInitEntity(client, entopts)
	}
	core.NewTransactionDetailEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewTransactionDetailEntity(client, entopts)
	}
	core.NewTransactionMetaEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewTransactionMetaEntity(client, entopts)
	}
	core.NewWebhookEntityFunc = func(client *core.BluefinPayconexSDK, entopts map[string]any) core.BluefinPayconexEntityBase {
		return entity.NewWebhookEntity(client, entopts)
	}
}

// Constructor re-exports.
var NewBluefinPayconexSDK = core.NewBluefinPayconexSDK
var TestSDK = core.TestSDK
var NewContext = core.NewContext
var NewSpec = core.NewSpec
var NewResult = core.NewResult
var NewResponse = core.NewResponse
var NewOperation = core.NewOperation
var MakeConfig = core.MakeConfig
var SharedConfig = core.SharedConfig

// Builds the file sources a binary field or a raw body takes.
var Binary = core.BinaryMaker{}

// No-arg convenience constructors. Go has no default-argument syntax,
// so these aliases let callers write `sdk.New()` / `sdk.Test()`
// instead of `sdk.NewBluefinPayconexSDK(nil)` / `sdk.TestSDK(nil, nil)`
// for the common no-options case.
func New() (*BluefinPayconexSDK, error) { return NewBluefinPayconexSDK(nil) }
func Test() *BluefinPayconexSDK          { return TestSDK(nil, nil) }
var NewBaseFeature = feature.NewBaseFeature
var NewAuditFeature = feature.NewAuditFeature
var NewClienttrackFeature = feature.NewClienttrackFeature
var NewDebugFeature = feature.NewDebugFeature
var NewHmacFeature = feature.NewHmacFeature
var NewIdempotencyFeature = feature.NewIdempotencyFeature
var NewLogFeature = feature.NewLogFeature
var NewMetricsFeature = feature.NewMetricsFeature
var NewPagingFeature = feature.NewPagingFeature
var NewRatelimitFeature = feature.NewRatelimitFeature
var NewRetryFeature = feature.NewRetryFeature
var NewTelemetryFeature = feature.NewTelemetryFeature
var NewTestFeature = feature.NewTestFeature
var NewTimeoutFeature = feature.NewTimeoutFeature
