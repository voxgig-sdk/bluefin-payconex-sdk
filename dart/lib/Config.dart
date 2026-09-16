import 'feature/base/BaseFeature.dart';
import 'feature/audit/AuditFeature.dart';
import 'feature/clienttrack/ClienttrackFeature.dart';
import 'feature/debug/DebugFeature.dart';
import 'feature/idempotency/IdempotencyFeature.dart';
import 'feature/log/LogFeature.dart';
import 'feature/metrics/MetricsFeature.dart';
import 'feature/paging/PagingFeature.dart';
import 'feature/ratelimit/RatelimitFeature.dart';
import 'feature/retry/RetryFeature.dart';
import 'feature/telemetry/TelemetryFeature.dart';
import 'feature/test/TestFeature.dart';
import 'feature/timeout/TimeoutFeature.dart';



// ignore: non_constant_identifier_names
final Map<String, BaseFeature Function()> FEATURE_CLASS = {
    'audit': () => AuditFeature(),
  'clienttrack': () => ClienttrackFeature(),
  'debug': () => DebugFeature(),
  'idempotency': () => IdempotencyFeature(),
  'log': () => LogFeature(),
  'metrics': () => MetricsFeature(),
  'paging': () => PagingFeature(),
  'ratelimit': () => RatelimitFeature(),
  'retry': () => RetryFeature(),
  'telemetry': () => TelemetryFeature(),
  'test': () => TestFeature(),
  'timeout': () => TimeoutFeature(),

};

