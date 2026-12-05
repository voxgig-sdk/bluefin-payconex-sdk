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
	Entity string         `json:"entity" jsonschema:"one of: account_updater_schedule_with_result | account_updater_update | api_key | api_key_scope | dynamic_descriptor | iframe | webhook"`
	Query  map[string]any `json:"query,omitempty" jsonschema:"filter map; account_updater_schedule_with_result, account_updater_update, api_key, dynamic_descriptor, iframe and webhook need one naming the parent, and for the others omit it for the first page"`
}

// LoadArgs is what an agent sends to bluefin-payconex_load.
type LoadArgs struct {
	Entity string         `json:"entity" jsonschema:"one of: api_key | apple_pay_merchant_detail | dynamic_descriptor | iframe | iframe_instance | subscription | transaction_detail | webhook"`
	Query  map[string]any `json:"query" jsonschema:"match map naming the record by its identifying fields"`
}

func registerTools(server *mcp.Server, client *sdk.BluefinPayconexSDK) {
	mcp.AddTool(server, &mcp.Tool{
		Name:        "bluefin-payconex_list",
		Description: "List records from BluefinPayconex. Args: entity, query (filter map; account_updater_schedule_with_result, account_updater_update, api_key, dynamic_descriptor, iframe and webhook need one naming the parent, and for the others omit it for the first page). Returns the first page of records under `items` as JSON.",
		Annotations: &mcp.ToolAnnotations{ReadOnlyHint: true},
		InputSchema: entitySchema[ListArgs]("account_updater_schedule_with_result", "account_updater_update", "api_key", "api_key_scope", "dynamic_descriptor", "iframe", "webhook"),
	}, func(ctx context.Context, req *mcp.CallToolRequest, args ListArgs) (*mcp.CallToolResult, any, error) {
		return runOp(ctx, client, "list", args.Entity, args.Query)
	})
	mcp.AddTool(server, &mcp.Tool{
		Name:        "bluefin-payconex_load",
		Description: "Load one record from BluefinPayconex. Args: entity, query (match map naming the record by its identifying fields). Returns the record as JSON.",
		Annotations: &mcp.ToolAnnotations{ReadOnlyHint: true},
		InputSchema: entitySchema[LoadArgs]("api_key", "apple_pay_merchant_detail", "dynamic_descriptor", "iframe", "iframe_instance", "subscription", "transaction_detail", "webhook"),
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
	// MCP requires structuredContent to be an object, so a list is wrapped.
	switch items := data.(type) {
	case []any:
		data = map[string]any{"items": items}
	case nil:
		if "list" == op {
			data = map[string]any{"items": []any{}}
		}
	}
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
func entityFor(client *sdk.BluefinPayconexSDK, name string) (sdk.BluefinPayconexEntityBase, error) {
	switch strings.ToLower(name) {
	case "account":
		return client.Account(nil), nil
	case "account_updater_schedule_with_result":
		return client.AccountUpdaterScheduleWithResult(nil), nil
	case "account_updater_subscription_with_result":
		return client.AccountUpdaterSubscriptionWithResult(nil), nil
	case "account_updater_update":
		return client.AccountUpdaterUpdate(nil), nil
	case "api_key":
		return client.ApiKey(nil), nil
	case "api_key_scope":
		return client.ApiKeyScope(nil), nil
	case "apple_pay_merchant_detail":
		return client.ApplePayMerchantDetail(nil), nil
	case "apple_pay_session":
		return client.ApplePaySession(nil), nil
	case "dynamic_descriptor":
		return client.DynamicDescriptor(nil), nil
	case "iframe":
		return client.Iframe(nil), nil
	case "iframe_instance":
		return client.IframeInstance(nil), nil
	case "n3_d":
		return client.N3D(nil), nil
	case "record":
		return client.Record(nil), nil
	case "subscription":
		return client.Subscription(nil), nil
	case "three_d_secure_browser_authenticate":
		return client.ThreeDSecureBrowserAuthenticate(nil), nil
	case "three_d_secure_browser_init":
		return client.ThreeDSecureBrowserInit(nil), nil
	case "transaction_detail":
		return client.TransactionDetail(nil), nil
	case "transaction_meta":
		return client.TransactionMeta(nil), nil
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
