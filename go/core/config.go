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
			"slug": "bluefin-payconex",
			"version": "0.1.1",
			"target": "go",
		},
		"feature": map[string]any{
			"audit": map[string]any{
				"options": map[string]any{
					"active": false,
					"actor": "anonymous",
					"max": 1000,
				},
				"optspec": map[string]any{
					"now": "`$FUNCTION`",
					"sink": "`$FUNCTION`",
				},
				"strict": false,
				"transport": "none",
			},
			"clienttrack": map[string]any{
				"options": map[string]any{
					"active": false,
					"clientVersion": "0.0.1",
				},
				"optspec": map[string]any{
					"clientName": "`$STRING`",
					"clientVersion": "`$STRING`",
					"headers": "`$MAP`",
					"idgen": "`$FUNCTION`",
					"sessionId": "`$STRING`",
				},
				"strict": false,
				"transport": "none",
			},
			"debug": map[string]any{
				"options": map[string]any{
					"active": false,
					"max": 100,
					"redact": []any{
						"authorization",
						"cookie",
						"set-cookie",
						"api-key",
						"apikey",
						"x-api-key",
						"idempotency-key",
					},
				},
				"optspec": map[string]any{
					"now": "`$FUNCTION`",
					"onEntry": "`$FUNCTION`",
				},
				"strict": false,
				"transport": "none",
			},
			"idempotency": map[string]any{
				"options": map[string]any{
					"active": false,
					"header": "Idempotency-Key",
					"methods": []any{
						"POST",
						"PUT",
						"PATCH",
						"DELETE",
					},
					"ops": []any{
						"create",
						"update",
						"remove",
					},
				},
				"optspec": map[string]any{
					"keygen": "`$FUNCTION`",
				},
				"strict": false,
				"transport": "none",
			},
			"log": map[string]any{
				"options": map[string]any{
					"active": true,
				},
				"optspec": map[string]any{
					"level": "`$STRING`",
					"logger": "`$ANY`",
				},
				"strict": false,
				"transport": "none",
			},
			"metrics": map[string]any{
				"options": map[string]any{
					"active": false,
				},
				"optspec": map[string]any{
					"now": "`$FUNCTION`",
				},
				"strict": false,
				"transport": "none",
			},
			"paging": map[string]any{
				"options": map[string]any{
					"active": false,
					"afterVar": "after",
					"cursorParam": "cursor",
					"firstVar": "first",
					"limitParam": "limit",
					"pageParam": "page",
					"startPage": 1,
				},
				"optspec": map[string]any{
					"limit": "`$NUMBER`",
					"ops": "`$LIST`",
				},
				"strict": false,
				"transport": "none",
			},
			"ratelimit": map[string]any{
				"options": map[string]any{
					"active": false,
					"burst": 5,
					"rate": 5,
				},
				"optspec": map[string]any{
					"now": "`$FUNCTION`",
					"sleep": "`$FUNCTION`",
				},
				"strict": false,
				"transport": "wrap",
			},
			"retry": map[string]any{
				"options": map[string]any{
					"active": false,
					"factor": 2,
					"maxDelay": 2000,
					"minDelay": 50,
					"retries": 2,
					"statuses": []any{
						408,
						425,
						429,
						500,
						502,
						503,
						504,
					},
				},
				"optspec": map[string]any{
					"jitter": "`$BOOLEAN`",
					"sleep": "`$FUNCTION`",
				},
				"strict": false,
				"transport": "wrap",
			},
			"telemetry": map[string]any{
				"options": map[string]any{
					"active": false,
				},
				"optspec": map[string]any{
					"exporter": "`$FUNCTION`",
					"headers": "`$MAP`",
					"idgen": "`$FUNCTION`",
					"now": "`$FUNCTION`",
				},
				"strict": false,
				"transport": "none",
			},
			"test": map[string]any{
				"options": map[string]any{
					"active": false,
				},
				"optspec": map[string]any{
					"entity": "`$MAP`",
					"net": "`$MAP`",
				},
				"strict": false,
				"transport": "base",
			},
			"timeout": map[string]any{
				"options": map[string]any{
					"active": false,
					"ms": 30000,
				},
				"optspec": map[string]any{
					"clearTimer": "`$FUNCTION`",
					"setTimer": "`$FUNCTION`",
				},
				"strict": false,
				"transport": "wrap",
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
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"recordId": "record_id",
										"subscriptionId": "subscription_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "subscriptions",
									},
									map[string]any{
										"var": "subscription_id",
									},
									map[string]any{
										"lit": "records",
									},
									map[string]any{
										"var": "record_id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "subscriptions",
									},
									map[string]any{
										"var": "subscription_id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{subscription_id}",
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
						"short": "Whether the schedule is enabled or disabled",
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"format": "date",
						"name": "periodDate",
						"short": "The date that should be used for calculating when a token should be sent to card_sync",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "periodId",
						"req": true,
						"short": "How often a specified action should happen.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "responseFormat",
						"short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "payconex",
									},
									map[string]any{
										"lit": "subscribe",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"enabled": "`reqdata.enabled`",
										"periodDate": "`reqdata.period_date`",
										"periodId": "`reqdata.period_id`",
										"responseFormat": "`reqdata.response_format`",
										"tokens": "`reqdata.token`",
									},
									"res": "`body`",
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"payconex",
									"subscribe",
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
						"format": "date-time",
						"name": "createdAt",
						"req": true,
						"short": "When this record was created",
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
						"short": "Whether the schedule is enabled or disabled",
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"name": "expiry",
						"short": "The card expiration of the record",
						"type": "`$STRING`",
					},
					map[string]any{
						"format": "uuid",
						"name": "id",
						"readOnly": true,
						"req": true,
						"short": "The ID of this record",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "mostRecentUpdate",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"format": "date",
						"name": "periodDate",
						"short": "The date that should be used for calculating when a token should be sent to card_sync",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "periodId",
						"req": true,
						"short": "How often a specified action should happen.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "responseFormat",
						"short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "token",
						"req": true,
						"short": "The token that can be used to fetch the real PAN to be updated",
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
						"short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
						"type": "`$STRING`",
					},
					map[string]any{
						"format": "date-time",
						"name": "updatedAt",
						"req": true,
						"short": "When this record was updated",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "pan",
									},
									map[string]any{
										"lit": "subscribe",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"cards": "`reqdata.card`",
										"enabled": "`reqdata.enabled`",
										"periodDate": "`reqdata.period_date`",
										"periodId": "`reqdata.period_id`",
										"responseFormat": "`reqdata.response_format`",
									},
									"res": "`body`",
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"pan",
									"subscribe",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "shieldconex",
									},
									map[string]any{
										"lit": "subscribe",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"enabled": "`reqdata.enabled`",
										"periodDate": "`reqdata.period_date`",
										"periodId": "`reqdata.period_id`",
										"responseFormat": "`reqdata.response_format`",
										"tokens": "`reqdata.token`",
									},
									"res": "`body`",
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"shieldconex",
									"subscribe",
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
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"scheduleId": "schedule_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "schedules",
									},
									map[string]any{
										"var": "schedule_id",
									},
									map[string]any{
										"lit": "results",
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
									"res": "`body.records`",
								},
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
						"format": "date-time",
						"name": "createdAt",
						"short": "When this schedule was created",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "enabled",
						"short": "Whether this schedule is enabled or not",
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"name": "id",
						"short": "The ID of the schedule",
						"type": "`$STRING`",
					},
					map[string]any{
						"format": "date",
						"name": "periodDate",
						"short": "The date that should be used to calculate when a schedule should run",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "periodId",
						"short": "How often a specified action should happen.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "records",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "responseFormat",
						"short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "templateRef",
						"short": "The ShieldConex template reference",
						"type": "`$STRING`",
					},
					map[string]any{
						"format": "date-time",
						"name": "updatedAt",
						"short": "When this record was last updated",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "subscriptions",
									},
									map[string]any{
										"var": "subscription_id",
									},
									map[string]any{
										"lit": "pan",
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
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "subscriptions",
									},
									map[string]any{
										"var": "subscription_id",
									},
									map[string]any{
										"lit": "payconex",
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
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "subscriptions",
									},
									map[string]any{
										"var": "subscription_id",
									},
									map[string]any{
										"lit": "shieldconex",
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
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "subscriptions",
									},
									map[string]any{
										"var": "subscription_id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{subscription_id}",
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
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "subscription_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "subscriptions",
									},
									map[string]any{
										"var": "subscription_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"subscription_id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"enabled": "`reqdata.enabled`",
										"periodDate": "`reqdata.period_date`",
										"periodId": "`reqdata.period_id`",
										"responseFormat": "`reqdata.response_format`",
									},
									"res": "`body`",
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{subscription_id}",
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
						"short": "The Account Updater Schedule record associated with this update",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "format",
						"short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"short": "The ID of this specific update",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "newExpiry",
						"short": "The new expiry that was fetched from the Account Updater",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "newToken",
						"short": "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "oldExpiry",
						"short": "The old expiry from before the update happened",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "oldToken",
						"short": "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "recurringSchedules",
						"short": "The list of PayConex recurring schedules associated with this update",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "status",
						"short": "The status that was returned for a specific update request from the AccountUpdater Service.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "updateId",
						"short": "The ID linking updates together",
						"type": "`$STRING`",
					},
					map[string]any{
						"format": "date-time",
						"name": "updatedAt",
						"short": "The time that the record was updated at",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"updateId": "id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "account-updater",
									},
									map[string]any{
										"lit": "updates",
									},
									map[string]any{
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"updates",
									"{id}",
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
						"short": "Indicates if the key is enabled.",
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"format": "date-time",
						"name": "expiresAt",
						"short": "Timestamp at which point this API Key will expire.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "expiresIn",
						"short": "How long this key should live for.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"short": "The ID of this APIKey",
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
						"short": "A word or short phrase that describes an API Key.",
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
						"short": "Secret Key.",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "api-keys",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"accounts": "`reqdata.account`",
										"enabled": "`reqdata.enabled`",
										"expiresAt": "`reqdata.expires_at`",
										"expiresIn": "`reqdata.expires_in`",
										"label": "`reqdata.label`",
										"methods": "`reqdata.method`",
										"scopes": "`reqdata.scope`",
									},
									"res": "`body`",
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"api-keys",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "api-keys",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"api-keys",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "api-keys",
									},
									map[string]any{
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"api-keys",
									"{id}",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "api-keys",
									},
									map[string]any{
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"api-keys",
									"{id}",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "api-keys",
									},
									map[string]any{
										"var": "id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"accounts": "`reqdata.account`",
										"enabled": "`reqdata.enabled`",
										"expiresAt": "`reqdata.expires_at`",
										"expiresIn": "`reqdata.expires_in`",
										"label": "`reqdata.label`",
										"methods": "`reqdata.method`",
										"scopes": "`reqdata.scope`",
									},
									"res": "`body`",
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"api-keys",
									"{id}",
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
						"short": "The list of domains registered with ApplePay",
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
						"short": "The Merchant URL",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "partnerMerchantName",
						"short": "The display name of the merchant",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "payconexAccountId",
						"req": true,
						"short": "The Account ID of the account that made the request",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "applePay",
									},
									map[string]any{
										"lit": "enrollment",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"applePay",
									"enrollment",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "applePay",
									},
									map[string]any{
										"lit": "enrollment",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.domains`",
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"applePay",
									"enrollment",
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
						"short": "The name that will be printed on the button",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "display_name",
						"short": "The name to be displayed on the payment sheet",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "domainName",
						"short": "The domain that requested the payment session",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "epochTimestamp",
						"short": "The timestamp for when the session was requested",
						"type": "`$INTEGER`",
					},
					map[string]any{
						"name": "expiresAt",
						"short": "When the session expires",
						"type": "`$INTEGER`",
					},
					map[string]any{
						"name": "merchantIdentifier",
						"short": "The Base64 representation of the merhchant identifier",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "merchantSessionIdentifier",
						"short": "The identifier for the current session",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "nonce",
						"short": "A unique nonce",
						"type": "`$INTEGER`",
					},
					map[string]any{
						"name": "operationalAnalyticsIdentifier",
						"short": "Identifier for Apple Analytics",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "referrer",
						"req": true,
						"short": "The domain that the button will be loaded on",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "retries",
						"short": "The number of retries",
						"type": "`$INTEGER`",
					},
					map[string]any{
						"name": "signature",
						"short": "The signature returned by Apple",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "applePay",
									},
									map[string]any{
										"lit": "session",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"applePay",
									"session",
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
						"short": "City for the dynamic descriptor",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "descriptor",
						"short": "Descriptor content",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"readOnly": true,
						"short": "The Alphanumeric ID of the dynamic descriptor",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "name",
						"short": "Name of the dynamic descriptor",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "state",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "dynamic_descriptors",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"dynamic_descriptors",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "dynamic_descriptors",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"dynamic_descriptors",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "dynamic_descriptors",
									},
									map[string]any{
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"dynamic_descriptors",
									"{id}",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "dynamic_descriptors",
									},
									map[string]any{
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"dynamic_descriptors",
									"{id}",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "dynamic_descriptors",
									},
									map[string]any{
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"dynamic_descriptors",
									"{id}",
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
						"short": "The amount that the payment iFrame is for",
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
						"short": "Make a tranaction init in the background",
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"name": "label",
						"req": true,
						"short": "A word or short phrase that describes the iframe instance.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "language",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "reference",
						"short": "Merchant reference.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "timeout",
						"short": "timeout in seconds",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"iframeId": "payment_iframe_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "payment-iframe",
									},
									map[string]any{
										"var": "payment_iframe_id",
									},
									map[string]any{
										"lit": "instance",
									},
									map[string]any{
										"lit": "init",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"payment_iframe_id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"amount": "`reqdata.amount`",
										"currency": "`reqdata.currency`",
										"customer": "`reqdata.customer`",
										"initializeTransaction": "`reqdata.initialize_transaction`",
										"label": "`reqdata.label`",
										"language": "`reqdata.language`",
										"reference": "`reqdata.reference`",
										"timeout": "`reqdata.timeout`",
										"tokens": "`reqdata.token`",
									},
									"res": "`body`",
								},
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
				"fields": []any{
					map[string]any{
						"name": "id",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"iframeId": "payment_iframe_id",
										"iframeInstanceId": "id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "payment-iframe",
									},
									map[string]any{
										"var": "payment_iframe_id",
									},
									map[string]any{
										"lit": "instance",
									},
									map[string]any{
										"var": "id",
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
						"short": "Only load the iframe if the parent page's domain matches one of the values.",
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
						"short": "Settings for Click to Pay",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "currency",
						"type": "`$STRING`",
					},
					map[string]any{
						"format": "uuid",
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
						"short": "A word or short phrase that describes the iframe instance.",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "language",
						"short": "The language to render the payment form in",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "timeout",
						"short": "timeout in seconds",
						"type": "`$NUMBER`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "payment-iframe",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"achSettings": "`reqdata.ach_setting`",
										"allowedParentDomains": "`reqdata.allowed_parent_domain`",
										"allowedPaymentMethods": "`reqdata.allowed_payment_method`",
										"cardSettings": "`reqdata.card_setting`",
										"clickToPaySettings": "`reqdata.click_to_pay_setting`",
										"currency": "`reqdata.currency`",
										"label": "`reqdata.label`",
										"language": "`reqdata.language`",
										"timeout": "`reqdata.timeout`",
									},
									"res": "`body`",
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "payment-iframe",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"iframeId": "iframe_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "payment-iframe",
									},
									map[string]any{
										"var": "iframe_id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
									"{iframe_id}",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"iframeId": "iframe_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "payment-iframe",
									},
									map[string]any{
										"var": "iframe_id",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"iframe_id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"achSettings": "`reqdata.ach_setting`",
										"allowedParentDomains": "`reqdata.allowed_parent_domain`",
										"allowedPaymentMethods": "`reqdata.allowed_payment_method`",
										"cardSettings": "`reqdata.card_setting`",
										"clickToPaySettings": "`reqdata.click_to_pay_setting`",
										"currency": "`reqdata.currency`",
										"label": "`reqdata.label`",
										"language": "`reqdata.language`",
										"timeout": "`reqdata.timeout`",
									},
									"res": "`body`",
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
									"{iframe_id}",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "payments",
									},
									map[string]any{
										"lit": "init",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payments",
									"init",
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
						"short": "Scoped category",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "description",
						"short": "A short description for the scope",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "enabled",
						"short": "Indicates if the scope is enabled.",
						"type": "`$BOOLEAN`",
					},
					map[string]any{
						"name": "level",
						"short": "The scopes level.",
						"type": "`$INTEGER`",
					},
					map[string]any{
						"name": "scope",
						"short": "| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account…",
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
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "api-key-scopes",
									},
								},
								"select": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"parts": []any{
									"api",
									"v4",
									"api-key-scopes",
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
				"fields": []any{
					map[string]any{
						"name": "id",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"iframeId": "id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "payment-iframe",
									},
									map[string]any{
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payment-iframe",
									"{id}",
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
						"short": "Response code",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "responseMessage",
						"short": "Response Message",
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
						"short": "3D Secure Id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "3_d_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "3DS",
									},
									map[string]any{
										"var": "3_d_id",
									},
									map[string]any{
										"lit": "browser-authenticate",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"3_d_id",
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"browser": "`reqdata.browser`",
										"card": "`reqdata.card`",
										"customer": "`reqdata.customer`",
										"purchase": "`reqdata.purchase`",
										"shipping": "`reqdata.shipping`",
										"threeDSecureChallengeIndicator": "`reqdata.three_d_secure_challenge_indicator`",
										"trace": "`reqdata.trace`",
									},
									"res": "`body.challenge`",
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"3DS",
									"{3_d_id}",
									"browser-authenticate",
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
						"short": "acs result checker url",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "acsUrl",
						"short": "acs url",
						"type": "`$STRING`",
					},
					map[string]any{
						"format": "number",
						"name": "cvv",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "expiry",
						"req": true,
						"short": "The expiration date of the card",
						"type": "`$STRING`",
					},
					map[string]any{
						"format": "number",
						"name": "pan",
						"req": true,
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "paymentDetailsReference",
						"short": "This is a reference to your payment details, separate to your Bluefin Payment token reference",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "serverTransactionID",
						"short": "server transaction id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "status",
						"short": "3DS Internal status",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "threeDSecureData",
						"short": "Acs method base 64 encoded url and token",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "threeDSecureId",
						"short": "3DSecure transaction id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "3DS",
									},
									map[string]any{
										"lit": "init-card-details",
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"cvv": "`reqdata.cvv`",
										"expiry": "`reqdata.expiry`",
										"pan": "`reqdata.pan`",
									},
									"res": "`body`",
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"3DS",
									"init-card-details",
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
						"short": "server transaction id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "status",
						"short": "3DS Internal status",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "threeDSecure",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "threeDSecureId",
						"short": "3DSecure transaction id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "3_d_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "3DS",
									},
									map[string]any{
										"var": "3_d_id",
									},
									map[string]any{
										"lit": "status",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"3DS",
									"{3_d_id}",
									"status",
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
						"short": "Details about the card used for the transaction",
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
						"short": "Transaction id.",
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
						"short": "The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???",
						"type": "`$STRING`",
					},
					map[string]any{
						"format": "date-time",
						"name": "timestamp",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "trace",
						"type": "`$OBJECT`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"transactionId": "transaction_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "payments",
									},
									map[string]any{
										"var": "transaction_id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payments",
									"{transaction_id}",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"transactionId": "transaction_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "payments",
									},
									map[string]any{
										"var": "transaction_id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"payments",
									"{transaction_id}",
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
						"format": "uuid",
						"name": "id",
						"type": "`$STRING`",
					},
					map[string]any{
						"format": "url",
						"name": "url",
						"req": true,
						"short": "Where we should sent a notification about updates",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "webhooks",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"webhooks",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "webhooks",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"webhooks",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"webhookID": "id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
									map[string]any{
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"webhooks",
									"{id}",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"webhookID": "id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
									map[string]any{
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"webhooks",
									"{id}",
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
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"webhookID": "id",
									},
								},
								"segments": []any{
									map[string]any{
										"lit": "api",
									},
									map[string]any{
										"lit": "v4",
									},
									map[string]any{
										"lit": "accounts",
									},
									map[string]any{
										"var": "account_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
									map[string]any{
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"webhooks",
									"{id}",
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

// The plugin definitions the model selected per feature, as []any so a
// feature package can consume them without core naming its types. Empty
// when no active feature declares active plugin groups for this target.
var featurePlugins = map[string][]any{
}

// FeaturePlugins is the definitions list for one feature's chain.
func FeaturePlugins(name string) []any {
	return featurePlugins[name]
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
	case "audit":
		if NewAuditFeatureFunc != nil {
			return NewAuditFeatureFunc()
		}
	case "clienttrack":
		if NewClienttrackFeatureFunc != nil {
			return NewClienttrackFeatureFunc()
		}
	case "debug":
		if NewDebugFeatureFunc != nil {
			return NewDebugFeatureFunc()
		}
	case "idempotency":
		if NewIdempotencyFeatureFunc != nil {
			return NewIdempotencyFeatureFunc()
		}
	case "log":
		if NewLogFeatureFunc != nil {
			return NewLogFeatureFunc()
		}
	case "metrics":
		if NewMetricsFeatureFunc != nil {
			return NewMetricsFeatureFunc()
		}
	case "paging":
		if NewPagingFeatureFunc != nil {
			return NewPagingFeatureFunc()
		}
	case "ratelimit":
		if NewRatelimitFeatureFunc != nil {
			return NewRatelimitFeatureFunc()
		}
	case "retry":
		if NewRetryFeatureFunc != nil {
			return NewRetryFeatureFunc()
		}
	case "telemetry":
		if NewTelemetryFeatureFunc != nil {
			return NewTelemetryFeatureFunc()
		}
	case "test":
		if NewTestFeatureFunc != nil {
			return NewTestFeatureFunc()
		}
	case "timeout":
		if NewTimeoutFeatureFunc != nil {
			return NewTimeoutFeatureFunc()
		}
	default:
		if NewBaseFeatureFunc != nil {
			return NewBaseFeatureFunc()
		}
	}
	return nil
}
