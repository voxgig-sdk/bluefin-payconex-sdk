package main

import (
	"context"
	"encoding/json"
	"fmt"
	"strings"

	"github.com/google/jsonschema-go/jsonschema"
	"github.com/modelcontextprotocol/go-sdk/mcp"
	sdk "github.com/voxgig-sdk/bluefin-payconex-sdk/go"
)

// ListArgs is what an agent sends to bluefin-payconex_list.
type ListArgs struct {
	Entity string         `json:"entity" jsonschema:"one of: account_updater_schedule_with_result | api_key | apple_pay_merchant_detail | dynamic_descriptor | iframe | list_api_key_scopes_entry | webhook"`
	Query  map[string]any `json:"query,omitempty" jsonschema:"optional filter map; omit it for the first page"`
}

// LoadArgs is what an agent sends to bluefin-payconex_load.
type LoadArgs struct {
	Entity string         `json:"entity" jsonschema:"one of: account_updater_subscription_with_result | account_updater_update | api_key | dynamic_descriptor | i_frame_instance | iframe | three_d_secure_status | transaction_detail | webhook"`
	Query  map[string]any `json:"query" jsonschema:"match map naming the record, such as {\"id\":1}"`
}

func registerTools(server *mcp.Server, client *sdk.BluefinPayconexSDK) {
	mcp.AddTool(server, &mcp.Tool{
		Name:        "bluefin-payconex_list",
		Description: "List records from BluefinPayconex. Args: entity, query (optional filter map; omit it for the first page). Returns the first page of records as JSON.",
		Annotations: &mcp.ToolAnnotations{ReadOnlyHint: true},
		InputSchema: entitySchema[ListArgs]("account_updater_schedule_with_result", "api_key", "apple_pay_merchant_detail", "dynamic_descriptor", "iframe", "list_api_key_scopes_entry", "webhook"),
	}, func(ctx context.Context, req *mcp.CallToolRequest, args ListArgs) (*mcp.CallToolResult, any, error) {
		return runOp(ctx, client, "list", args.Entity, args.Query)
	})
	mcp.AddTool(server, &mcp.Tool{
		Name:        "bluefin-payconex_load",
		Description: "Load one record from BluefinPayconex. Args: entity, query (match map naming the record, such as {\"id\":1}). Returns the record as JSON.",
		Annotations: &mcp.ToolAnnotations{ReadOnlyHint: true},
		InputSchema: entitySchema[LoadArgs]("account_updater_subscription_with_result", "account_updater_update", "api_key", "dynamic_descriptor", "i_frame_instance", "iframe", "three_d_secure_status", "transaction_detail", "webhook"),
	}, func(ctx context.Context, req *mcp.CallToolRequest, args LoadArgs) (*mcp.CallToolResult, any, error) {
		return runOp(ctx, client, "load", args.Entity, args.Query)
	})
}

// entitySchema is the schema inferred from In, its entity limited to the
// entities the tool serves.
func entitySchema[In any](names ...string) *jsonschema.Schema {
	schema, err := jsonschema.For[In](nil)
	if err != nil {
		panic(err)
	}
	enum := make([]any, len(names))
	for i, name := range names {
		enum[i] = name
	}
	schema.Properties["entity"].Enum = enum
	return schema
}

func runOp(_ context.Context, client *sdk.BluefinPayconexSDK, op string, entity string, input map[string]any) (*mcp.CallToolResult, any, error) {
	ent, err := entityFor(client, entity)
	if err != nil {
		return toolError(err.Error())
	}

	var result any
	switch op {
	case "list":
		result, err = ent.List(input, nil)
	case "load":
		result, err = ent.Load(input, nil)
	case "create":
		result, err = ent.Create(input, nil)
	case "update":
		result, err = ent.Update(input, nil)
	case "patch":
		result, err = ent.Patch(input, nil)
	case "remove":
		result, err = ent.Remove(input, nil)
	default:
		return toolError(fmt.Sprintf("unknown op %q", op))
	}
	if err != nil {
		return toolError(err.Error())
	}

	// SDK returns *Entity wrappers; unwrap each via .Data() to get a
	// plain map[string]any (or []any of maps for list) suitable for
	// JSON marshalling.
	data := extractData(result)
	body, err := json.MarshalIndent(data, "", "  ")
	if err != nil {
		return toolError(fmt.Sprintf("marshal: %v", err))
	}
	return &mcp.CallToolResult{
		Content: []mcp.Content{
			&mcp.TextContent{Text: string(body)},
		},
	}, data, nil
}

// entityFor dispatches on the lowercase entity name. The generator
// emits one `case "<name>":` per entity defined in the SDK model.
func entityFor(client *sdk.BluefinPayconexSDK, name string) (sdk.BluefinPayconexEntity, error) {
	switch strings.ToLower(name) {
	case "account_updater":
		return client.AccountUpdater(nil), nil
	case "account_updater_schedule":
		return client.AccountUpdaterSchedule(nil), nil
	case "account_updater_schedule_with_result":
		return client.AccountUpdaterScheduleWithResult(nil), nil
	case "account_updater_subscription_with_result":
		return client.AccountUpdaterSubscriptionWithResult(nil), nil
	case "account_updater_update":
		return client.AccountUpdaterUpdate(nil), nil
	case "api_key":
		return client.ApiKey(nil), nil
	case "apple_pay_merchant_detail":
		return client.ApplePayMerchantDetail(nil), nil
	case "apple_pay_session":
		return client.ApplePaySession(nil), nil
	case "dynamic_descriptor":
		return client.DynamicDescriptor(nil), nil
	case "i_frame_create_instance":
		return client.IFrameCreateInstance(nil), nil
	case "i_frame_instance":
		return client.IFrameInstance(nil), nil
	case "iframe":
		return client.Iframe(nil), nil
	case "init":
		return client.Init(nil), nil
	case "list_api_key_scopes_entry":
		return client.ListApiKeyScopesEntry(nil), nil
	case "payment_iframe":
		return client.PaymentIframe(nil), nil
	case "three_d_secure_auth":
		return client.ThreeDSecureAuth(nil), nil
	case "three_d_secure_browser_init":
		return client.ThreeDSecureBrowserInit(nil), nil
	case "three_d_secure_status":
		return client.ThreeDSecureStatus(nil), nil
	case "transaction_detail":
		return client.TransactionDetail(nil), nil
	case "webhook":
		return client.Webhook(nil), nil
	}
	return nil, fmt.Errorf("unknown entity %q", name)
}

func extractData(x any) any {
	switch v := x.(type) {
	case sdk.Entity:
		return extractData(v.Data())
	case []any:
		out := make([]any, len(v))
		for i, e := range v {
			out[i] = extractData(e)
		}
		return out
	case map[string]any:
		out := make(map[string]any, len(v))
		for k, vv := range v {
			out[k] = extractData(vv)
		}
		return out
	}
	return x
}

func toolError(msg string) (*mcp.CallToolResult, any, error) {
	return &mcp.CallToolResult{
		IsError: true,
		Content: []mcp.Content{
			&mcp.TextContent{Text: msg},
		},
	}, nil, nil
}

// hint is an MCP annotation that defaults to true unless stated.
func hint(b bool) *bool {
	return &b
}