// Per-feature plugin DEFINITIONS (voxgig/plugin `Definition` values), from
// the model's active plugin groups. A feature that takes a `plugins` option
// (secrets over sekreto) reads its own entry; a feature with no plugins has
// none. The named `show` imports above make each definition statically
// reachable, so an SDK carries exactly the plugin libraries its model
// selects - the same leanness the old side-effect registry bought, without
// a registry.
//
// Emitted UNCONDITIONALLY, empty when no group is active: SecretsFeature
// imports this name, and the feature source can be present in a tree whose
// model selects no plugin group at all. An emission conditional on the map
// having entries would make that tree fail `dart analyze`.
//
// ignore: non_constant_identifier_names
final Map<String, List<dynamic>> FEATURE_PLUGINS = <String, List<dynamic>>{
  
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

  // False for a feature added at runtime via options.extend (station's
  // adopt path) - the constructor uses this to skip makeFeature for names
  // no generated class backs.
  bool hasFeature(String fn) => null != FEATURE_CLASS[fn];

  final Map<String, dynamic> main = <String, dynamic>{
    'name': 'BluefinPayconex',
        'slug': 'bluefin-payconex',
    'version': '0.1.1',
    'target': 'dart',

  };

  final Map<String, dynamic> feature = <String, dynamic>{
        'audit': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'actor': 'anonymous',
        'max': 1000,
      },
      'optspec': <String, dynamic>{
        'now': '`\$FUNCTION`',
        'sink': '`\$FUNCTION`',
      },
      'strict': false,
      'transport': 'none',
    },
    'clienttrack': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'clientVersion': '0.0.1',
      },
      'optspec': <String, dynamic>{
        'clientName': '`\$STRING`',
        'clientVersion': '`\$STRING`',
        'headers': '`\$MAP`',
        'idgen': '`\$FUNCTION`',
        'sessionId': '`\$STRING`',
      },
      'strict': false,
      'transport': 'none',
    },
    'debug': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'max': 100,
        'redact': <dynamic>[
          'authorization',
          'cookie',
          'set-cookie',
          'api-key',
          'apikey',
          'x-api-key',
          'idempotency-key',
        ],
      },
      'optspec': <String, dynamic>{
        'now': '`\$FUNCTION`',
        'onEntry': '`\$FUNCTION`',
      },
      'strict': false,
      'transport': 'none',
    },
    'idempotency': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'header': 'Idempotency-Key',
        'methods': <dynamic>[
          'POST',
          'PUT',
          'PATCH',
          'DELETE',
        ],
        'ops': <dynamic>[
          'create',
          'update',
          'remove',
        ],
      },
      'optspec': <String, dynamic>{
        'keygen': '`\$FUNCTION`',
      },
      'strict': false,
      'transport': 'none',
    },
    'log': <String, dynamic>{
      'options': <String, dynamic>{
        'active': true,
      },
      'optspec': <String, dynamic>{
        'level': '`\$STRING`',
        'logger': '`\$ANY`',
      },
      'strict': false,
      'transport': 'none',
    },
    'metrics': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
      },
      'optspec': <String, dynamic>{
        'now': '`\$FUNCTION`',
      },
      'strict': false,
      'transport': 'none',
    },
    'paging': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'afterVar': 'after',
        'cursorParam': 'cursor',
        'firstVar': 'first',
        'limitParam': 'limit',
        'pageParam': 'page',
        'startPage': 1,
      },
      'optspec': <String, dynamic>{
        'limit': '`\$NUMBER`',
        'ops': '`\$LIST`',
      },
      'strict': false,
      'transport': 'none',
    },
    'ratelimit': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'burst': 5,
        'rate': 5,
      },
      'optspec': <String, dynamic>{
        'now': '`\$FUNCTION`',
        'sleep': '`\$FUNCTION`',
      },
      'strict': false,
      'transport': 'wrap',
    },
    'retry': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'factor': 2,
        'maxDelay': 2000,
        'minDelay': 50,
        'retries': 2,
        'statuses': <dynamic>[
          408,
          425,
          429,
          500,
          502,
          503,
          504,
        ],
      },
      'optspec': <String, dynamic>{
        'jitter': '`\$BOOLEAN`',
        'sleep': '`\$FUNCTION`',
      },
      'strict': false,
      'transport': 'wrap',
    },
    'telemetry': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
      },
      'optspec': <String, dynamic>{
        'exporter': '`\$FUNCTION`',
        'headers': '`\$MAP`',
        'idgen': '`\$FUNCTION`',
        'now': '`\$FUNCTION`',
      },
      'strict': false,
      'transport': 'none',
    },
    'test': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
      },
      'optspec': <String, dynamic>{
        'entity': '`\$MAP`',
        'net': '`\$MAP`',
      },
      'strict': false,
      'transport': 'base',
    },
    'timeout': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'ms': 30000,
      },
      'optspec': <String, dynamic>{
        'clearTimer': '`\$FUNCTION`',
        'setTimer': '`\$FUNCTION`',
      },
      'strict': false,
      'transport': 'wrap',
    },

  };

  // Rendered whole from the canonical config definition rather than assembled
  // slot by slot. Assembling it here meant `options.server` - the OpenAPI
  // server-variable defaults - was simply absent from this branch, so a
  // templated server URL produced a different config either side of the
  // threshold.
  final Map<String, dynamic> options = <String, dynamic>{
    'base': 'https://api.payconex.net/',
    'auth': <String, dynamic>{
      'prefix': 'Basic',
      'basic': true,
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
    },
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'recordId': 'record_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'subscriptions',
                },
                <String, dynamic>{
                  'var': 'subscription_id',
                },
                <String, dynamic>{
                  'lit': 'records',
                },
                <String, dynamic>{
                  'var': 'record_id',
                },
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'subscriptions',
                },
                <String, dynamic>{
                  'var': 'subscription_id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{subscription_id}',
              ],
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
          'short': 'Whether the schedule is enabled or disabled',
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'format': 'date',
          'name': 'periodDate',
          'short': 'The date that should be used for calculating when a token should be sent to card_sync',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'periodId',
          'req': true,
          'short': 'How often a specified action should happen.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'responseFormat',
          'short': 'The formats that an Account Updater schedule can be created with, and that the values can be returned in.',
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'payconex',
                },
                <String, dynamic>{
                  'lit': 'subscribe',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'enabled': '`reqdata.enabled`',
                  'periodDate': '`reqdata.period_date`',
                  'periodId': '`reqdata.period_id`',
                  'responseFormat': '`reqdata.response_format`',
                  'tokens': '`reqdata.token`',
                },
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'payconex',
                'subscribe',
              ],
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
          'format': 'date-time',
          'name': 'createdAt',
          'req': true,
          'short': 'When this record was created',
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
          'short': 'Whether the schedule is enabled or disabled',
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'name': 'expiry',
          'short': 'The card expiration of the record',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'format': 'uuid',
          'name': 'id',
          'readOnly': true,
          'req': true,
          'short': 'The ID of this record',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'mostRecentUpdate',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'format': 'date',
          'name': 'periodDate',
          'short': 'The date that should be used for calculating when a token should be sent to card_sync',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'periodId',
          'req': true,
          'short': 'How often a specified action should happen.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'responseFormat',
          'short': 'The formats that an Account Updater schedule can be created with, and that the values can be returned in.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'token',
          'req': true,
          'short': 'The token that can be used to fetch the real PAN to be updated',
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
          'short': 'The formats that an Account Updater schedule can be created with, and that the values can be returned in.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'format': 'date-time',
          'name': 'updatedAt',
          'req': true,
          'short': 'When this record was updated',
          'type': '`\$STRING`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'pan',
                },
                <String, dynamic>{
                  'lit': 'subscribe',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'cards': '`reqdata.card`',
                  'enabled': '`reqdata.enabled`',
                  'periodDate': '`reqdata.period_date`',
                  'periodId': '`reqdata.period_id`',
                  'responseFormat': '`reqdata.response_format`',
                },
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'pan',
                'subscribe',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'shieldconex',
                },
                <String, dynamic>{
                  'lit': 'subscribe',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'enabled': '`reqdata.enabled`',
                  'periodDate': '`reqdata.period_date`',
                  'periodId': '`reqdata.period_id`',
                  'responseFormat': '`reqdata.response_format`',
                  'tokens': '`reqdata.token`',
                },
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'shieldconex',
                'subscribe',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'scheduleId': 'schedule_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'schedules',
                },
                <String, dynamic>{
                  'var': 'schedule_id',
                },
                <String, dynamic>{
                  'lit': 'results',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'schedule_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body.records`',
              },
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
          'format': 'date-time',
          'name': 'createdAt',
          'short': 'When this schedule was created',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'enabled',
          'short': 'Whether this schedule is enabled or not',
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'name': 'id',
          'short': 'The ID of the schedule',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'format': 'date',
          'name': 'periodDate',
          'short': 'The date that should be used to calculate when a schedule should run',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'periodId',
          'short': 'How often a specified action should happen.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'records',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'responseFormat',
          'short': 'The formats that an Account Updater schedule can be created with, and that the values can be returned in.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'templateRef',
          'short': 'The ShieldConex template reference',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'format': 'date-time',
          'name': 'updatedAt',
          'short': 'When this record was last updated',
          'type': '`\$STRING`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'subscriptions',
                },
                <String, dynamic>{
                  'var': 'subscription_id',
                },
                <String, dynamic>{
                  'lit': 'pan',
                },
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'subscriptions',
                },
                <String, dynamic>{
                  'var': 'subscription_id',
                },
                <String, dynamic>{
                  'lit': 'payconex',
                },
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'subscriptions',
                },
                <String, dynamic>{
                  'var': 'subscription_id',
                },
                <String, dynamic>{
                  'lit': 'shieldconex',
                },
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'subscriptions',
                },
                <String, dynamic>{
                  'var': 'subscription_id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{subscription_id}',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'subscriptions',
                },
                <String, dynamic>{
                  'var': 'subscription_id',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'subscription_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'enabled': '`reqdata.enabled`',
                  'periodDate': '`reqdata.period_date`',
                  'periodId': '`reqdata.period_id`',
                  'responseFormat': '`reqdata.response_format`',
                },
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{subscription_id}',
              ],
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
          'short': 'The Account Updater Schedule record associated with this update',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'format',
          'short': 'The formats that an Account Updater schedule can be created with, and that the values can be returned in.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'short': 'The ID of this specific update',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'newExpiry',
          'short': 'The new expiry that was fetched from the Account Updater',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'newToken',
          'short': 'The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'oldExpiry',
          'short': 'The old expiry from before the update happened',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'oldToken',
          'short': 'The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'recurringSchedules',
          'short': 'The list of PayConex recurring schedules associated with this update',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'status',
          'short': 'The status that was returned for a specific update request from the AccountUpdater Service.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'updateId',
          'short': 'The ID linking updates together',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'format': 'date-time',
          'name': 'updatedAt',
          'short': 'The time that the record was updated at',
          'type': '`\$STRING`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'updateId': 'id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'account-updater',
                },
                <String, dynamic>{
                  'lit': 'updates',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'updates',
                '{id}',
              ],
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
          'short': 'Indicates if the key is enabled.',
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'format': 'date-time',
          'name': 'expiresAt',
          'short': 'Timestamp at which point this API Key will expire.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'expiresIn',
          'short': 'How long this key should live for.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'short': 'The ID of this APIKey',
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
          'short': 'A word or short phrase that describes an API Key.',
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
          'short': 'Secret Key.',
          'type': '`\$STRING`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'api-keys',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'accounts': '`reqdata.account`',
                  'enabled': '`reqdata.enabled`',
                  'expiresAt': '`reqdata.expires_at`',
                  'expiresIn': '`reqdata.expires_in`',
                  'label': '`reqdata.label`',
                  'methods': '`reqdata.method`',
                  'scopes': '`reqdata.scope`',
                },
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'api-keys',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'api-keys',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'api-keys',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': 'id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'api-keys',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'api-keys',
                '{id}',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': 'id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'api-keys',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'api-keys',
                '{id}',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': 'id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'api-keys',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'accounts': '`reqdata.account`',
                  'enabled': '`reqdata.enabled`',
                  'expiresAt': '`reqdata.expires_at`',
                  'expiresIn': '`reqdata.expires_in`',
                  'label': '`reqdata.label`',
                  'methods': '`reqdata.method`',
                  'scopes': '`reqdata.scope`',
                },
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'api-keys',
                '{id}',
              ],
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
          'short': 'The list of domains registered with ApplePay',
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
          'short': 'The Merchant URL',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'partnerMerchantName',
          'short': 'The display name of the merchant',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'payconexAccountId',
          'req': true,
          'short': 'The Account ID of the account that made the request',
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'applePay',
                },
                <String, dynamic>{
                  'lit': 'enrollment',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'applePay',
                'enrollment',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'applePay',
                },
                <String, dynamic>{
                  'lit': 'enrollment',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body.domains`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'applePay',
                'enrollment',
              ],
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
          'short': 'The name that will be printed on the button',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'display_name',
          'short': 'The name to be displayed on the payment sheet',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'domainName',
          'short': 'The domain that requested the payment session',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'epochTimestamp',
          'short': 'The timestamp for when the session was requested',
          'type': '`\$INTEGER`',
        },
        <String, dynamic>{
          'name': 'expiresAt',
          'short': 'When the session expires',
          'type': '`\$INTEGER`',
        },
        <String, dynamic>{
          'name': 'merchantIdentifier',
          'short': 'The Base64 representation of the merhchant identifier',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'merchantSessionIdentifier',
          'short': 'The identifier for the current session',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'nonce',
          'short': 'A unique nonce',
          'type': '`\$INTEGER`',
        },
        <String, dynamic>{
          'name': 'operationalAnalyticsIdentifier',
          'short': 'Identifier for Apple Analytics',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'referrer',
          'req': true,
          'short': 'The domain that the button will be loaded on',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'retries',
          'short': 'The number of retries',
          'type': '`\$INTEGER`',
        },
        <String, dynamic>{
          'name': 'signature',
          'short': 'The signature returned by Apple',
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'applePay',
                },
                <String, dynamic>{
                  'lit': 'session',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'applePay',
                'session',
              ],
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
          'short': 'City for the dynamic descriptor',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'descriptor',
          'short': 'Descriptor content',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'readOnly': true,
          'short': 'The Alphanumeric ID of the dynamic descriptor',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'name',
          'short': 'Name of the dynamic descriptor',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'state',
          'type': '`\$STRING`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'dynamic_descriptors',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'dynamic_descriptors',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'dynamic_descriptors',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'dynamic_descriptors',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'dynamic_descriptors',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'dynamic_descriptors',
                '{id}',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'dynamic_descriptors',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'dynamic_descriptors',
                '{id}',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'dynamic_descriptors',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'dynamic_descriptors',
                '{id}',
              ],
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
          'short': 'The amount that the payment iFrame is for',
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
          'short': 'Make a tranaction init in the background',
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'name': 'label',
          'req': true,
          'short': 'A word or short phrase that describes the iframe instance.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'language',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'reference',
          'short': 'Merchant reference.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'timeout',
          'short': 'timeout in seconds',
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'iframeId': 'payment_iframe_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'payment-iframe',
                },
                <String, dynamic>{
                  'var': 'payment_iframe_id',
                },
                <String, dynamic>{
                  'lit': 'instance',
                },
                <String, dynamic>{
                  'lit': 'init',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'payment_iframe_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'amount': '`reqdata.amount`',
                  'currency': '`reqdata.currency`',
                  'customer': '`reqdata.customer`',
                  'initializeTransaction': '`reqdata.initialize_transaction`',
                  'label': '`reqdata.label`',
                  'language': '`reqdata.language`',
                  'reference': '`reqdata.reference`',
                  'timeout': '`reqdata.timeout`',
                  'tokens': '`reqdata.token`',
                },
                'res': '`body`',
              },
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
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'id',
          'type': '`\$STRING`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'iframeId': 'payment_iframe_id',
                  'iframeInstanceId': 'id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'payment-iframe',
                },
                <String, dynamic>{
                  'var': 'payment_iframe_id',
                },
                <String, dynamic>{
                  'lit': 'instance',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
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
          'short': 'Only load the iframe if the parent page\'s domain matches one of the values.',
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
          'short': 'Settings for Click to Pay',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'currency',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'format': 'uuid',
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
          'short': 'A word or short phrase that describes the iframe instance.',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'language',
          'short': 'The language to render the payment form in',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'timeout',
          'short': 'timeout in seconds',
          'type': '`\$NUMBER`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'payment-iframe',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'achSettings': '`reqdata.ach_setting`',
                  'allowedParentDomains': '`reqdata.allowed_parent_domain`',
                  'allowedPaymentMethods': '`reqdata.allowed_payment_method`',
                  'cardSettings': '`reqdata.card_setting`',
                  'clickToPaySettings': '`reqdata.click_to_pay_setting`',
                  'currency': '`reqdata.currency`',
                  'label': '`reqdata.label`',
                  'language': '`reqdata.language`',
                  'timeout': '`reqdata.timeout`',
                },
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'payment-iframe',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'iframeId': 'iframe_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'payment-iframe',
                },
                <String, dynamic>{
                  'var': 'iframe_id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
                '{iframe_id}',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'iframeId': 'iframe_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'payment-iframe',
                },
                <String, dynamic>{
                  'var': 'iframe_id',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'iframe_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'achSettings': '`reqdata.ach_setting`',
                  'allowedParentDomains': '`reqdata.allowed_parent_domain`',
                  'allowedPaymentMethods': '`reqdata.allowed_payment_method`',
                  'cardSettings': '`reqdata.card_setting`',
                  'clickToPaySettings': '`reqdata.click_to_pay_setting`',
                  'currency': '`reqdata.currency`',
                  'label': '`reqdata.label`',
                  'language': '`reqdata.language`',
                  'timeout': '`reqdata.timeout`',
                },
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
                '{iframe_id}',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'payments',
                },
                <String, dynamic>{
                  'lit': 'init',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payments',
                'init',
              ],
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
          'short': 'Scoped category',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'description',
          'short': 'A short description for the scope',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'enabled',
          'short': 'Indicates if the scope is enabled.',
          'type': '`\$BOOLEAN`',
        },
        <String, dynamic>{
          'name': 'level',
          'short': 'The scopes level.',
          'type': '`\$INTEGER`',
        },
        <String, dynamic>{
          'name': 'scope',
          'short': '| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account…',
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
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'api-key-scopes',
                },
              ],
              'select': <String, dynamic>{},
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'api-key-scopes',
              ],
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[],
      },
    },
    'payment_iframe': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'id',
          'type': '`\$STRING`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'iframeId': 'id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'payment-iframe',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payment-iframe',
                '{id}',
              ],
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
          'short': 'Response code',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'responseMessage',
          'short': 'Response Message',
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
          'short': '3D Secure Id',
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': '3_d_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': '3DS',
                },
                <String, dynamic>{
                  'var': '3_d_id',
                },
                <String, dynamic>{
                  'lit': 'browser-authenticate',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  '3_d_id',
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'browser': '`reqdata.browser`',
                  'card': '`reqdata.card`',
                  'customer': '`reqdata.customer`',
                  'purchase': '`reqdata.purchase`',
                  'shipping': '`reqdata.shipping`',
                  'threeDSecureChallengeIndicator': '`reqdata.three_d_secure_challenge_indicator`',
                  'trace': '`reqdata.trace`',
                },
                'res': '`body.challenge`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                '3DS',
                '{3_d_id}',
                'browser-authenticate',
              ],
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
          'short': 'acs result checker url',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'acsUrl',
          'short': 'acs url',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'format': 'number',
          'name': 'cvv',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'expiry',
          'req': true,
          'short': 'The expiration date of the card',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'format': 'number',
          'name': 'pan',
          'req': true,
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'paymentDetailsReference',
          'short': 'This is a reference to your payment details, separate to your Bluefin Payment token reference',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'serverTransactionID',
          'short': 'server transaction id',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'status',
          'short': '3DS Internal status',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'threeDSecureData',
          'short': 'Acs method base 64 encoded url and token',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'threeDSecureId',
          'short': '3DSecure transaction id',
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': '3DS',
                },
                <String, dynamic>{
                  'lit': 'init-card-details',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'cvv': '`reqdata.cvv`',
                  'expiry': '`reqdata.expiry`',
                  'pan': '`reqdata.pan`',
                },
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                '3DS',
                'init-card-details',
              ],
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
          'short': 'server transaction id',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'status',
          'short': '3DS Internal status',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'threeDSecure',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'threeDSecureId',
          'short': '3DSecure transaction id',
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': '3_d_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': '3DS',
                },
                <String, dynamic>{
                  'var': '3_d_id',
                },
                <String, dynamic>{
                  'lit': 'status',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                '3DS',
                '{3_d_id}',
                'status',
              ],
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
          'short': 'Details about the card used for the transaction',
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
          'short': 'Transaction id.',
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
          'short': 'The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'format': 'date-time',
          'name': 'timestamp',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'trace',
          'type': '`\$OBJECT`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'transactionId': 'transaction_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'payments',
                },
                <String, dynamic>{
                  'var': 'transaction_id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payments',
                '{transaction_id}',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'transactionId': 'transaction_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'payments',
                },
                <String, dynamic>{
                  'var': 'transaction_id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'payments',
                '{transaction_id}',
              ],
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
          'format': 'uuid',
          'name': 'id',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'format': 'url',
          'name': 'url',
          'req': true,
          'short': 'Where we should sent a notification about updates',
          'type': '`\$STRING`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'webhooks',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'webhooks',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'webhooks',
                },
              ],
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'webhooks',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'webhookID': 'id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'webhooks',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'webhooks',
                '{id}',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'webhookID': 'id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'webhooks',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'webhooks',
                '{id}',
              ],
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
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'webhookID': 'id',
                },
              },
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'v4',
                },
                <String, dynamic>{
                  'lit': 'accounts',
                },
                <String, dynamic>{
                  'var': 'account_id',
                },
                <String, dynamic>{
                  'lit': 'webhooks',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'webhooks',
                '{id}',
              ],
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
