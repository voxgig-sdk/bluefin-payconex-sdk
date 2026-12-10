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
				"strict": true,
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
				"strict": true,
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
					"trace": false,
				},
				"optspec": map[string]any{
					"now": "`$FUNCTION`",
					"onEntry": "`$FUNCTION`",
				},
				"strict": true,
				"transport": "none",
			},
			"hmac": map[string]any{
				"options": map[string]any{
					"active": true,
				},
				"optspec": map[string]any{},
				"strict": true,
				"transport": "sign",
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
				"strict": true,
				"transport": "none",
			},
			"log": map[string]any{
				"options": map[string]any{
					"active": false,
				},
				"optspec": map[string]any{
					"level": "`$STRING`",
					"logger": "`$ANY`",
				},
				"strict": true,
				"transport": "none",
			},
			"metrics": map[string]any{
				"options": map[string]any{
					"active": false,
				},
				"optspec": map[string]any{
					"now": "`$FUNCTION`",
					"sink": "`$FUNCTION`",
				},
				"strict": true,
				"transport": "none",
			},
			"paging": map[string]any{
				"options": map[string]any{
					"active": false,
					"afterVar": "after",
					"cursorParam": "cursor",
					"firstVar": "first",
					"limitParam": "limit",
					"next": "auto",
					"pageParam": "page",
					"startPage": 1,
				},
				"optspec": map[string]any{
					"limit": "`$NUMBER`",
					"ops": "`$LIST`",
				},
				"strict": true,
				"transport": "none",
			},
			"ratelimit": map[string]any{
				"options": map[string]any{
					"active": false,
					"rate": 5,
				},
				"optspec": map[string]any{
					"burst": "`$NUMBER`",
					"now": "`$FUNCTION`",
					"sleep": "`$FUNCTION`",
				},
				"strict": true,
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
				"strict": true,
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
				"strict": true,
				"transport": "none",
			},
			"test": map[string]any{
				"options": map[string]any{
					"active": false,
				},
				"optspec": map[string]any{
					"binary": "`$MAP`",
					"entity": "`$MAP`",
					"net": "`$MAP`",
				},
				"strict": true,
				"transport": "base",
			},
			"timeout": map[string]any{
				"options": map[string]any{
					"active": false,
					"ms": 30000,
				},
				"optspec": map[string]any{
					"clearTimer": "`$FUNCTION`",
					"now": "`$FUNCTION`",
					"setTimer": "`$FUNCTION`",
				},
				"strict": true,
				"transport": "wrap",
			},
		},
		"options": map[string]any{
			"base": "https://api.payconex.net/",
			"auth": map[string]any{
				"prefix": "Bearer",
			},
			"headers": map[string]any{
				"content-type": "application/json",
			},
			"entity": map[string]any{
				"account": map[string]any{},
				"account_updater_schedule_with_result": map[string]any{},
				"account_updater_subscription_with_result": map[string]any{},
				"account_updater_update": map[string]any{},
				"api_key": map[string]any{},
				"api_key_scope": map[string]any{},
				"apple_pay_merchant_detail": map[string]any{},
				"apple_pay_session": map[string]any{},
				"dynamic_descriptor": map[string]any{},
				"iframe": map[string]any{},
				"iframe_instance": map[string]any{},
				"n3_d": map[string]any{},
				"record": map[string]any{},
				"subscription": map[string]any{},
				"three_d_secure_browser_authenticate": map[string]any{},
				"three_d_secure_browser_init": map[string]any{},
				"transaction_detail": map[string]any{},
				"transaction_meta": map[string]any{},
				"webhook": map[string]any{},
			},
		},
		"entity": map[string]any{
			"account": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "account",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/account-updater/pan/subscribe",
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
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{id}",
									"account-updater",
									"pan",
									"subscribe",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "id",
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
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
									},
								},
								"select": map[string]any{
									"$action": "account_updater_pan_subscribe",
									"exist": []any{
										"id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/account-updater/payconex/subscribe",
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
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{id}",
									"account-updater",
									"payconex",
									"subscribe",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "id",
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
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
									},
								},
								"select": map[string]any{
									"$action": "account_updater_payconex_subscribe",
									"exist": []any{
										"id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe",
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
										"var": "id",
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
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{id}",
									"account-updater",
									"shieldconex",
									"subscribe",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "id",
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
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
									},
								},
								"select": map[string]any{
									"$action": "account_updater_shieldconex_subscribe",
									"exist": []any{
										"id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{},
				},
			},
			"account_updater_schedule_with_result": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"short": "When this record was created",
						"format": "date-time",
					},
					map[string]any{
						"name": "enabled",
						"title": "Enabled",
						"type": "`$BOOLEAN`",
						"req": true,
						"short": "Whether this record is enabled or not",
					},
					map[string]any{
						"name": "expiry",
						"title": "Expiry",
						"type": "`$STRING`",
						"short": "The card expiration of the record",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
						"short": "The ID of this record",
						"readOnly": true,
						"format": "uuid",
					},
					map[string]any{
						"name": "mostRecentUpdate",
						"title": "Most Recent Update",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "token",
						"title": "Token",
						"type": "`$STRING`",
						"req": true,
						"short": "The token that can be used to fetch the real PAN to be updated",
					},
					map[string]any{
						"name": "type",
						"title": "Type",
						"type": "`$STRING`",
						"req": true,
						"short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
					},
					map[string]any{
						"name": "updatedAt",
						"title": "Updated At",
						"type": "`$STRING`",
						"req": true,
						"short": "When this record was updated",
						"format": "date-time",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "account_updater_schedule_with_result",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.records`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "account",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "schedule_id",
											"orig": "scheduleId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "css_42ffe2fd59e74d719970f1c966430323",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"schedule_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"account_updater_subscription_with_result": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "account_updater_pan_updates",
						"title": "Account Updater Pan Updates",
						"type": "`$ARRAY`",
						"short": "Details about the subscription to create",
					},
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"short": "When this schedule was created",
						"format": "date-time",
					},
					map[string]any{
						"name": "enabled",
						"title": "Enabled",
						"type": "`$BOOLEAN`",
						"short": "Whether this schedule is enabled or not",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"short": "The ID of the schedule",
					},
					map[string]any{
						"name": "periodDate",
						"title": "Period Date",
						"type": "`$STRING`",
						"short": "The date that should be used to calculate when a schedule should run",
						"format": "date",
					},
					map[string]any{
						"name": "periodId",
						"title": "Period Id",
						"type": "`$STRING`",
						"short": "How often a specified action should happen.",
					},
					map[string]any{
						"name": "records",
						"title": "Records",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "responseFormat",
						"title": "Response Format",
						"type": "`$STRING`",
						"short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
					},
					map[string]any{
						"name": "templateRef",
						"title": "Template Ref",
						"type": "`$STRING`",
						"short": "The ShieldConex template reference",
					},
					map[string]any{
						"name": "updatedAt",
						"title": "Updated At",
						"type": "`$STRING`",
						"short": "When this record was last updated",
						"format": "date-time",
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
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan",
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
								"transform": map[string]any{
									"req": "`reqdata.account_updater_pan_updates`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "account",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "subscription_id",
											"orig": "subscriptionId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "css_42ffe2fd59e74d719970f1c966430323",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"account_updater_pan_updates",
										"subscription_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex",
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
								"transform": map[string]any{
									"req": "`reqdata.account_updater_token_updates`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "account",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "subscription_id",
											"orig": "subscriptionId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "css_42ffe2fd59e74d719970f1c966430323",
										},
									},
								},
								"select": map[string]any{
									"$action": "payconex",
									"exist": []any{
										"account_id",
										"account_updater_token_updates",
										"subscription_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex",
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
								"transform": map[string]any{
									"req": "`reqdata.account_updater_shieldconex_updates`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "account",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "subscription_id",
											"orig": "subscriptionId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "css_42ffe2fd59e74d719970f1c966430323",
										},
									},
								},
								"select": map[string]any{
									"$action": "shieldconex",
									"exist": []any{
										"account_id",
										"account_updater_shieldconex_updates",
										"subscription_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
							"$.main.kit.entity.subscription",
						},
					},
				},
			},
			"account_updater_update": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "accountUpdaterScheduleRecordId",
						"title": "Account Updater Schedule Record Id",
						"type": "`$STRING`",
						"short": "The Account Updater Schedule record associated with this update",
					},
					map[string]any{
						"name": "format",
						"title": "Format",
						"type": "`$STRING`",
						"short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"short": "The ID of this specific update",
					},
					map[string]any{
						"name": "newExpiry",
						"title": "New Expiry",
						"type": "`$STRING`",
						"short": "The new expiry that was fetched from the Account Updater",
					},
					map[string]any{
						"name": "newToken",
						"title": "New Token",
						"type": "`$STRING`",
						"short": "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)",
					},
					map[string]any{
						"name": "oldExpiry",
						"title": "Old Expiry",
						"type": "`$STRING`",
						"short": "The old expiry from before the update happened",
					},
					map[string]any{
						"name": "oldToken",
						"title": "Old Token",
						"type": "`$STRING`",
						"short": "The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)",
					},
					map[string]any{
						"name": "recurringSchedules",
						"title": "Recurring Schedules",
						"type": "`$ARRAY`",
						"short": "The list of PayConex recurring schedules associated with this update",
					},
					map[string]any{
						"name": "status",
						"title": "Status",
						"type": "`$STRING`",
						"short": "The status that was returned for a specific update request from the AccountUpdater Service.",
					},
					map[string]any{
						"name": "updateId",
						"title": "Update Id",
						"type": "`$STRING`",
						"short": "The ID linking updates together",
					},
					map[string]any{
						"name": "updatedAt",
						"title": "Updated At",
						"type": "`$STRING`",
						"short": "The time that the record was updated at",
						"format": "date-time",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "account_updater_update",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{account}/account-updater/updates/{updateId}",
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
										"var": "update_id",
									},
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"updates",
									"{update_id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"updateId": "update_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "account",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "update_id",
											"orig": "updateId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"update_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"api_key": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "accounts",
						"title": "Accounts",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "enabled",
						"title": "Enabled",
						"type": "`$BOOLEAN`",
						"short": "Indicates if the key is enabled.",
					},
					map[string]any{
						"name": "expiresAt",
						"title": "Expires At",
						"type": "`$STRING`",
						"short": "Timestamp at which point this API Key will expire.",
						"format": "date-time",
					},
					map[string]any{
						"name": "expiresIn",
						"title": "Expires In",
						"type": "`$STRING`",
						"short": "How long this key should live for.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"short": "The ID of this APIKey",
					},
					map[string]any{
						"name": "label",
						"title": "Label",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "A word or short phrase that describes an API Key.",
					},
					map[string]any{
						"name": "methods",
						"title": "Methods",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "scopes",
						"title": "Scopes",
						"type": "`$ARRAY`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$ARRAY`",
							},
						},
					},
					map[string]any{
						"name": "secret",
						"title": "Secret",
						"type": "`$STRING`",
						"short": "Secret Key.",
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
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/api-keys",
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
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/api-keys",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 180000027666,
										},
									},
									"query": []any{
										map[string]any{
											"name": "limit",
											"orig": "limit",
											"type": "`$INTEGER`",
											"kind": "query",
											"example": 25,
										},
										map[string]any{
											"name": "page",
											"orig": "page",
											"type": "`$INTEGER`",
											"kind": "query",
											"example": 5,
										},
										map[string]any{
											"name": "query",
											"orig": "query",
											"type": "`$STRING`",
											"kind": "query",
											"example": "words to search",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 180000027666,
										},
										map[string]any{
											"name": "id",
											"orig": "resourceId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "api_d193148ac2624de7b43a191682a8822f",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 180000027666,
										},
										map[string]any{
											"name": "id",
											"orig": "resourceId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "api_d193148ac2624de7b43a191682a8822f",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{accountId}/api-keys/{resourceId}",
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
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 180000027666,
										},
										map[string]any{
											"name": "id",
											"orig": "resourceId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "api_d193148ac2624de7b43a191682a8822f",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"api_key_scope": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "category",
						"title": "Category",
						"type": "`$STRING`",
						"short": "Scoped category",
					},
					map[string]any{
						"name": "description",
						"title": "Description",
						"type": "`$STRING`",
						"short": "A short description for the scope",
					},
					map[string]any{
						"name": "enabled",
						"title": "Enabled",
						"type": "`$BOOLEAN`",
						"short": "Indicates if the scope is enabled.",
					},
					map[string]any{
						"name": "level",
						"title": "Level",
						"type": "`$INTEGER`",
						"short": "The scopes level.",
					},
					map[string]any{
						"name": "scope",
						"title": "Scope",
						"type": "`$STRING`",
						"short": "| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an…",
					},
				},
				"name": "api_key_scope",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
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
								"parts": []any{
									"api",
									"v4",
									"api-key-scopes",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{},
								"select": map[string]any{},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{},
				},
			},
			"apple_pay_merchant_detail": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "domains",
						"title": "Domains",
						"type": "`$ARRAY`",
						"req": true,
						"short": "The list of domains registered with ApplePay",
					},
					map[string]any{
						"name": "merchantUrl",
						"title": "Merchant Url",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$STRING`",
							},
						},
						"short": "The Merchant URL",
					},
					map[string]any{
						"name": "partnerMerchantName",
						"title": "Partner Merchant Name",
						"type": "`$STRING`",
						"short": "The display name of the merchant",
					},
					map[string]any{
						"name": "payconexAccountId",
						"title": "Payconex Account Id",
						"type": "`$STRING`",
						"req": true,
						"short": "The Account ID of the account that made the request",
					},
				},
				"name": "apple_pay_merchant_detail",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/applePay/enrollment",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$INTEGER`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/applePay/enrollment",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$INTEGER`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"apple_pay_session": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "displayName",
						"title": "Display Name",
						"type": "`$STRING`",
						"short": "The name that will be printed on the button",
					},
					map[string]any{
						"name": "display_name",
						"title": "Display Name",
						"type": "`$STRING`",
						"short": "The name to be displayed on the payment sheet",
					},
					map[string]any{
						"name": "domainName",
						"title": "Domain Name",
						"type": "`$STRING`",
						"short": "The domain that requested the payment session",
					},
					map[string]any{
						"name": "epochTimestamp",
						"title": "Epoch Timestamp",
						"type": "`$INTEGER`",
						"short": "The timestamp for when the session was requested",
					},
					map[string]any{
						"name": "expiresAt",
						"title": "Expires At",
						"type": "`$INTEGER`",
						"short": "When the session expires",
					},
					map[string]any{
						"name": "merchantIdentifier",
						"title": "Merchant Identifier",
						"type": "`$STRING`",
						"short": "The Base64 representation of the merhchant identifier",
					},
					map[string]any{
						"name": "merchantSessionIdentifier",
						"title": "Merchant Session Identifier",
						"type": "`$STRING`",
						"short": "The identifier for the current session",
					},
					map[string]any{
						"name": "nonce",
						"title": "Nonce",
						"type": "`$INTEGER`",
						"short": "A unique nonce",
					},
					map[string]any{
						"name": "operationalAnalyticsIdentifier",
						"title": "Operational Analytics Identifier",
						"type": "`$STRING`",
						"short": "Identifier for Apple Analytics",
					},
					map[string]any{
						"name": "referrer",
						"title": "Referrer",
						"type": "`$STRING`",
						"req": true,
						"short": "The domain that the button will be loaded on",
					},
					map[string]any{
						"name": "retries",
						"title": "Retries",
						"type": "`$INTEGER`",
						"short": "The number of retries",
					},
					map[string]any{
						"name": "signature",
						"title": "Signature",
						"type": "`$STRING`",
						"short": "The signature returned by Apple",
					},
				},
				"name": "apple_pay_session",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/applePay/session",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$INTEGER`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"dynamic_descriptor": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "city",
						"title": "City",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "City for the dynamic descriptor",
					},
					map[string]any{
						"name": "descriptor",
						"title": "Descriptor",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "Descriptor content",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"short": "The Alphanumeric ID of the dynamic descriptor",
						"readOnly": true,
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "Name of the dynamic descriptor",
					},
					map[string]any{
						"name": "state",
						"title": "State",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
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
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/dynamic_descriptors",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 180000027666,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/dynamic_descriptors",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 180000027666,
										},
									},
									"query": []any{
										map[string]any{
											"name": "limit",
											"orig": "limit",
											"type": "`$INTEGER`",
											"kind": "query",
											"example": 25,
										},
										map[string]any{
											"name": "page",
											"orig": "page",
											"type": "`$INTEGER`",
											"kind": "query",
											"example": 5,
										},
										map[string]any{
											"name": "query",
											"orig": "query",
											"type": "`$STRING`",
											"kind": "query",
											"example": "words to search",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 180000027666,
										},
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "ddesc_1669911404412ae74cd5eef8f463495d6b",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 180000027666,
										},
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "ddesc_1669911404412ae74cd5eef8f463495d6b",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{accountId}/dynamic_descriptors/{id}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 180000027666,
										},
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "ddesc_1669911404412ae74cd5eef8f463495d6b",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"iframe": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "achSettings",
						"title": "Ach Settings",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "allowedParentDomains",
						"title": "Allowed Parent Domains",
						"type": "`$ARRAY`",
						"req": true,
						"op": map[string]any{
							"list": map[string]any{
								"type": "`$ARRAY`",
							},
							"update": map[string]any{
								"type": "`$ARRAY`",
							},
						},
						"short": "Only load the iframe if the parent page's domain matches one of the values.",
					},
					map[string]any{
						"name": "allowedPaymentMethods",
						"title": "Allowed Payment Methods",
						"type": "`$ARRAY`",
						"req": true,
						"op": map[string]any{
							"list": map[string]any{
								"type": "`$ARRAY`",
							},
							"update": map[string]any{
								"type": "`$ARRAY`",
							},
						},
					},
					map[string]any{
						"name": "cardSettings",
						"title": "Card Settings",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "clickToPaySettings",
						"title": "Click To Pay Settings",
						"type": "`$OBJECT`",
						"short": "Settings for Click to Pay",
					},
					map[string]any{
						"name": "currency",
						"title": "Currency",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"format": "uuid",
					},
					map[string]any{
						"name": "label",
						"title": "Label",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"list": map[string]any{
								"type": "`$STRING`",
							},
							"update": map[string]any{
								"type": "`$STRING`",
							},
						},
						"short": "A word or short phrase that describes the iframe instance.",
					},
					map[string]any{
						"name": "language",
						"title": "Language",
						"type": "`$STRING`",
						"short": "The language to render the payment form in",
					},
					map[string]any{
						"name": "timeout",
						"title": "Timeout",
						"type": "`$NUMBER`",
						"short": "timeout in seconds",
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
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe",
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
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "iframe_id",
											"orig": "iframeId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "ifr_d193148ac2624de7b43a191682a8822f",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"iframe_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "iframe_id",
											"orig": "iframeId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "ifr_d193148ac2624de7b43a191682a8822f",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"iframe_id",
									},
								},
								"credential": "unspecified",
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}",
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
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "iframe_id",
											"orig": "iframeId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "ifr_d193148ac2624de7b43a191682a8822f",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"iframe_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"iframe_instance": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "amount",
						"title": "Amount",
						"type": "`$STRING`",
						"short": "The amount that the payment iFrame is for",
					},
					map[string]any{
						"name": "currency",
						"title": "Currency",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "customer",
						"title": "Customer",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "initializeTransaction",
						"title": "Initialize Transaction",
						"type": "`$BOOLEAN`",
						"short": "Make a tranaction init in the background",
					},
					map[string]any{
						"name": "label",
						"title": "Label",
						"type": "`$STRING`",
						"req": true,
						"short": "A word or short phrase that describes the iframe instance.",
					},
					map[string]any{
						"name": "language",
						"title": "Language",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "reference",
						"title": "Reference",
						"type": "`$STRING`",
						"short": "Merchant reference.",
					},
					map[string]any{
						"name": "timeout",
						"title": "Timeout",
						"type": "`$NUMBER`",
						"short": "timeout in seconds",
					},
					map[string]any{
						"name": "tokens",
						"title": "Tokens",
						"type": "`$ARRAY`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "iframe_instance",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init",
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
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "payment_iframe_id",
											"orig": "iframeId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"payment_iframe_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "id",
											"orig": "iframeInstanceId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
										},
										map[string]any{
											"name": "payment_iframe_id",
											"orig": "iframeId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
										"payment_iframe_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"n3_d": map[string]any{
				"fields": []any{},
				"name": "n3_d",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/3DS/{resourceId}/status",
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
										"var": "resource_id",
									},
									map[string]any{
										"lit": "status",
									},
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"3DS",
									"{resource_id}",
									"status",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "resource_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
										map[string]any{
											"name": "resource_id",
											"orig": "resourceId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "tds_23d0e53de3c64e94887116da65abc8ce",
										},
									},
								},
								"select": map[string]any{
									"$action": "status",
									"exist": []any{
										"account_id",
										"resource_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"record": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "record",
				"op": map[string]any{
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}",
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
										"var": "id",
									},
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
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"recordId": "id",
										"subscriptionId": "subscription_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "account",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "id",
											"orig": "recordId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "subscription_id",
											"orig": "subscriptionId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
										"subscription_id",
									},
								},
								"credential": "unspecified",
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
							"$.main.kit.entity.subscription",
						},
					},
				},
			},
			"subscription": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"short": "When this schedule was created",
						"format": "date-time",
					},
					map[string]any{
						"name": "enabled",
						"title": "Enabled",
						"type": "`$BOOLEAN`",
						"short": "Whether this schedule is enabled or not",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"short": "The ID of the schedule",
					},
					map[string]any{
						"name": "periodDate",
						"title": "Period Date",
						"type": "`$STRING`",
						"short": "The date that should be used to calculate when a schedule should run",
						"format": "date",
					},
					map[string]any{
						"name": "periodId",
						"title": "Period Id",
						"type": "`$STRING`",
						"short": "How often a specified action should happen.",
					},
					map[string]any{
						"name": "records",
						"title": "Records",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "responseFormat",
						"title": "Response Format",
						"type": "`$STRING`",
						"short": "The formats that an Account Updater schedule can be created with, and that the values can be returned in.",
					},
					map[string]any{
						"name": "templateRef",
						"title": "Template Ref",
						"type": "`$STRING`",
						"short": "The ShieldConex template reference",
					},
					map[string]any{
						"name": "updatedAt",
						"title": "Updated At",
						"type": "`$STRING`",
						"short": "When this record was last updated",
						"format": "date-time",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "subscription",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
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
										"var": "id",
									},
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "account",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "id",
											"orig": "subscriptionId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "css_42ffe2fd59e74d719970f1c966430323",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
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
										"var": "id",
									},
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "account",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "id",
											"orig": "subscriptionId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}",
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
										"var": "id",
									},
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"account-updater",
									"subscriptions",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"account": "account_id",
										"subscriptionId": "id",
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
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "account",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "id",
											"orig": "subscriptionId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "css_42ffe2fd59e74d719970f1c966430323",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"three_d_secure_browser_authenticate": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "browser",
						"title": "Browser",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "card",
						"title": "Card",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "challenge",
						"title": "Challenge",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "customer",
						"title": "Customer",
						"type": []any{
							"`$ONE`",
							[]any{
								"`$OBJECT`",
								"`$NULL`",
							},
						},
					},
					map[string]any{
						"name": "purchase",
						"title": "Purchase",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "serverTransactionID",
						"title": "Server Transaction Id",
						"type": "`$STRING`",
						"short": "server transaction id",
					},
					map[string]any{
						"name": "shipping",
						"title": "Shipping",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "status",
						"title": "Status",
						"type": "`$STRING`",
						"short": "3DS Internal status",
					},
					map[string]any{
						"name": "threeDSecureChallengeIndicator",
						"title": "Three D Secure Challenge Indicator",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "threeDSecureId",
						"title": "Three D Secure Id",
						"type": "`$STRING`",
						"short": "3DSecure transaction id",
					},
					map[string]any{
						"name": "trace",
						"title": "Trace",
						"type": "`$OBJECT`",
					},
				},
				"name": "three_d_secure_browser_authenticate",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate",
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
										"var": "resource_id",
									},
									map[string]any{
										"lit": "browser-authenticate",
									},
								},
								"parts": []any{
									"api",
									"v4",
									"accounts",
									"{account_id}",
									"3DS",
									"{resource_id}",
									"browser-authenticate",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"accountId": "account_id",
										"resourceId": "resource_id",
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
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
										map[string]any{
											"name": "resource_id",
											"orig": "resourceId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "tds_23d0e53de3c64e94887116da65abc8ce",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"resource_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"three_d_secure_browser_init": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "acsResultUrl",
						"title": "Acs Result Url",
						"type": []any{
							"`$ONE`",
							[]any{
								"`$STRING`",
								"`$NULL`",
							},
						},
						"short": "acs result checker url",
					},
					map[string]any{
						"name": "acsUrl",
						"title": "Acs Url",
						"type": []any{
							"`$ONE`",
							[]any{
								"`$STRING`",
								"`$NULL`",
							},
						},
						"short": "acs url",
					},
					map[string]any{
						"name": "cvv",
						"title": "Cvv",
						"type": "`$STRING`",
						"format": "number",
					},
					map[string]any{
						"name": "expiry",
						"title": "Expiry",
						"type": "`$STRING`",
						"req": true,
						"short": "The expiration date of the card",
					},
					map[string]any{
						"name": "pan",
						"title": "Pan",
						"type": "`$STRING`",
						"req": true,
						"format": "number",
					},
					map[string]any{
						"name": "paymentDetailsReference",
						"title": "Payment Details Reference",
						"type": "`$STRING`",
						"short": "This is a reference to your payment details, separate to your Bluefin Payment token reference",
					},
					map[string]any{
						"name": "serverTransactionID",
						"title": "Server Transaction Id",
						"type": "`$STRING`",
						"short": "server transaction id",
					},
					map[string]any{
						"name": "status",
						"title": "Status",
						"type": "`$STRING`",
						"short": "3DS Internal status",
					},
					map[string]any{
						"name": "threeDSecureData",
						"title": "Three D Secure Data",
						"type": "`$STRING`",
						"short": "Acs method base 64 encoded url and token",
					},
					map[string]any{
						"name": "threeDSecureId",
						"title": "Three D Secure Id",
						"type": "`$STRING`",
						"short": "3DSecure transaction id",
					},
				},
				"name": "three_d_secure_browser_init",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/3DS/init-card-details",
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
								"transform": map[string]any{
									"req": map[string]any{
										"cvv": "`reqdata.cvv`",
										"expiry": "`reqdata.expiry`",
										"pan": "`reqdata.pan`",
									},
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"transaction_detail": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "amounts",
						"title": "Amounts",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "auth",
						"title": "Auth",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "card",
						"title": "Card",
						"type": "`$OBJECT`",
						"short": "Details about the card used for the transaction",
					},
					map[string]any{
						"name": "customer",
						"title": "Customer",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "description",
						"title": "Description",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"short": "Transaction id.",
					},
					map[string]any{
						"name": "items",
						"title": "Items",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "level2",
						"title": "Level2",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "level3",
						"title": "Level3",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "overrides",
						"title": "Overrides",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "shippingAddress",
						"title": "Shipping Address",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "status",
						"title": "Status",
						"type": "`$STRING`",
						"req": true,
						"short": "The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???",
					},
					map[string]any{
						"name": "timestamp",
						"title": "Timestamp",
						"type": "`$STRING`",
						"format": "date-time",
					},
					map[string]any{
						"name": "trace",
						"title": "Trace",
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
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/payments/{transactionId}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
										map[string]any{
											"name": "transaction_id",
											"orig": "transactionId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 1861,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"transaction_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{accountId}/payments/{transactionId}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
										map[string]any{
											"name": "transaction_id",
											"orig": "transactionId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 1861,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"transaction_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"transaction_meta": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "customer",
						"title": "Customer",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "description",
						"title": "Description",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "items",
						"title": "Items",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "level2",
						"title": "Level2",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "level3",
						"title": "Level3",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "shippingAddress",
						"title": "Shipping Address",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "trace",
						"title": "Trace",
						"type": "`$OBJECT`",
					},
				},
				"name": "transaction_meta",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/payments/init",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
			"webhook": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "event",
						"title": "Event",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"format": "uuid",
					},
					map[string]any{
						"name": "url",
						"title": "Url",
						"type": "`$STRING`",
						"req": true,
						"short": "Where we should sent a notification about updates",
						"format": "url",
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
								"kind": "http",
								"method": "POST",
								"orig": "/api/v4/accounts/{accountId}/webhooks",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/webhooks",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "120615523104",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "id",
											"orig": "webhookID",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "wbh_d193148ac2624de7b43a191682a8822f",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "id",
											"orig": "webhookID",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "wbh_d193148ac2624de7b43a191682a8822f",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PATCH",
								"orig": "/api/v4/accounts/{accountId}/webhooks/{webhookID}",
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
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "account_id",
											"orig": "accountId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": 120615523104,
										},
										map[string]any{
											"name": "id",
											"orig": "webhookID",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
											"example": "wbh_d193148ac2624de7b43a191682a8822f",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"account_id",
										"id",
									},
								},
								"credential": "unspecified",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							"$.main.kit.entity.account",
						},
					},
				},
			},
		},
		"servers": []any{
			map[string]any{
				"name": "prod",
				"url": "https://api.payconex.net/",
				"scheme": "hmac",
			},
			map[string]any{
				"name": "cert",
				"url": "https://api-cert.payconex.net",
				"scheme": "basicAuth",
			},
		},
		"credential": []any{
			"apikey",
			"secret",
		},
		"needs": []any{
			"apikey",
			"secret",
		},
		"schemes": []any{
			map[string]any{
				"name": "hmac",
				"kind": "hmac",
				"credential": []any{
					"apikey",
					"secret",
				},
				"needs": []any{
					"apikey",
					"secret",
				},
				"hmac": map[string]any{
					"body": map[string]any{
						"digest": "sha256",
						"output": "hex",
					},
					"decode": "utf8",
					"digest": "sha256",
					"header": "authorization",
					"nonce": map[string]any{
						"bytes": 32,
						"output": "hex",
					},
					"output": "hex",
					"path": "path",
					"sign": []any{
						"",
						"method",
						" ",
						"path",
						"\n",
						"nonce",
						"\n",
						"timestamp",
						"\n\n",
						"bodyhash",
						"",
					},
					"time": "unix",
					"value": []any{
						"Hmac id=\"",
						"id",
						"\", nonce=\"",
						"nonce",
						"\", timestamp=\"",
						"timestamp",
						"\", response=\"",
						"signature",
						"\"",
					},
				},
			},
			map[string]any{
				"name": "basicAuth",
				"kind": "basic",
				"credential": []any{
					"apikey",
					"secret",
				},
				"needs": []any{
					"apikey",
					"secret",
				},
				"auth": map[string]any{
					"prefix": "Basic",
					"basic": true,
					"in": "header",
					"name": "Authorization",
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
	case "hmac":
		if NewHmacFeatureFunc != nil {
			return NewHmacFeatureFunc()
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
