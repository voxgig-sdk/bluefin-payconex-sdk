package core

import (
	"sync"
)

// MakeConfig builds a fresh, fully materialised config map. Every call
// rebuilds the whole structure, so prefer SharedConfig unless you need a
// private copy you intend to mutate.
func MakeConfig() map[string]any {
	return map[string]any{
		"main": map[string]any{
			"name": "BluefinPayconex",
		},
		"feature": map[string]any{
			"test": map[string]any{
				"options": map[string]any{
					"active": false,
				},
			},
		},
		"options": map[string]any{
			"base": "https://api.payconex.net/",
			"auth": map[string]any{
				"prefix": "Basic",
			},
			"headers": map[string]any{
				"content-type": "application/json",
			},
			"entity": map[string]any{
				"account_updater": map[string]any{},
				"account_updater_schedule": map[string]any{},
				"account_updater_schedule_with_result": map[string]any{},
				"account_updater_subscription_with_result": map[string]any{},
				"account_updater_update": map[string]any{},
				"api_key": map[string]any{},
				"apple_pay_merchant_detail": map[string]any{},
				"apple_pay_session": map[string]any{},
				"dynamic_descriptor": map[string]any{},
				"i_frame_create_instance": map[string]any{},
				"i_frame_instance": map[string]any{},
				"iframe": map[string]any{},
				"init": map[string]any{},
				"list_api_key_scopes_entry": map[string]any{},
				"payment_iframe": map[string]any{},
				"three_d_secure_auth": map[string]any{},
				"three_d_secure_browser_init": map[string]any{},
				"three_d_secure_status": map[string]any{},
				"transaction_detail": map[string]any{},
				"webhook": map[string]any{},
			},
		},
		"entity": map[string]any{
			"account_updater": map[string]any{
				"fields": []any{},
				"name": "account_updater",
				"op": map[string]any{
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "record_id",
											"orig": "record_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "subscription_id",
											"orig": "subscription_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{subscription_id}",
									"records",
									"{record_id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"recordId": "record_id",
										"subscriptionId": "subscription_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"record_id",
										"subscription_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "subscription_id",
											"orig": "subscription_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{subscription_id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"subscription_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
							"subscription",
						},
						[]any{
							"account",
							"subscription",
							"record",
						},
					},
				},
			},
			"account_updater_schedule": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "enabled",
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"name": "periodDate",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "periodId",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "responseFormat",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "tokens",
						"req": true,
						"type": "`$ARRAY`",
						"union": map[string]any{
							"branches": 2,
							"count": 1,
							"depth": 3,
						},
					},
				},
				"name": "account_updater_schedule",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/account-updater/payconex/subscribe",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"payconex",
									"subscribe",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
					},
				},
			},
			"account_updater_schedule_with_result": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "cards",
						"req": true,
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "createdAt",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "enabled",
						"op": map[string]any{
							"list": map[string]any{
								"req": true,
								"type": "`$BOOLEAN`",
							},
						},
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"name": "expiry",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "mostRecentUpdate",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "periodDate",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "periodId",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "responseFormat",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "token",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "tokens",
						"req": true,
						"type": "`$ARRAY`",
						"union": map[string]any{
							"branches": 2,
							"count": 1,
							"depth": 3,
						},
					},
					map[string]any{
						"name": "type",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "updatedAt",
						"req": true,
						"type": "`$STRING`",
					},
				},
				"name": "account_updater_schedule_with_result",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"pan",
									"subscribe",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"shieldconex",
									"subscribe",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "css_42ffe2fd59e74d719970f1c966430323",
											"kind": "param",
											"name": "schedule_id",
											"orig": "schedule_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"schedules",
									"{schedule_id}",
									"results",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"scheduleId": "schedule_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"schedule_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
						[]any{
							"account",
							"schedule",
						},
					},
				},
			},
			"account_updater_subscription_with_result": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "createdAt",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "enabled",
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"name": "id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "periodDate",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "periodId",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "records",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "responseFormat",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "templateRef",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "updatedAt",
						"type": "`$STRING`",
					},
				},
				"name": "account_updater_subscription_with_result",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "css_42ffe2fd59e74d719970f1c966430323",
											"kind": "param",
											"name": "subscription_id",
											"orig": "subscription_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{subscription_id}",
									"pan",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"subscription_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "css_42ffe2fd59e74d719970f1c966430323",
											"kind": "param",
											"name": "subscription_id",
											"orig": "subscription_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{subscription_id}",
									"payconex",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"subscription_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "css_42ffe2fd59e74d719970f1c966430323",
											"kind": "param",
											"name": "subscription_id",
											"orig": "subscription_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{subscription_id}",
									"shieldconex",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"subscription_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "css_42ffe2fd59e74d719970f1c966430323",
											"kind": "param",
											"name": "subscription_id",
											"orig": "subscription_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{subscription_id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"subscription_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "css_42ffe2fd59e74d719970f1c966430323",
											"kind": "param",
											"name": "subscription_id",
											"orig": "subscription_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{subscription_id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"subscription_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
							"subscription",
						},
					},
				},
			},
			"account_updater_update": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "accountUpdaterScheduleRecordId",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "format",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "newExpiry",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "newToken",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "oldExpiry",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "oldToken",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "recurringSchedules",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "status",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "updateId",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "updatedAt",
						"type": "`$STRING`",
					},
				},
				"name": "account_updater_update",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "id",
											"orig": "update_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{account}/account-updater/updates/{updateId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"updates",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"updateId": "id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
					},
				},
			},
			"api_key": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "accounts",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "enabled",
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"name": "expiresAt",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "expiresIn",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "label",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "methods",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "scopes",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$ARRAY`",
							},
						},
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "secret",
						"type": "`$STRING`",
					},
				},
				"name": "api_key",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/api-keys",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"api-keys",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 180000027666,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
									"query": []any{
										map[string]any{
											"example": 25,
											"kind": "query",
											"name": "limit",
											"orig": "limit",
											"type": "`$INTEGER`",
										},
										map[string]any{
											"example": 5,
											"kind": "query",
											"name": "page",
											"orig": "page",
											"type": "`$INTEGER`",
										},
										map[string]any{
											"example": "words to search",
											"kind": "query",
											"name": "query",
											"orig": "query",
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/api-keys",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"api-keys",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"limit",
										"page",
										"query",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 180000027666,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "api_d193148ac2624de7b43a191682a8822f",
											"kind": "param",
											"name": "id",
											"orig": "resource_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"api-keys",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 180000027666,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "api_d193148ac2624de7b43a191682a8822f",
											"kind": "param",
											"name": "id",
											"orig": "resource_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"api-keys",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 180000027666,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "api_d193148ac2624de7b43a191682a8822f",
											"kind": "param",
											"name": "id",
											"orig": "resource_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"api-keys",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
					},
				},
			},
			"apple_pay_merchant_detail": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "domains",
						"req": true,
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "merchantUrl",
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$STRING`",
							},
						},
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "partnerMerchantName",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "payconexAccountId",
						"req": true,
						"type": "`$STRING`",
					},
				},
				"name": "apple_pay_merchant_detail",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$INTEGER`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/applePay/enrollment",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"applePay",
									"enrollment",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$INTEGER`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/applePay/enrollment",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"applePay",
									"enrollment",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
					},
				},
			},
			"apple_pay_session": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "displayName",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "display_name",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "domainName",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "epochTimestamp",
						"type": "`$INTEGER`",
					},
					map[string]any{
						"name": "expiresAt",
						"type": "`$INTEGER`",
					},
					map[string]any{
						"name": "merchantIdentifier",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "merchantSessionIdentifier",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "nonce",
						"type": "`$INTEGER`",
					},
					map[string]any{
						"name": "operationalAnalyticsIdentifier",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "referrer",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "retries",
						"type": "`$INTEGER`",
					},
					map[string]any{
						"name": "signature",
						"type": "`$STRING`",
					},
				},
				"name": "apple_pay_session",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$INTEGER`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/applePay/session",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"applePay",
									"session",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
					},
				},
			},
			"dynamic_descriptor": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "city",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "descriptor",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "name",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "state",
						"type": "`$STRING`",
					},
				},
				"name": "dynamic_descriptor",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 180000027666,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/dynamic_descriptors",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"dynamic_descriptors",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 180000027666,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
									"query": []any{
										map[string]any{
											"example": 25,
											"kind": "query",
											"name": "limit",
											"orig": "limit",
											"type": "`$INTEGER`",
										},
										map[string]any{
											"example": 5,
											"kind": "query",
											"name": "page",
											"orig": "page",
											"type": "`$INTEGER`",
										},
										map[string]any{
											"example": "words to search",
											"kind": "query",
											"name": "query",
											"orig": "query",
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/dynamic_descriptors",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"dynamic_descriptors",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"limit",
										"page",
										"query",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 180000027666,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "ddesc_1669911404412ae74cd5eef8f463495d6b",
											"kind": "param",
											"name": "id",
											"orig": "id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"dynamic_descriptors",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 180000027666,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "ddesc_1669911404412ae74cd5eef8f463495d6b",
											"kind": "param",
											"name": "id",
											"orig": "id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"dynamic_descriptors",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 180000027666,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "ddesc_1669911404412ae74cd5eef8f463495d6b",
											"kind": "param",
											"name": "id",
											"orig": "id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"dynamic_descriptors",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
					},
				},
			},
			"i_frame_create_instance": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "amount",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "currency",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "customer",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "initializeTransaction",
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"name": "label",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "language",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "reference",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "timeout",
						"type": "`$NUMBER`",
					},
					map[string]any{
						"name": "tokens",
						"type": "`$ARRAY`",
					},
				},
				"name": "i_frame_create_instance",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
											"kind": "param",
											"name": "payment_iframe_id",
											"orig": "iframe_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
									"{payment_iframe_id}",
									"instance",
									"init",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"iframeId": "payment_iframe_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"payment_iframe_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
							"payment_iframe",
						},
					},
				},
			},
			"i_frame_instance": map[string]any{
				"fields": []any{},
				"name": "i_frame_instance",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
											"kind": "param",
											"name": "id",
											"orig": "iframe_instance_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
											"kind": "param",
											"name": "payment_iframe_id",
											"orig": "iframe_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
									"{payment_iframe_id}",
									"instance",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"iframeId": "payment_iframe_id",
										"iframeInstanceId": "id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
										"payment_iframe_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
							"payment_iframe",
						},
					},
				},
			},
			"iframe": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "achSettings",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "allowedParentDomains",
						"op": map[string]any{
							"list": map[string]any{
								"type": "`$ARRAY`",
							},
							"update": map[string]any{
								"type": "`$ARRAY`",
							},
						},
						"req": true,
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "allowedPaymentMethods",
						"op": map[string]any{
							"list": map[string]any{
								"type": "`$ARRAY`",
							},
							"update": map[string]any{
								"type": "`$ARRAY`",
							},
						},
						"req": true,
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "cardSettings",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "clickToPaySettings",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "currency",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "label",
						"op": map[string]any{
							"list": map[string]any{
								"type": "`$STRING`",
							},
							"update": map[string]any{
								"type": "`$STRING`",
							},
						},
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "language",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "timeout",
						"type": "`$NUMBER`",
					},
				},
				"name": "iframe",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "ifr_d193148ac2624de7b43a191682a8822f",
											"kind": "param",
											"name": "iframe_id",
											"orig": "iframe_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
									"{iframe_id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"iframeId": "iframe_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"iframe_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "ifr_d193148ac2624de7b43a191682a8822f",
											"kind": "param",
											"name": "iframe_id",
											"orig": "iframe_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
									"{iframe_id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"iframeId": "iframe_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"iframe_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
						[]any{
							"account",
							"payment_iframe",
						},
					},
				},
			},
			"init": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "customer",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "description",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "items",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "level2",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "level3",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "shippingAddress",
						"req": true,
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "trace",
						"type": "`$OBJECT`",
					},
				},
				"name": "init",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/payments/init",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payments",
									"init",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
					},
				},
			},
			"list_api_key_scopes_entry": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "category",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "description",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "enabled",
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"name": "level",
						"type": "`$INTEGER`",
					},
					map[string]any{
						"name": "scope",
						"type": "`$STRING`",
					},
				},
				"name": "list_api_key_scopes_entry",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"args": map[string]any{},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/api-key-scopes",
								"parts": []any{
									"api",
									"v4",
									"api-key-scopes",
								},
								"select": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{},
				},
			},
			"payment_iframe": map[string]any{
				"fields": []any{},
				"name": "payment_iframe",
				"op": map[string]any{
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "ifr_d193148ac2624de7b43a191682a8822f",
											"kind": "param",
											"name": "id",
											"orig": "iframe_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"iframeId": "id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
					},
				},
			},
			"three_d_secure_auth": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "browser",
						"req": true,
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "card",
						"req": true,
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "customer",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "form",
						"type": "`$ANY`",
					},
					map[string]any{
						"name": "purchase",
						"req": true,
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "responseCode",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "responseMessage",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "shipping",
						"req": true,
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "threeDSecureChallengeIndicator",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "trace",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "transactionID",
						"type": "`$STRING`",
					},
				},
				"name": "three_d_secure_auth",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "tds_23d0e53de3c64e94887116da65abc8ce",
											"kind": "param",
											"name": "3_d_id",
											"orig": "resource_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"3DS",
									"{3_d_id}",
									"browser-authenticate",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "3_d_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"3_d_id",
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
							"3_d",
						},
					},
				},
			},
			"three_d_secure_browser_init": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "acsResultUrl",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "acsUrl",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "cvv",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "expiry",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "pan",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "paymentDetailsReference",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "serverTransactionID",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "status",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "threeDSecureData",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "threeDSecureId",
						"type": "`$STRING`",
					},
				},
				"name": "three_d_secure_browser_init",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/3DS/init-card-details",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"3DS",
									"init-card-details",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
					},
				},
			},
			"three_d_secure_status": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "error",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "info",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "serverTransactionID",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "status",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "threeDSecure",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "threeDSecureId",
						"type": "`$STRING`",
					},
				},
				"name": "three_d_secure_status",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "tds_23d0e53de3c64e94887116da65abc8ce",
											"kind": "param",
											"name": "3_d_id",
											"orig": "resource_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/3DS/{resourceId}/status",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"3DS",
									"{3_d_id}",
									"status",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "3_d_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"3_d_id",
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
							"3_d",
						},
					},
				},
			},
			"transaction_detail": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "amounts",
						"req": true,
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "auth",
						"req": true,
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "card",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "customer",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "description",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "items",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "level2",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "level3",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "overrides",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "shippingAddress",
						"op": map[string]any{
							"update": map[string]any{
								"type": "`$OBJECT`",
							},
						},
						"req": true,
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "status",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "timestamp",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "trace",
						"type": "`$OBJECT`",
					},
				},
				"name": "transaction_detail",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": 1861,
											"kind": "param",
											"name": "transaction_id",
											"orig": "transaction_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/payments/{transactionId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payments",
									"{transaction_id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"transactionId": "transaction_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"transaction_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": 1861,
											"kind": "param",
											"name": "transaction_id",
											"orig": "transaction_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{accountId}/payments/{transactionId}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payments",
									"{transaction_id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"transactionId": "transaction_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"transaction_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
							"payment",
						},
					},
				},
			},
			"webhook": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "event",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "url",
						"req": true,
						"type": "`$STRING`",
					},
				},
				"name": "webhook",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/webhooks",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"webhooks",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": "120615523104",
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/webhooks",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"webhooks",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "wbh_d193148ac2624de7b43a191682a8822f",
											"kind": "param",
											"name": "id",
											"orig": "webhook_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"webhooks",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"webhookID": "id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "wbh_d193148ac2624de7b43a191682a8822f",
											"kind": "param",
											"name": "id",
											"orig": "webhook_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"webhooks",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"webhookID": "id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"example": 120615523104,
											"kind": "param",
											"name": "account_id",
											"orig": "account_id",
											"reqd": true,
											"type": "`$STRING`",
										},
										map[string]any{
											"example": "wbh_d193148ac2624de7b43a191682a8822f",
											"kind": "param",
											"name": "id",
											"orig": "webhook_id",
											"reqd": true,
											"type": "`$STRING`",
										},
									},
								},
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"webhooks",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"webhookID": "id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"account",
						},
					},
				},
			},
		},
	}
}

var (
	sharedConfigOnce sync.Once
	sharedConfigVal  map[string]any
)

// SharedConfig returns the process-wide config, built once on first use.
// The SDK reads the config on every request and never writes to it, so one
// instance is shared by every client rather than rebuilt per client.
//
// The returned map is shared: treat it as read-only. Callers that need to
// mutate should use MakeConfig, which always returns a fresh copy.
func SharedConfig() map[string]any {
	sharedConfigOnce.Do(func() {
		sharedConfigVal = MakeConfig()
	})
	return sharedConfigVal
}

func makeFeature(name string) Feature {
	switch name {
	case "test":
		if NewTestFeatureFunc != nil {
			return NewTestFeatureFunc()
		}
	default:
		if NewBaseFeatureFunc != nil {
			return NewBaseFeatureFunc()
		}
	}
	return nil
}
