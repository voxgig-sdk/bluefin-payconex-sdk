import 'feature/base/BaseFeature.dart';
import 'feature/test/TestFeature.dart';


// ignore: non_constant_identifier_names
final Map<String, BaseFeature Function()> FEATURE_CLASS = {
    'test': () => TestFeature(),

};

class Config {
  BaseFeature makeFeature(String fn) {
    final fc = FEATURE_CLASS[fn];
    if (null == fc) {
      // TODO: errors etc
      throw StateError('Unknown feature: ' + fn);
    }
    return fc();
  }

  final Map<String, dynamic> main = <String, dynamic>{
    'name': 'BluefinPayconex',
  };

  final Map<String, dynamic> feature = <String, dynamic>{
        'test': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
      },
    },

  };

  final Map<String, dynamic> options = <String, dynamic>{
    'base': 'https://api.payconex.net/',

    'auth': <String, dynamic>{
      'prefix': 'Basic',
    },

    'headers': <String, dynamic>{
      'content-type': 'application/json',
    },

    'entity': <String, dynamic>{
            'account_updater': <String, dynamic>{},
      'account_updater_schedule': <String, dynamic>{},
      'account_updater_schedule_with_result': <String, dynamic>{},
      'account_updater_subscription_with_result': <String, dynamic>{},
      'account_updater_update': <String, dynamic>{},
      'api_key': <String, dynamic>{},
      'apple_pay_merchant_detail': <String, dynamic>{},
      'apple_pay_session': <String, dynamic>{},
      'dynamic_descriptor': <String, dynamic>{},
      'i_frame_create_instance': <String, dynamic>{},
      'i_frame_instance': <String, dynamic>{},
      'iframe': <String, dynamic>{},
      'init': <String, dynamic>{},
      'list_api_key_scopes_entry': <String, dynamic>{},
      'payment_iframe': <String, dynamic>{},
      'three_d_secure_auth': <String, dynamic>{},
      'three_d_secure_browser_init': <String, dynamic>{},
      'three_d_secure_status': <String, dynamic>{},
      'transaction_detail': <String, dynamic>{},
      'webhook': <String, dynamic>{},

    }
  };

  final Map<String, dynamic> entity = <String, dynamic>{
    'account_updater': <String, dynamic>{
      'fields': <dynamic>[],
      'name': 'account_updater',
      'op': <String, dynamic>{
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'record_id',
                    'orig': 'record_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'subscription_id',
                    'orig': 'subscription_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{subscription_id}',
                'records',
                '{record_id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'recordId': 'record_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'record_id',
                  'subscription_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'subscription_id',
                    'orig': 'subscription_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{subscription_id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'subscription_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
            'subscription',
          ],
          <dynamic>[
            'account',
            'subscription',
            'record',
          ],
        ],
      },
    },
    'account_updater_schedule': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'enabled',
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'name': 'periodDate',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'periodId',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'responseFormat',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'tokens',
          'req': true,
          'type': '`\$ARRAY`',
          'union': <String, dynamic>{
            'branches': 2,
            'count': 1,
            'depth': 3,
          },
        },
      ],
      'name': 'account_updater_schedule',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/account-updater/payconex/subscribe',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'payconex',
                'subscribe',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
        ],
      },
    },
    'account_updater_schedule_with_result': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'cards',
          'req': true,
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'createdAt',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'enabled',
          'op': <String, dynamic>{
            'list': <String, dynamic>{
              'req': true,
              'type': '`\$BOOLEAN`',
            },
          },
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'name': 'expiry',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'mostRecentUpdate',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'periodDate',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'periodId',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'responseFormat',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'token',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'tokens',
          'req': true,
          'type': '`\$ARRAY`',
          'union': <String, dynamic>{
            'branches': 2,
            'count': 1,
            'depth': 3,
          },
        },
        <String, dynamic>{
          'name': 'type',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'updatedAt',
          'req': true,
          'type': '`\$STRING`',
        },
      ],
      'name': 'account_updater_schedule_with_result',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/account-updater/pan/subscribe',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'pan',
                'subscribe',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'shieldconex',
                'subscribe',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                    'kind': 'param',
                    'name': 'schedule_id',
                    'orig': 'schedule_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'schedules',
                '{schedule_id}',
                'results',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'scheduleId': 'schedule_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'schedule_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
          <dynamic>[
            'account',
            'schedule',
          ],
        ],
      },
    },
    'account_updater_subscription_with_result': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'createdAt',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'enabled',
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'name': 'id',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'periodDate',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'periodId',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'records',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'responseFormat',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'templateRef',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'updatedAt',
          'type': '`\$STRING`',
        },
      ],
      'name': 'account_updater_subscription_with_result',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                    'kind': 'param',
                    'name': 'subscription_id',
                    'orig': 'subscription_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{subscription_id}',
                'pan',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'subscription_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                    'kind': 'param',
                    'name': 'subscription_id',
                    'orig': 'subscription_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{subscription_id}',
                'payconex',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'subscription_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                    'kind': 'param',
                    'name': 'subscription_id',
                    'orig': 'subscription_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{subscription_id}',
                'shieldconex',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'subscription_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                    'kind': 'param',
                    'name': 'subscription_id',
                    'orig': 'subscription_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{subscription_id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'subscription_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                    'kind': 'param',
                    'name': 'subscription_id',
                    'orig': 'subscription_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{subscription_id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'subscription_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
            'subscription',
          ],
        ],
      },
    },
    'account_updater_update': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'accountUpdaterScheduleRecordId',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'format',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'newExpiry',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'newToken',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'oldExpiry',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'oldToken',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'recurringSchedules',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'status',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'updateId',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'updatedAt',
          'type': '`\$STRING`',
        },
      ],
      'name': 'account_updater_update',
      'op': <String, dynamic>{
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'update_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{account}/account-updater/updates/{updateId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'updates',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'updateId': 'id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
        ],
      },
    },
    'api_key': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'accounts',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'enabled',
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'name': 'expiresAt',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'expiresIn',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'label',
          'op': <String, dynamic>{
            'create': <String, dynamic>{
              'req': true,
              'type': '`\$STRING`',
            },
          },
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'methods',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'scopes',
          'op': <String, dynamic>{
            'create': <String, dynamic>{
              'req': true,
              'type': '`\$ARRAY`',
            },
          },
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'secret',
          'type': '`\$STRING`',
        },
      ],
      'name': 'api_key',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/api-keys',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'api-keys',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 180000027666,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
                'query': <dynamic>[
                  <String, dynamic>{
                    'example': 25,
                    'kind': 'query',
                    'name': 'limit',
                    'orig': 'limit',
                    'type': '`\$INTEGER`',
                  },
                  <String, dynamic>{
                    'example': 5,
                    'kind': 'query',
                    'name': 'page',
                    'orig': 'page',
                    'type': '`\$INTEGER`',
                  },
                  <String, dynamic>{
                    'example': 'words to search',
                    'kind': 'query',
                    'name': 'query',
                    'orig': 'query',
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/api-keys',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'api-keys',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'limit',
                  'page',
                  'query',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 180000027666,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'api_d193148ac2624de7b43a191682a8822f',
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'resource_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/api-keys/{resourceId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'api-keys',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': 'id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 180000027666,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'api_d193148ac2624de7b43a191682a8822f',
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'resource_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{accountId}/api-keys/{resourceId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'api-keys',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': 'id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 180000027666,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'api_d193148ac2624de7b43a191682a8822f',
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'resource_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{accountId}/api-keys/{resourceId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'api-keys',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': 'id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
        ],
      },
    },
    'apple_pay_merchant_detail': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'domains',
          'req': true,
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'merchantUrl',
          'op': <String, dynamic>{
            'create': <String, dynamic>{
              'type': '`\$STRING`',
            },
          },
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'partnerMerchantName',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'payconexAccountId',
          'req': true,
          'type': '`\$STRING`',
        },
      ],
      'name': 'apple_pay_merchant_detail',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$INTEGER`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/applePay/enrollment',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'applePay',
                'enrollment',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$INTEGER`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/applePay/enrollment',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'applePay',
                'enrollment',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
        ],
      },
    },
    'apple_pay_session': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'displayName',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'display_name',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'domainName',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'epochTimestamp',
          'type': '`\$INTEGER`',
        },
        <String, dynamic>{
          'name': 'expiresAt',
          'type': '`\$INTEGER`',
        },
        <String, dynamic>{
          'name': 'merchantIdentifier',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'merchantSessionIdentifier',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'nonce',
          'type': '`\$INTEGER`',
        },
        <String, dynamic>{
          'name': 'operationalAnalyticsIdentifier',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'referrer',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'retries',
          'type': '`\$INTEGER`',
        },
        <String, dynamic>{
          'name': 'signature',
          'type': '`\$STRING`',
        },
      ],
      'name': 'apple_pay_session',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$INTEGER`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/applePay/session',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'applePay',
                'session',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
        ],
      },
    },
    'dynamic_descriptor': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'city',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'descriptor',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'name',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'state',
          'type': '`\$STRING`',
        },
      ],
      'name': 'dynamic_descriptor',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 180000027666,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/dynamic_descriptors',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'dynamic_descriptors',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 180000027666,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
                'query': <dynamic>[
                  <String, dynamic>{
                    'example': 25,
                    'kind': 'query',
                    'name': 'limit',
                    'orig': 'limit',
                    'type': '`\$INTEGER`',
                  },
                  <String, dynamic>{
                    'example': 5,
                    'kind': 'query',
                    'name': 'page',
                    'orig': 'page',
                    'type': '`\$INTEGER`',
                  },
                  <String, dynamic>{
                    'example': 'words to search',
                    'kind': 'query',
                    'name': 'query',
                    'orig': 'query',
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/dynamic_descriptors',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'dynamic_descriptors',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'limit',
                  'page',
                  'query',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 180000027666,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'ddesc_1669911404412ae74cd5eef8f463495d6b',
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/dynamic_descriptors/{id}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'dynamic_descriptors',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 180000027666,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'ddesc_1669911404412ae74cd5eef8f463495d6b',
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{accountId}/dynamic_descriptors/{id}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'dynamic_descriptors',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 180000027666,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'ddesc_1669911404412ae74cd5eef8f463495d6b',
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{accountId}/dynamic_descriptors/{id}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'dynamic_descriptors',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
        ],
      },
    },
    'i_frame_create_instance': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'amount',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'currency',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'customer',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'initializeTransaction',
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'name': 'label',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'language',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'reference',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'timeout',
          'type': '`\$NUMBER`',
        },
        <String, dynamic>{
          'name': 'tokens',
          'type': '`\$ARRAY`',
        },
      ],
      'name': 'i_frame_create_instance',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9',
                    'kind': 'param',
                    'name': 'payment_iframe_id',
                    'orig': 'iframe_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
                '{payment_iframe_id}',
                'instance',
                'init',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'iframeId': 'payment_iframe_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'payment_iframe_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
            'payment_iframe',
          ],
        ],
      },
    },
    'i_frame_instance': <String, dynamic>{
      'fields': <dynamic>[],
      'name': 'i_frame_instance',
      'op': <String, dynamic>{
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9',
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'iframe_instance_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9',
                    'kind': 'param',
                    'name': 'payment_iframe_id',
                    'orig': 'iframe_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
                '{payment_iframe_id}',
                'instance',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'iframeId': 'payment_iframe_id',
                  'iframeInstanceId': 'id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                  'payment_iframe_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
            'payment_iframe',
          ],
        ],
      },
    },
    'iframe': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'achSettings',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'allowedParentDomains',
          'op': <String, dynamic>{
            'list': <String, dynamic>{
              'type': '`\$ARRAY`',
            },
            'update': <String, dynamic>{
              'type': '`\$ARRAY`',
            },
          },
          'req': true,
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'allowedPaymentMethods',
          'op': <String, dynamic>{
            'list': <String, dynamic>{
              'type': '`\$ARRAY`',
            },
            'update': <String, dynamic>{
              'type': '`\$ARRAY`',
            },
          },
          'req': true,
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'cardSettings',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'clickToPaySettings',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'currency',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'label',
          'op': <String, dynamic>{
            'list': <String, dynamic>{
              'type': '`\$STRING`',
            },
            'update': <String, dynamic>{
              'type': '`\$STRING`',
            },
          },
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'language',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'timeout',
          'type': '`\$NUMBER`',
        },
      ],
      'name': 'iframe',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'ifr_d193148ac2624de7b43a191682a8822f',
                    'kind': 'param',
                    'name': 'iframe_id',
                    'orig': 'iframe_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
                '{iframe_id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'iframeId': 'iframe_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'iframe_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'ifr_d193148ac2624de7b43a191682a8822f',
                    'kind': 'param',
                    'name': 'iframe_id',
                    'orig': 'iframe_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
                '{iframe_id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'iframeId': 'iframe_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'iframe_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
          <dynamic>[
            'account',
            'payment_iframe',
          ],
        ],
      },
    },
    'init': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'customer',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'description',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'items',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'level2',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'level3',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'shippingAddress',
          'req': true,
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'trace',
          'type': '`\$OBJECT`',
        },
      ],
      'name': 'init',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/payments/init',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payments',
                'init',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
        ],
      },
    },
    'list_api_key_scopes_entry': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'category',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'description',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'enabled',
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'name': 'level',
          'type': '`\$INTEGER`',
        },
        <String, dynamic>{
          'name': 'scope',
          'type': '`\$STRING`',
        },
      ],
      'name': 'list_api_key_scopes_entry',
      'op': <String, dynamic>{
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{},
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/api-key-scopes',
              'parts': <dynamic>[
                'api',
                'v4',
                'api-key-scopes',
              ],
              'select': <String, dynamic>{},
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[],
      },
    },
    'payment_iframe': <String, dynamic>{
      'fields': <dynamic>[],
      'name': 'payment_iframe',
      'op': <String, dynamic>{
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'ifr_d193148ac2624de7b43a191682a8822f',
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'iframe_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'iframeId': 'id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
        ],
      },
    },
    'three_d_secure_auth': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'browser',
          'req': true,
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'card',
          'req': true,
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'customer',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'form',
          'type': '`\$ANY`',
        },
        <String, dynamic>{
          'name': 'purchase',
          'req': true,
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'responseCode',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'responseMessage',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'shipping',
          'req': true,
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'threeDSecureChallengeIndicator',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'trace',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'transactionID',
          'type': '`\$STRING`',
        },
      ],
      'name': 'three_d_secure_auth',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 'tds_23d0e53de3c64e94887116da65abc8ce',
                    'kind': 'param',
                    'name': '3_d_id',
                    'orig': 'resource_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                '3DS',
                '{3_d_id}',
                'browser-authenticate',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': '3_d_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  '3_d_id',
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
            '3_d',
          ],
        ],
      },
    },
    'three_d_secure_browser_init': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'acsResultUrl',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'acsUrl',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'cvv',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'expiry',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'pan',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'paymentDetailsReference',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'serverTransactionID',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'status',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'threeDSecureData',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'threeDSecureId',
          'type': '`\$STRING`',
        },
      ],
      'name': 'three_d_secure_browser_init',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/3DS/init-card-details',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                '3DS',
                'init-card-details',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
        ],
      },
    },
    'three_d_secure_status': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'error',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'info',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'serverTransactionID',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'status',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'threeDSecure',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'threeDSecureId',
          'type': '`\$STRING`',
        },
      ],
      'name': 'three_d_secure_status',
      'op': <String, dynamic>{
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 'tds_23d0e53de3c64e94887116da65abc8ce',
                    'kind': 'param',
                    'name': '3_d_id',
                    'orig': 'resource_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/3DS/{resourceId}/status',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                '3DS',
                '{3_d_id}',
                'status',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': '3_d_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  '3_d_id',
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
            '3_d',
          ],
        ],
      },
    },
    'transaction_detail': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'amounts',
          'req': true,
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'auth',
          'req': true,
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'card',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'customer',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'description',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'items',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'level2',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'level3',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'overrides',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'shippingAddress',
          'op': <String, dynamic>{
            'update': <String, dynamic>{
              'type': '`\$OBJECT`',
            },
          },
          'req': true,
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'status',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'timestamp',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'trace',
          'type': '`\$OBJECT`',
        },
      ],
      'name': 'transaction_detail',
      'op': <String, dynamic>{
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 1861,
                    'kind': 'param',
                    'name': 'transaction_id',
                    'orig': 'transaction_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/payments/{transactionId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payments',
                '{transaction_id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'transactionId': 'transaction_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'transaction_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 1861,
                    'kind': 'param',
                    'name': 'transaction_id',
                    'orig': 'transaction_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{accountId}/payments/{transactionId}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payments',
                '{transaction_id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'transactionId': 'transaction_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'transaction_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
            'payment',
          ],
        ],
      },
    },
    'webhook': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'event',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'url',
          'req': true,
          'type': '`\$STRING`',
        },
      ],
      'name': 'webhook',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/webhooks',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'webhooks',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': '120615523104',
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/webhooks',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'webhooks',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'wbh_d193148ac2624de7b43a191682a8822f',
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'webhook_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/webhooks/{webhookID}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'webhooks',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'webhookID': 'id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'wbh_d193148ac2624de7b43a191682a8822f',
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'webhook_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{accountId}/webhooks/{webhookID}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'webhooks',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'webhookID': 'id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'example': 120615523104,
                    'kind': 'param',
                    'name': 'account_id',
                    'orig': 'account_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                  <String, dynamic>{
                    'example': 'wbh_d193148ac2624de7b43a191682a8822f',
                    'kind': 'param',
                    'name': 'id',
                    'orig': 'webhook_id',
                    'reqd': true,
                    'type': '`\$STRING`',
                  },
                ],
              },
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{accountId}/webhooks/{webhookID}',
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'webhooks',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'webhookID': 'id',
                },
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            'account',
          ],
        ],
      },
    },
  };

  // The pipeline context carries the config as a plain map.
  Map<String, dynamic> toMap() => <String, dynamic>{
        'main': main,
        'feature': feature,
        'options': options,
        'entity': entity,
      };
}

final config = Config();
