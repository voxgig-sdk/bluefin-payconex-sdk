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
      'strict': true,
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
      'strict': true,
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
        'trace': false,
      },
      'optspec': <String, dynamic>{
        'now': '`\$FUNCTION`',
        'onEntry': '`\$FUNCTION`',
      },
      'strict': true,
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
      'strict': true,
      'transport': 'none',
    },
    'log': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
      },
      'optspec': <String, dynamic>{
        'level': '`\$STRING`',
        'logger': '`\$ANY`',
      },
      'strict': true,
      'transport': 'none',
    },
    'metrics': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
      },
      'optspec': <String, dynamic>{
        'now': '`\$FUNCTION`',
        'sink': '`\$FUNCTION`',
      },
      'strict': true,
      'transport': 'none',
    },
    'paging': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'afterVar': 'after',
        'cursorParam': 'cursor',
        'firstVar': 'first',
        'limitParam': 'limit',
        'next': 'auto',
        'pageParam': 'page',
        'startPage': 1,
      },
      'optspec': <String, dynamic>{
        'limit': '`\$NUMBER`',
        'ops': '`\$LIST`',
      },
      'strict': true,
      'transport': 'none',
    },
    'ratelimit': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'rate': 5,
      },
      'optspec': <String, dynamic>{
        'burst': '`\$NUMBER`',
        'now': '`\$FUNCTION`',
        'sleep': '`\$FUNCTION`',
      },
      'strict': true,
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
      'strict': true,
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
      'strict': true,
      'transport': 'none',
    },
    'test': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
      },
      'optspec': <String, dynamic>{
        'binary': '`\$MAP`',
        'entity': '`\$MAP`',
        'net': '`\$MAP`',
      },
      'strict': true,
      'transport': 'base',
    },
    'timeout': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'ms': 30000,
      },
      'optspec': <String, dynamic>{
        'clearTimer': '`\$FUNCTION`',
        'now': '`\$FUNCTION`',
        'setTimer': '`\$FUNCTION`',
      },
      'strict': true,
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
      'account': <String, dynamic>{},
      'account_updater_schedule_with_result': <String, dynamic>{},
      'account_updater_subscription_with_result': <String, dynamic>{},
      'account_updater_update': <String, dynamic>{},
      'api_key': <String, dynamic>{},
      'api_key_scope': <String, dynamic>{},
      'apple_pay_merchant_detail': <String, dynamic>{},
      'apple_pay_session': <String, dynamic>{},
      'dynamic_descriptor': <String, dynamic>{},
      'iframe': <String, dynamic>{},
      'iframe_instance': <String, dynamic>{},
      'n3_d': <String, dynamic>{},
      'record': <String, dynamic>{},
      'subscription': <String, dynamic>{},
      'three_d_secure_browser_authenticate': <String, dynamic>{},
      'three_d_secure_browser_init': <String, dynamic>{},
      'transaction_detail': <String, dynamic>{},
      'transaction_meta': <String, dynamic>{},
      'webhook': <String, dynamic>{},
    },
  };

  final Map<String, dynamic> entity = <String, dynamic>{
    'account': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
      'name': 'account',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/account-updater/pan/subscribe',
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
                  'var': 'id',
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{id}',
                'account-updater',
                'pan',
                'subscribe',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'id',
                },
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
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                ],
              },
              'select': <String, dynamic>{
                '\$action': 'account_updater_pan_subscribe',
                'exist': <dynamic>[
                  'id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/account-updater/payconex/subscribe',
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
                  'var': 'id',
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{id}',
                'account-updater',
                'payconex',
                'subscribe',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'id',
                },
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
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                ],
              },
              'select': <String, dynamic>{
                '\$action': 'account_updater_payconex_subscribe',
                'exist': <dynamic>[
                  'id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe',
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
                  'var': 'id',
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
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{id}',
                'account-updater',
                'shieldconex',
                'subscribe',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'id',
                },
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
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                ],
              },
              'select': <String, dynamic>{
                '\$action': 'account_updater_shieldconex_subscribe',
                'exist': <dynamic>[
                  'id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[],
      },
    },
    'account_updater_schedule_with_result': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'createdAt',
          'title': 'Created At',
          'type': '`\$STRING`',
          'req': true,
          'short': 'When this record was created',
          'format': 'date-time',
        },
        <String, dynamic>{
          'name': 'enabled',
          'title': 'Enabled',
          'type': '`\$BOOLEAN`',
          'req': true,
          'short': 'Whether this record is enabled or not',
        },
        <String, dynamic>{
          'name': 'expiry',
          'title': 'Expiry',
          'type': '`\$STRING`',
          'short': 'The card expiration of the record',
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
          'req': true,
          'short': 'The ID of this record',
          'readOnly': true,
          'format': 'uuid',
        },
        <String, dynamic>{
          'name': 'mostRecentUpdate',
          'title': 'Most Recent Update',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'token',
          'title': 'Token',
          'type': '`\$STRING`',
          'req': true,
          'short': 'The token that can be used to fetch the real PAN to be updated',
        },
        <String, dynamic>{
          'name': 'type',
          'title': 'Type',
          'type': '`\$STRING`',
          'req': true,
          'short': 'The formats that an Account Updater schedule can be created with, and that the values can be returned in.',
        },
        <String, dynamic>{
          'name': 'updatedAt',
          'title': 'Updated At',
          'type': '`\$STRING`',
          'req': true,
          'short': 'When this record was updated',
          'format': 'date-time',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
      'name': 'account_updater_schedule_with_result',
      'op': <String, dynamic>{
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body.records`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'account',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'schedule_id',
                    'orig': 'scheduleId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'schedule_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'account_updater_subscription_with_result': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'account_updater_pan_updates',
          'title': 'Account Updater Pan Updates',
          'type': '`\$ARRAY`',
          'short': 'Details about the subscription to create',
        },
        <String, dynamic>{
          'name': 'createdAt',
          'title': 'Created At',
          'type': '`\$STRING`',
          'short': 'When this schedule was created',
          'format': 'date-time',
        },
        <String, dynamic>{
          'name': 'enabled',
          'title': 'Enabled',
          'type': '`\$BOOLEAN`',
          'short': 'Whether this schedule is enabled or not',
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
          'short': 'The ID of the schedule',
        },
        <String, dynamic>{
          'name': 'periodDate',
          'title': 'Period Date',
          'type': '`\$STRING`',
          'short': 'The date that should be used to calculate when a schedule should run',
          'format': 'date',
        },
        <String, dynamic>{
          'name': 'periodId',
          'title': 'Period Id',
          'type': '`\$STRING`',
          'short': 'How often a specified action should happen.',
        },
        <String, dynamic>{
          'name': 'records',
          'title': 'Records',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'responseFormat',
          'title': 'Response Format',
          'type': '`\$STRING`',
          'short': 'The formats that an Account Updater schedule can be created with, and that the values can be returned in.',
        },
        <String, dynamic>{
          'name': 'templateRef',
          'title': 'Template Ref',
          'type': '`\$STRING`',
          'short': 'The ShieldConex template reference',
        },
        <String, dynamic>{
          'name': 'updatedAt',
          'title': 'Updated At',
          'type': '`\$STRING`',
          'short': 'When this record was last updated',
          'format': 'date-time',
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
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan',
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
              'transform': <String, dynamic>{
                'req': '`reqdata.account_updater_pan_updates`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'account',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'subscription_id',
                    'orig': 'subscriptionId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'account_updater_pan_updates',
                  'subscription_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex',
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
              'transform': <String, dynamic>{
                'req': '`reqdata.account_updater_token_updates`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'account',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'subscription_id',
                    'orig': 'subscriptionId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                  },
                ],
              },
              'select': <String, dynamic>{
                '\$action': 'payconex',
                'exist': <dynamic>[
                  'account_id',
                  'account_updater_token_updates',
                  'subscription_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex',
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
              'transform': <String, dynamic>{
                'req': '`reqdata.account_updater_shieldconex_updates`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'account',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'subscription_id',
                    'orig': 'subscriptionId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                  },
                ],
              },
              'select': <String, dynamic>{
                '\$action': 'shieldconex',
                'exist': <dynamic>[
                  'account_id',
                  'account_updater_shieldconex_updates',
                  'subscription_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
            '\$.main.kit.entity.subscription',
          ],
        ],
      },
    },
    'account_updater_update': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'accountUpdaterScheduleRecordId',
          'title': 'Account Updater Schedule Record Id',
          'type': '`\$STRING`',
          'short': 'The Account Updater Schedule record associated with this update',
        },
        <String, dynamic>{
          'name': 'format',
          'title': 'Format',
          'type': '`\$STRING`',
          'short': 'The formats that an Account Updater schedule can be created with, and that the values can be returned in.',
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
          'short': 'The ID of this specific update',
        },
        <String, dynamic>{
          'name': 'newExpiry',
          'title': 'New Expiry',
          'type': '`\$STRING`',
          'short': 'The new expiry that was fetched from the Account Updater',
        },
        <String, dynamic>{
          'name': 'newToken',
          'title': 'New Token',
          'type': '`\$STRING`',
          'short': 'The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)',
        },
        <String, dynamic>{
          'name': 'oldExpiry',
          'title': 'Old Expiry',
          'type': '`\$STRING`',
          'short': 'The old expiry from before the update happened',
        },
        <String, dynamic>{
          'name': 'oldToken',
          'title': 'Old Token',
          'type': '`\$STRING`',
          'short': 'The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)',
        },
        <String, dynamic>{
          'name': 'recurringSchedules',
          'title': 'Recurring Schedules',
          'type': '`\$ARRAY`',
          'short': 'The list of PayConex recurring schedules associated with this update',
        },
        <String, dynamic>{
          'name': 'status',
          'title': 'Status',
          'type': '`\$STRING`',
          'short': 'The status that was returned for a specific update request from the AccountUpdater Service.',
        },
        <String, dynamic>{
          'name': 'updateId',
          'title': 'Update Id',
          'type': '`\$STRING`',
          'short': 'The ID linking updates together',
        },
        <String, dynamic>{
          'name': 'updatedAt',
          'title': 'Updated At',
          'type': '`\$STRING`',
          'short': 'The time that the record was updated at',
          'format': 'date-time',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
      'name': 'account_updater_update',
      'op': <String, dynamic>{
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{account}/account-updater/updates/{updateId}',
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
                  'var': 'update_id',
                },
              ],
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'updates',
                '{update_id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'updateId': 'update_id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'account',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'update_id',
                    'orig': 'updateId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'update_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'api_key': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'accounts',
          'title': 'Accounts',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'enabled',
          'title': 'Enabled',
          'type': '`\$BOOLEAN`',
          'short': 'Indicates if the key is enabled.',
        },
        <String, dynamic>{
          'name': 'expiresAt',
          'title': 'Expires At',
          'type': '`\$STRING`',
          'short': 'Timestamp at which point this API Key will expire.',
          'format': 'date-time',
        },
        <String, dynamic>{
          'name': 'expiresIn',
          'title': 'Expires In',
          'type': '`\$STRING`',
          'short': 'How long this key should live for.',
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
          'short': 'The ID of this APIKey',
        },
        <String, dynamic>{
          'name': 'label',
          'title': 'Label',
          'type': '`\$STRING`',
          'op': <String, dynamic>{
            'create': <String, dynamic>{
              'req': true,
              'type': '`\$STRING`',
            },
          },
          'short': 'A word or short phrase that describes an API Key.',
        },
        <String, dynamic>{
          'name': 'methods',
          'title': 'Methods',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'scopes',
          'title': 'Scopes',
          'type': '`\$ARRAY`',
          'op': <String, dynamic>{
            'create': <String, dynamic>{
              'req': true,
              'type': '`\$ARRAY`',
            },
          },
        },
        <String, dynamic>{
          'name': 'secret',
          'title': 'Secret',
          'type': '`\$STRING`',
          'short': 'Secret Key.',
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
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/api-keys',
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
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/api-keys',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 180000027666,
                  },
                ],
                'query': <dynamic>[
                  <String, dynamic>{
                    'name': 'limit',
                    'orig': 'limit',
                    'type': '`\$INTEGER`',
                    'kind': 'query',
                    'example': 25,
                  },
                  <String, dynamic>{
                    'name': 'page',
                    'orig': 'page',
                    'type': '`\$INTEGER`',
                    'kind': 'query',
                    'example': 5,
                  },
                  <String, dynamic>{
                    'name': 'query',
                    'orig': 'query',
                    'type': '`\$STRING`',
                    'kind': 'query',
                    'example': 'words to search',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/api-keys/{resourceId}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 180000027666,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'resourceId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'api_d193148ac2624de7b43a191682a8822f',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{accountId}/api-keys/{resourceId}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 180000027666,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'resourceId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'api_d193148ac2624de7b43a191682a8822f',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{accountId}/api-keys/{resourceId}',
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
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 180000027666,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'resourceId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'api_d193148ac2624de7b43a191682a8822f',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'api_key_scope': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'category',
          'title': 'Category',
          'type': '`\$STRING`',
          'short': 'Scoped category',
        },
        <String, dynamic>{
          'name': 'description',
          'title': 'Description',
          'type': '`\$STRING`',
          'short': 'A short description for the scope',
        },
        <String, dynamic>{
          'name': 'enabled',
          'title': 'Enabled',
          'type': '`\$BOOLEAN`',
          'short': 'Indicates if the scope is enabled.',
        },
        <String, dynamic>{
          'name': 'level',
          'title': 'Level',
          'type': '`\$INTEGER`',
          'short': 'The scopes level.',
        },
        <String, dynamic>{
          'name': 'scope',
          'title': 'Scope',
          'type': '`\$STRING`',
          'short': '| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an…',
        },
      ],
      'name': 'api_key_scope',
      'op': <String, dynamic>{
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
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
              'parts': <dynamic>[
                'api',
                'v4',
                'api-key-scopes',
              ],
              'rename': <String, dynamic>{},
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{},
              'select': <String, dynamic>{},
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[],
      },
    },
    'apple_pay_merchant_detail': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'domains',
          'title': 'Domains',
          'type': '`\$ARRAY`',
          'req': true,
          'short': 'The list of domains registered with ApplePay',
        },
        <String, dynamic>{
          'name': 'merchantUrl',
          'title': 'Merchant Url',
          'type': '`\$STRING`',
          'req': true,
          'op': <String, dynamic>{
            'create': <String, dynamic>{
              'type': '`\$STRING`',
            },
          },
          'short': 'The Merchant URL',
        },
        <String, dynamic>{
          'name': 'partnerMerchantName',
          'title': 'Partner Merchant Name',
          'type': '`\$STRING`',
          'short': 'The display name of the merchant',
        },
        <String, dynamic>{
          'name': 'payconexAccountId',
          'title': 'Payconex Account Id',
          'type': '`\$STRING`',
          'req': true,
          'short': 'The Account ID of the account that made the request',
        },
      ],
      'name': 'apple_pay_merchant_detail',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/applePay/enrollment',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$INTEGER`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/applePay/enrollment',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$INTEGER`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'apple_pay_session': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'displayName',
          'title': 'Display Name',
          'type': '`\$STRING`',
          'short': 'The name that will be printed on the button',
        },
        <String, dynamic>{
          'name': 'display_name',
          'title': 'Display Name',
          'type': '`\$STRING`',
          'short': 'The name to be displayed on the payment sheet',
        },
        <String, dynamic>{
          'name': 'domainName',
          'title': 'Domain Name',
          'type': '`\$STRING`',
          'short': 'The domain that requested the payment session',
        },
        <String, dynamic>{
          'name': 'epochTimestamp',
          'title': 'Epoch Timestamp',
          'type': '`\$INTEGER`',
          'short': 'The timestamp for when the session was requested',
        },
        <String, dynamic>{
          'name': 'expiresAt',
          'title': 'Expires At',
          'type': '`\$INTEGER`',
          'short': 'When the session expires',
        },
        <String, dynamic>{
          'name': 'merchantIdentifier',
          'title': 'Merchant Identifier',
          'type': '`\$STRING`',
          'short': 'The Base64 representation of the merhchant identifier',
        },
        <String, dynamic>{
          'name': 'merchantSessionIdentifier',
          'title': 'Merchant Session Identifier',
          'type': '`\$STRING`',
          'short': 'The identifier for the current session',
        },
        <String, dynamic>{
          'name': 'nonce',
          'title': 'Nonce',
          'type': '`\$INTEGER`',
          'short': 'A unique nonce',
        },
        <String, dynamic>{
          'name': 'operationalAnalyticsIdentifier',
          'title': 'Operational Analytics Identifier',
          'type': '`\$STRING`',
          'short': 'Identifier for Apple Analytics',
        },
        <String, dynamic>{
          'name': 'referrer',
          'title': 'Referrer',
          'type': '`\$STRING`',
          'req': true,
          'short': 'The domain that the button will be loaded on',
        },
        <String, dynamic>{
          'name': 'retries',
          'title': 'Retries',
          'type': '`\$INTEGER`',
          'short': 'The number of retries',
        },
        <String, dynamic>{
          'name': 'signature',
          'title': 'Signature',
          'type': '`\$STRING`',
          'short': 'The signature returned by Apple',
        },
      ],
      'name': 'apple_pay_session',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/applePay/session',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$INTEGER`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'dynamic_descriptor': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'city',
          'title': 'City',
          'type': '`\$STRING`',
          'op': <String, dynamic>{
            'create': <String, dynamic>{
              'req': true,
              'type': '`\$STRING`',
            },
          },
          'short': 'City for the dynamic descriptor',
        },
        <String, dynamic>{
          'name': 'descriptor',
          'title': 'Descriptor',
          'type': '`\$STRING`',
          'op': <String, dynamic>{
            'create': <String, dynamic>{
              'req': true,
              'type': '`\$STRING`',
            },
          },
          'short': 'Descriptor content',
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
          'short': 'The Alphanumeric ID of the dynamic descriptor',
          'readOnly': true,
        },
        <String, dynamic>{
          'name': 'name',
          'title': 'Name',
          'type': '`\$STRING`',
          'op': <String, dynamic>{
            'create': <String, dynamic>{
              'req': true,
              'type': '`\$STRING`',
            },
          },
          'short': 'Name of the dynamic descriptor',
        },
        <String, dynamic>{
          'name': 'state',
          'title': 'State',
          'type': '`\$STRING`',
          'op': <String, dynamic>{
            'create': <String, dynamic>{
              'req': true,
              'type': '`\$STRING`',
            },
          },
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
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/dynamic_descriptors',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 180000027666,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/dynamic_descriptors',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 180000027666,
                  },
                ],
                'query': <dynamic>[
                  <String, dynamic>{
                    'name': 'limit',
                    'orig': 'limit',
                    'type': '`\$INTEGER`',
                    'kind': 'query',
                    'example': 25,
                  },
                  <String, dynamic>{
                    'name': 'page',
                    'orig': 'page',
                    'type': '`\$INTEGER`',
                    'kind': 'query',
                    'example': 5,
                  },
                  <String, dynamic>{
                    'name': 'query',
                    'orig': 'query',
                    'type': '`\$STRING`',
                    'kind': 'query',
                    'example': 'words to search',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/dynamic_descriptors/{id}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 180000027666,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'ddesc_1669911404412ae74cd5eef8f463495d6b',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{accountId}/dynamic_descriptors/{id}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 180000027666,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'ddesc_1669911404412ae74cd5eef8f463495d6b',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{accountId}/dynamic_descriptors/{id}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 180000027666,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'ddesc_1669911404412ae74cd5eef8f463495d6b',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'iframe': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'achSettings',
          'title': 'Ach Settings',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'allowedParentDomains',
          'title': 'Allowed Parent Domains',
          'type': '`\$ARRAY`',
          'req': true,
          'op': <String, dynamic>{
            'list': <String, dynamic>{
              'type': '`\$ARRAY`',
            },
            'update': <String, dynamic>{
              'type': '`\$ARRAY`',
            },
          },
          'short': 'Only load the iframe if the parent page\'s domain matches one of the values.',
        },
        <String, dynamic>{
          'name': 'allowedPaymentMethods',
          'title': 'Allowed Payment Methods',
          'type': '`\$ARRAY`',
          'req': true,
          'op': <String, dynamic>{
            'list': <String, dynamic>{
              'type': '`\$ARRAY`',
            },
            'update': <String, dynamic>{
              'type': '`\$ARRAY`',
            },
          },
        },
        <String, dynamic>{
          'name': 'cardSettings',
          'title': 'Card Settings',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'clickToPaySettings',
          'title': 'Click To Pay Settings',
          'type': '`\$OBJECT`',
          'short': 'Settings for Click to Pay',
        },
        <String, dynamic>{
          'name': 'currency',
          'title': 'Currency',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
          'format': 'uuid',
        },
        <String, dynamic>{
          'name': 'label',
          'title': 'Label',
          'type': '`\$STRING`',
          'req': true,
          'op': <String, dynamic>{
            'list': <String, dynamic>{
              'type': '`\$STRING`',
            },
            'update': <String, dynamic>{
              'type': '`\$STRING`',
            },
          },
          'short': 'A word or short phrase that describes the iframe instance.',
        },
        <String, dynamic>{
          'name': 'language',
          'title': 'Language',
          'type': '`\$STRING`',
          'short': 'The language to render the payment form in',
        },
        <String, dynamic>{
          'name': 'timeout',
          'title': 'Timeout',
          'type': '`\$NUMBER`',
          'short': 'timeout in seconds',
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
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe',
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
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'iframe_id',
                    'orig': 'iframeId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'ifr_d193148ac2624de7b43a191682a8822f',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'iframe_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'iframe_id',
                    'orig': 'iframeId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'ifr_d193148ac2624de7b43a191682a8822f',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'iframe_id',
                ],
              },
              'credential': 'unspecified',
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}',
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
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'iframe_id',
                    'orig': 'iframeId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'ifr_d193148ac2624de7b43a191682a8822f',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'iframe_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'iframe_instance': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'amount',
          'title': 'Amount',
          'type': '`\$STRING`',
          'short': 'The amount that the payment iFrame is for',
        },
        <String, dynamic>{
          'name': 'currency',
          'title': 'Currency',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'customer',
          'title': 'Customer',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'initializeTransaction',
          'title': 'Initialize Transaction',
          'type': '`\$BOOLEAN`',
          'short': 'Make a tranaction init in the background',
        },
        <String, dynamic>{
          'name': 'label',
          'title': 'Label',
          'type': '`\$STRING`',
          'req': true,
          'short': 'A word or short phrase that describes the iframe instance.',
        },
        <String, dynamic>{
          'name': 'language',
          'title': 'Language',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'reference',
          'title': 'Reference',
          'type': '`\$STRING`',
          'short': 'Merchant reference.',
        },
        <String, dynamic>{
          'name': 'timeout',
          'title': 'Timeout',
          'type': '`\$NUMBER`',
          'short': 'timeout in seconds',
        },
        <String, dynamic>{
          'name': 'tokens',
          'title': 'Tokens',
          'type': '`\$ARRAY`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
      'name': 'iframe_instance',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init',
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
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'payment_iframe_id',
                    'orig': 'iframeId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'payment_iframe_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'iframeInstanceId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9',
                  },
                  <String, dynamic>{
                    'name': 'payment_iframe_id',
                    'orig': 'iframeId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                  'payment_iframe_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'n3_d': <String, dynamic>{
      'fields': <dynamic>[],
      'name': 'n3_d',
      'op': <String, dynamic>{
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/3DS/{resourceId}/status',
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
                  'var': 'resource_id',
                },
                <String, dynamic>{
                  'lit': 'status',
                },
              ],
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                '3DS',
                '{resource_id}',
                'status',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': 'resource_id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                  <String, dynamic>{
                    'name': 'resource_id',
                    'orig': 'resourceId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'tds_23d0e53de3c64e94887116da65abc8ce',
                  },
                ],
              },
              'select': <String, dynamic>{
                '\$action': 'status',
                'exist': <dynamic>[
                  'account_id',
                  'resource_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'record': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
      'name': 'record',
      'op': <String, dynamic>{
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}',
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
                  'var': 'id',
                },
              ],
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{subscription_id}',
                'records',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'recordId': 'id',
                  'subscriptionId': 'subscription_id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'account',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'recordId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'subscription_id',
                    'orig': 'subscriptionId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                  'subscription_id',
                ],
              },
              'credential': 'unspecified',
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
            '\$.main.kit.entity.subscription',
          ],
        ],
      },
    },
    'subscription': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'createdAt',
          'title': 'Created At',
          'type': '`\$STRING`',
          'short': 'When this schedule was created',
          'format': 'date-time',
        },
        <String, dynamic>{
          'name': 'enabled',
          'title': 'Enabled',
          'type': '`\$BOOLEAN`',
          'short': 'Whether this schedule is enabled or not',
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
          'short': 'The ID of the schedule',
        },
        <String, dynamic>{
          'name': 'periodDate',
          'title': 'Period Date',
          'type': '`\$STRING`',
          'short': 'The date that should be used to calculate when a schedule should run',
          'format': 'date',
        },
        <String, dynamic>{
          'name': 'periodId',
          'title': 'Period Id',
          'type': '`\$STRING`',
          'short': 'How often a specified action should happen.',
        },
        <String, dynamic>{
          'name': 'records',
          'title': 'Records',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'responseFormat',
          'title': 'Response Format',
          'type': '`\$STRING`',
          'short': 'The formats that an Account Updater schedule can be created with, and that the values can be returned in.',
        },
        <String, dynamic>{
          'name': 'templateRef',
          'title': 'Template Ref',
          'type': '`\$STRING`',
          'short': 'The ShieldConex template reference',
        },
        <String, dynamic>{
          'name': 'updatedAt',
          'title': 'Updated At',
          'type': '`\$STRING`',
          'short': 'When this record was last updated',
          'format': 'date-time',
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
      'name': 'subscription',
      'op': <String, dynamic>{
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}',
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
                  'var': 'id',
                },
              ],
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'account',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'subscriptionId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}',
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
                  'var': 'id',
                },
              ],
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'account',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'subscriptionId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}',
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
                  'var': 'id',
                },
              ],
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                'account-updater',
                'subscriptions',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'account': 'account_id',
                  'subscriptionId': 'id',
                },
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
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'account',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'subscriptionId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'css_42ffe2fd59e74d719970f1c966430323',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'three_d_secure_browser_authenticate': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'browser',
          'title': 'Browser',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'card',
          'title': 'Card',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'challenge',
          'title': 'Challenge',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'customer',
          'title': 'Customer',
          'type': <dynamic>[
            '`\$ONE`',
            <dynamic>[
              '`\$OBJECT`',
              '`\$NULL`',
            ],
          ],
        },
        <String, dynamic>{
          'name': 'purchase',
          'title': 'Purchase',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'serverTransactionID',
          'title': 'Server Transaction Id',
          'type': '`\$STRING`',
          'short': 'server transaction id',
        },
        <String, dynamic>{
          'name': 'shipping',
          'title': 'Shipping',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'status',
          'title': 'Status',
          'type': '`\$STRING`',
          'short': '3DS Internal status',
        },
        <String, dynamic>{
          'name': 'threeDSecureChallengeIndicator',
          'title': 'Three D Secure Challenge Indicator',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'threeDSecureId',
          'title': 'Three D Secure Id',
          'type': '`\$STRING`',
          'short': '3DSecure transaction id',
        },
        <String, dynamic>{
          'name': 'trace',
          'title': 'Trace',
          'type': '`\$OBJECT`',
        },
      ],
      'name': 'three_d_secure_browser_authenticate',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate',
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
                  'var': 'resource_id',
                },
                <String, dynamic>{
                  'lit': 'browser-authenticate',
                },
              ],
              'parts': <dynamic>[
                'api',
                'v4',
                'accounts',
                '{account_id}',
                '3DS',
                '{resource_id}',
                'browser-authenticate',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'accountId': 'account_id',
                  'resourceId': 'resource_id',
                },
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
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                  <String, dynamic>{
                    'name': 'resource_id',
                    'orig': 'resourceId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'tds_23d0e53de3c64e94887116da65abc8ce',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'resource_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'three_d_secure_browser_init': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'acsResultUrl',
          'title': 'Acs Result Url',
          'type': <dynamic>[
            '`\$ONE`',
            <dynamic>[
              '`\$STRING`',
              '`\$NULL`',
            ],
          ],
          'short': 'acs result checker url',
        },
        <String, dynamic>{
          'name': 'acsUrl',
          'title': 'Acs Url',
          'type': <dynamic>[
            '`\$ONE`',
            <dynamic>[
              '`\$STRING`',
              '`\$NULL`',
            ],
          ],
          'short': 'acs url',
        },
        <String, dynamic>{
          'name': 'cvv',
          'title': 'Cvv',
          'type': '`\$STRING`',
          'format': 'number',
        },
        <String, dynamic>{
          'name': 'expiry',
          'title': 'Expiry',
          'type': '`\$STRING`',
          'req': true,
          'short': 'The expiration date of the card',
        },
        <String, dynamic>{
          'name': 'pan',
          'title': 'Pan',
          'type': '`\$STRING`',
          'req': true,
          'format': 'number',
        },
        <String, dynamic>{
          'name': 'paymentDetailsReference',
          'title': 'Payment Details Reference',
          'type': '`\$STRING`',
          'short': 'This is a reference to your payment details, separate to your Bluefin Payment token reference',
        },
        <String, dynamic>{
          'name': 'serverTransactionID',
          'title': 'Server Transaction Id',
          'type': '`\$STRING`',
          'short': 'server transaction id',
        },
        <String, dynamic>{
          'name': 'status',
          'title': 'Status',
          'type': '`\$STRING`',
          'short': '3DS Internal status',
        },
        <String, dynamic>{
          'name': 'threeDSecureData',
          'title': 'Three D Secure Data',
          'type': '`\$STRING`',
          'short': 'Acs method base 64 encoded url and token',
        },
        <String, dynamic>{
          'name': 'threeDSecureId',
          'title': 'Three D Secure Id',
          'type': '`\$STRING`',
          'short': '3DSecure transaction id',
        },
      ],
      'name': 'three_d_secure_browser_init',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/3DS/init-card-details',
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
              'transform': <String, dynamic>{
                'req': <String, dynamic>{
                  'cvv': '`reqdata.cvv`',
                  'expiry': '`reqdata.expiry`',
                  'pan': '`reqdata.pan`',
                },
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'transaction_detail': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'amounts',
          'title': 'Amounts',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'auth',
          'title': 'Auth',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'card',
          'title': 'Card',
          'type': '`\$OBJECT`',
          'short': 'Details about the card used for the transaction',
        },
        <String, dynamic>{
          'name': 'customer',
          'title': 'Customer',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'description',
          'title': 'Description',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
          'short': 'Transaction id.',
        },
        <String, dynamic>{
          'name': 'items',
          'title': 'Items',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'level2',
          'title': 'Level2',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'level3',
          'title': 'Level3',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'overrides',
          'title': 'Overrides',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'shippingAddress',
          'title': 'Shipping Address',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'status',
          'title': 'Status',
          'type': '`\$STRING`',
          'req': true,
          'short': 'The status of the transaction | Status | Description | | ------------- | --------------------------------------------- | | `APPROVED` | The transaction was approved | | `DECLINED` | The transaction was declined | | `FAILED` | ???',
        },
        <String, dynamic>{
          'name': 'timestamp',
          'title': 'Timestamp',
          'type': '`\$STRING`',
          'format': 'date-time',
        },
        <String, dynamic>{
          'name': 'trace',
          'title': 'Trace',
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
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/payments/{transactionId}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                  <String, dynamic>{
                    'name': 'transaction_id',
                    'orig': 'transactionId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 1861,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'transaction_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{accountId}/payments/{transactionId}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                  <String, dynamic>{
                    'name': 'transaction_id',
                    'orig': 'transactionId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 1861,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'transaction_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'transaction_meta': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'customer',
          'title': 'Customer',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'description',
          'title': 'Description',
          'type': '`\$STRING`',
        },
        <String, dynamic>{
          'name': 'items',
          'title': 'Items',
          'type': '`\$ARRAY`',
        },
        <String, dynamic>{
          'name': 'level2',
          'title': 'Level2',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'level3',
          'title': 'Level3',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'shippingAddress',
          'title': 'Shipping Address',
          'type': '`\$OBJECT`',
        },
        <String, dynamic>{
          'name': 'trace',
          'title': 'Trace',
          'type': '`\$OBJECT`',
        },
      ],
      'name': 'transaction_meta',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/payments/init',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
          ],
        ],
      },
    },
    'webhook': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'event',
          'title': 'Event',
          'type': '`\$STRING`',
          'req': true,
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
          'format': 'uuid',
        },
        <String, dynamic>{
          'name': 'url',
          'title': 'Url',
          'type': '`\$STRING`',
          'req': true,
          'short': 'Where we should sent a notification about updates',
          'format': 'url',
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
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/v4/accounts/{accountId}/webhooks',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/webhooks',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': '120615523104',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/v4/accounts/{accountId}/webhooks/{webhookID}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'webhookID',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'wbh_d193148ac2624de7b43a191682a8822f',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/v4/accounts/{accountId}/webhooks/{webhookID}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'webhookID',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'wbh_d193148ac2624de7b43a191682a8822f',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'PATCH',
              'orig': '/api/v4/accounts/{accountId}/webhooks/{webhookID}',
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
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'account_id',
                    'orig': 'accountId',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 120615523104,
                  },
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'webhookID',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                    'example': 'wbh_d193148ac2624de7b43a191682a8822f',
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'account_id',
                  'id',
                ],
              },
              'credential': 'unspecified',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            '\$.main.kit.entity.account',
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
