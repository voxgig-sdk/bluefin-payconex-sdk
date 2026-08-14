<?php
declare(strict_types=1);

// BluefinPayconex SDK configuration

class BluefinPayconexConfig
{
    /** @var array<string,mixed>|null */
    private static ?array $shared_config = null;

    /**
     * Return the process-wide config, built once on first use. The SDK reads
     * the config on every request and never writes to it, so one instance is
     * shared by every client rather than rebuilt per client.
     *
     * PHP arrays are copy-on-write, so callers that do mutate the result get
     * their own copy and cannot disturb the shared one.
     */
    public static function shared_config(): array
    {
        if (self::$shared_config === null) {
            self::$shared_config = self::make_config();
        }
        return self::$shared_config;
    }

    /**
     * Build a fresh, fully materialised config array. Every call rebuilds the
     * whole structure, so prefer shared_config unless you need a private copy.
     */
    public static function make_config(): array
    {
        return [
            "main" => [
                "name" => "BluefinPayconex",
            ],
            "feature" => [
                "test" => [
          'options' => [
            'active' => false,
          ],
        ],
            ],
            "options" => [
                "base" => "https://api.payconex.net/",
                "auth" => [
                    "prefix" => "Basic",
                ],
                "headers" => [
          'content-type' => 'application/json',
        ],
                "entity" => [
                    "account_updater" => [],
                    "account_updater_schedule" => [],
                    "account_updater_schedule_with_result" => [],
                    "account_updater_subscription_with_result" => [],
                    "account_updater_update" => [],
                    "api_key" => [],
                    "apple_pay_merchant_detail" => [],
                    "apple_pay_session" => [],
                    "dynamic_descriptor" => [],
                    "i_frame_create_instance" => [],
                    "i_frame_instance" => [],
                    "iframe" => [],
                    "init" => [],
                    "list_api_key_scopes_entry" => [],
                    "payment_iframe" => [],
                    "three_d_secure_auth" => [],
                    "three_d_secure_browser_init" => [],
                    "three_d_secure_status" => [],
                    "transaction_detail" => [],
                    "webhook" => [],
                ],
            ],
            "entity" => [
        'account_updater' => [
          'fields' => [],
          'name' => 'account_updater',
          'op' => [
            'remove' => [
              'input' => 'data',
              'name' => 'remove',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'record_id',
                        'orig' => 'record_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'subscription_id',
                        'orig' => 'subscription_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'DELETE',
                  'orig' => '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/records/{recordId}',
                  'parts' => [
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
                  'rename' => [
                    'param' => [
                      'account' => 'account_id',
                      'recordId' => 'record_id',
                      'subscriptionId' => 'subscription_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'record_id',
                      'subscription_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'subscription_id',
                        'orig' => 'subscription_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'DELETE',
                  'orig' => '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'account-updater',
                    'subscriptions',
                    '{subscription_id}',
                  ],
                  'rename' => [
                    'param' => [
                      'account' => 'account_id',
                      'subscriptionId' => 'subscription_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'subscription_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
                'subscription',
              ],
              [
                'account',
                'subscription',
                'record',
              ],
            ],
          ],
        ],
        'account_updater_schedule' => [
          'fields' => [
            [
              'name' => 'enabled',
              'type' => '`$BOOLEAN`',
            ],
            [
              'name' => 'periodDate',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'periodId',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'responseFormat',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'tokens',
              'req' => true,
              'type' => '`$ARRAY`',
              'union' => [
                'branches' => 2,
                'count' => 1,
                'depth' => 3,
              ],
            ],
          ],
          'name' => 'account_updater_schedule',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/account-updater/payconex/subscribe',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'account-updater',
                    'payconex',
                    'subscribe',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
            ],
          ],
        ],
        'account_updater_schedule_with_result' => [
          'fields' => [
            [
              'name' => 'cards',
              'req' => true,
              'type' => '`$ARRAY`',
            ],
            [
              'name' => 'createdAt',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'enabled',
              'op' => [
                'list' => [
                  'req' => true,
                  'type' => '`$BOOLEAN`',
                ],
              ],
              'type' => '`$BOOLEAN`',
            ],
            [
              'name' => 'expiry',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'id',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'mostRecentUpdate',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'periodDate',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'periodId',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'responseFormat',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'token',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'tokens',
              'req' => true,
              'type' => '`$ARRAY`',
              'union' => [
                'branches' => 2,
                'count' => 1,
                'depth' => 3,
              ],
            ],
            [
              'name' => 'type',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'updatedAt',
              'req' => true,
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'account_updater_schedule_with_result',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/account-updater/pan/subscribe',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'account-updater',
                    'pan',
                    'subscribe',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/account-updater/shieldconex/subscribe',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'account-updater',
                    'shieldconex',
                    'subscribe',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'list' => [
              'input' => 'data',
              'name' => 'list',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'css_42ffe2fd59e74d719970f1c966430323',
                        'kind' => 'param',
                        'name' => 'schedule_id',
                        'orig' => 'schedule_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{account}/account-updater/schedules/{scheduleId}/results',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'account-updater',
                    'schedules',
                    '{schedule_id}',
                    'results',
                  ],
                  'rename' => [
                    'param' => [
                      'account' => 'account_id',
                      'scheduleId' => 'schedule_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'schedule_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
              [
                'account',
                'schedule',
              ],
            ],
          ],
        ],
        'account_updater_subscription_with_result' => [
          'fields' => [
            [
              'name' => 'createdAt',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'enabled',
              'type' => '`$BOOLEAN`',
            ],
            [
              'name' => 'id',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'periodDate',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'periodId',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'records',
              'type' => '`$ARRAY`',
            ],
            [
              'name' => 'responseFormat',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'templateRef',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'updatedAt',
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'account_updater_subscription_with_result',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'css_42ffe2fd59e74d719970f1c966430323',
                        'kind' => 'param',
                        'name' => 'subscription_id',
                        'orig' => 'subscription_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/pan',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'account-updater',
                    'subscriptions',
                    '{subscription_id}',
                    'pan',
                  ],
                  'rename' => [
                    'param' => [
                      'account' => 'account_id',
                      'subscriptionId' => 'subscription_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'subscription_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'css_42ffe2fd59e74d719970f1c966430323',
                        'kind' => 'param',
                        'name' => 'subscription_id',
                        'orig' => 'subscription_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/payconex',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'account-updater',
                    'subscriptions',
                    '{subscription_id}',
                    'payconex',
                  ],
                  'rename' => [
                    'param' => [
                      'account' => 'account_id',
                      'subscriptionId' => 'subscription_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'subscription_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'css_42ffe2fd59e74d719970f1c966430323',
                        'kind' => 'param',
                        'name' => 'subscription_id',
                        'orig' => 'subscription_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}/shieldconex',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'account-updater',
                    'subscriptions',
                    '{subscription_id}',
                    'shieldconex',
                  ],
                  'rename' => [
                    'param' => [
                      'account' => 'account_id',
                      'subscriptionId' => 'subscription_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'subscription_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'load' => [
              'input' => 'data',
              'name' => 'load',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'css_42ffe2fd59e74d719970f1c966430323',
                        'kind' => 'param',
                        'name' => 'subscription_id',
                        'orig' => 'subscription_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'account-updater',
                    'subscriptions',
                    '{subscription_id}',
                  ],
                  'rename' => [
                    'param' => [
                      'account' => 'account_id',
                      'subscriptionId' => 'subscription_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'subscription_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'update' => [
              'input' => 'data',
              'name' => 'update',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'css_42ffe2fd59e74d719970f1c966430323',
                        'kind' => 'param',
                        'name' => 'subscription_id',
                        'orig' => 'subscription_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'PATCH',
                  'orig' => '/api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'account-updater',
                    'subscriptions',
                    '{subscription_id}',
                  ],
                  'rename' => [
                    'param' => [
                      'account' => 'account_id',
                      'subscriptionId' => 'subscription_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'subscription_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
                'subscription',
              ],
            ],
          ],
        ],
        'account_updater_update' => [
          'fields' => [
            [
              'name' => 'accountUpdaterScheduleRecordId',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'format',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'id',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'newExpiry',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'newToken',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'oldExpiry',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'oldToken',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'recurringSchedules',
              'type' => '`$ARRAY`',
            ],
            [
              'name' => 'status',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'updateId',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'updatedAt',
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'account_updater_update',
          'op' => [
            'load' => [
              'input' => 'data',
              'name' => 'load',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'update_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{account}/account-updater/updates/{updateId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'account-updater',
                    'updates',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'account' => 'account_id',
                      'updateId' => 'id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
            ],
          ],
        ],
        'api_key' => [
          'fields' => [
            [
              'name' => 'accounts',
              'type' => '`$ARRAY`',
            ],
            [
              'name' => 'enabled',
              'type' => '`$BOOLEAN`',
            ],
            [
              'name' => 'expiresAt',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'expiresIn',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'id',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'label',
              'op' => [
                'create' => [
                  'req' => true,
                  'type' => '`$STRING`',
                ],
              ],
              'type' => '`$STRING`',
            ],
            [
              'name' => 'methods',
              'type' => '`$ARRAY`',
            ],
            [
              'name' => 'scopes',
              'op' => [
                'create' => [
                  'req' => true,
                  'type' => '`$ARRAY`',
                ],
              ],
              'type' => '`$ARRAY`',
            ],
            [
              'name' => 'secret',
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'api_key',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/api-keys',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'api-keys',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'list' => [
              'input' => 'data',
              'name' => 'list',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 180000027666,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                    'query' => [
                      [
                        'example' => 25,
                        'kind' => 'query',
                        'name' => 'limit',
                        'orig' => 'limit',
                        'type' => '`$INTEGER`',
                      ],
                      [
                        'example' => 5,
                        'kind' => 'query',
                        'name' => 'page',
                        'orig' => 'page',
                        'type' => '`$INTEGER`',
                      ],
                      [
                        'example' => 'words to search',
                        'kind' => 'query',
                        'name' => 'query',
                        'orig' => 'query',
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/api-keys',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'api-keys',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'limit',
                      'page',
                      'query',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'load' => [
              'input' => 'data',
              'name' => 'load',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 180000027666,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'api_d193148ac2624de7b43a191682a8822f',
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'resource_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/api-keys/{resourceId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'api-keys',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'resourceId' => 'id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'remove' => [
              'input' => 'data',
              'name' => 'remove',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 180000027666,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'api_d193148ac2624de7b43a191682a8822f',
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'resource_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'DELETE',
                  'orig' => '/api/v4/accounts/{accountId}/api-keys/{resourceId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'api-keys',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'resourceId' => 'id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'update' => [
              'input' => 'data',
              'name' => 'update',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 180000027666,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'api_d193148ac2624de7b43a191682a8822f',
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'resource_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'PATCH',
                  'orig' => '/api/v4/accounts/{accountId}/api-keys/{resourceId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'api-keys',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'resourceId' => 'id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
            ],
          ],
        ],
        'apple_pay_merchant_detail' => [
          'fields' => [
            [
              'name' => 'domains',
              'req' => true,
              'type' => '`$ARRAY`',
            ],
            [
              'name' => 'merchantUrl',
              'op' => [
                'create' => [
                  'type' => '`$STRING`',
                ],
              ],
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'partnerMerchantName',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'payconexAccountId',
              'req' => true,
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'apple_pay_merchant_detail',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$INTEGER`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/applePay/enrollment',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'applePay',
                    'enrollment',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'list' => [
              'input' => 'data',
              'name' => 'list',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$INTEGER`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/applePay/enrollment',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'applePay',
                    'enrollment',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
            ],
          ],
        ],
        'apple_pay_session' => [
          'fields' => [
            [
              'name' => 'displayName',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'display_name',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'domainName',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'epochTimestamp',
              'type' => '`$INTEGER`',
            ],
            [
              'name' => 'expiresAt',
              'type' => '`$INTEGER`',
            ],
            [
              'name' => 'merchantIdentifier',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'merchantSessionIdentifier',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'nonce',
              'type' => '`$INTEGER`',
            ],
            [
              'name' => 'operationalAnalyticsIdentifier',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'referrer',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'retries',
              'type' => '`$INTEGER`',
            ],
            [
              'name' => 'signature',
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'apple_pay_session',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$INTEGER`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/applePay/session',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'applePay',
                    'session',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
            ],
          ],
        ],
        'dynamic_descriptor' => [
          'fields' => [
            [
              'name' => 'city',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'descriptor',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'id',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'name',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'state',
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'dynamic_descriptor',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 180000027666,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/dynamic_descriptors',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'dynamic_descriptors',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'list' => [
              'input' => 'data',
              'name' => 'list',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 180000027666,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                    'query' => [
                      [
                        'example' => 25,
                        'kind' => 'query',
                        'name' => 'limit',
                        'orig' => 'limit',
                        'type' => '`$INTEGER`',
                      ],
                      [
                        'example' => 5,
                        'kind' => 'query',
                        'name' => 'page',
                        'orig' => 'page',
                        'type' => '`$INTEGER`',
                      ],
                      [
                        'example' => 'words to search',
                        'kind' => 'query',
                        'name' => 'query',
                        'orig' => 'query',
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/dynamic_descriptors',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'dynamic_descriptors',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'limit',
                      'page',
                      'query',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'load' => [
              'input' => 'data',
              'name' => 'load',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 180000027666,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'ddesc_1669911404412ae74cd5eef8f463495d6b',
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/dynamic_descriptors/{id}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'dynamic_descriptors',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'remove' => [
              'input' => 'data',
              'name' => 'remove',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 180000027666,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'ddesc_1669911404412ae74cd5eef8f463495d6b',
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'DELETE',
                  'orig' => '/api/v4/accounts/{accountId}/dynamic_descriptors/{id}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'dynamic_descriptors',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'update' => [
              'input' => 'data',
              'name' => 'update',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 180000027666,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'ddesc_1669911404412ae74cd5eef8f463495d6b',
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'PATCH',
                  'orig' => '/api/v4/accounts/{accountId}/dynamic_descriptors/{id}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'dynamic_descriptors',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
            ],
          ],
        ],
        'i_frame_create_instance' => [
          'fields' => [
            [
              'name' => 'amount',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'currency',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'customer',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'initializeTransaction',
              'type' => '`$BOOLEAN`',
            ],
            [
              'name' => 'label',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'language',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'reference',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'timeout',
              'type' => '`$NUMBER`',
            ],
            [
              'name' => 'tokens',
              'type' => '`$ARRAY`',
            ],
          ],
          'name' => 'i_frame_create_instance',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9',
                        'kind' => 'param',
                        'name' => 'payment_iframe_id',
                        'orig' => 'iframe_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'payment-iframe',
                    '{payment_iframe_id}',
                    'instance',
                    'init',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'iframeId' => 'payment_iframe_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'payment_iframe_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
                'payment_iframe',
              ],
            ],
          ],
        ],
        'i_frame_instance' => [
          'fields' => [],
          'name' => 'i_frame_instance',
          'op' => [
            'load' => [
              'input' => 'data',
              'name' => 'load',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9',
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'iframe_instance_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9',
                        'kind' => 'param',
                        'name' => 'payment_iframe_id',
                        'orig' => 'iframe_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'payment-iframe',
                    '{payment_iframe_id}',
                    'instance',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'iframeId' => 'payment_iframe_id',
                      'iframeInstanceId' => 'id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                      'payment_iframe_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
                'payment_iframe',
              ],
            ],
          ],
        ],
        'iframe' => [
          'fields' => [
            [
              'name' => 'achSettings',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'allowedParentDomains',
              'op' => [
                'list' => [
                  'type' => '`$ARRAY`',
                ],
                'update' => [
                  'type' => '`$ARRAY`',
                ],
              ],
              'req' => true,
              'type' => '`$ARRAY`',
            ],
            [
              'name' => 'allowedPaymentMethods',
              'op' => [
                'list' => [
                  'type' => '`$ARRAY`',
                ],
                'update' => [
                  'type' => '`$ARRAY`',
                ],
              ],
              'req' => true,
              'type' => '`$ARRAY`',
            ],
            [
              'name' => 'cardSettings',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'clickToPaySettings',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'currency',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'id',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'label',
              'op' => [
                'list' => [
                  'type' => '`$STRING`',
                ],
                'update' => [
                  'type' => '`$STRING`',
                ],
              ],
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'language',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'timeout',
              'type' => '`$NUMBER`',
            ],
          ],
          'name' => 'iframe',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/payment-iframe',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'payment-iframe',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'list' => [
              'input' => 'data',
              'name' => 'list',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/payment-iframe',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'payment-iframe',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'load' => [
              'input' => 'data',
              'name' => 'load',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'ifr_d193148ac2624de7b43a191682a8822f',
                        'kind' => 'param',
                        'name' => 'iframe_id',
                        'orig' => 'iframe_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'payment-iframe',
                    '{iframe_id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'iframeId' => 'iframe_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'iframe_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'update' => [
              'input' => 'data',
              'name' => 'update',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'ifr_d193148ac2624de7b43a191682a8822f',
                        'kind' => 'param',
                        'name' => 'iframe_id',
                        'orig' => 'iframe_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'PATCH',
                  'orig' => '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'payment-iframe',
                    '{iframe_id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'iframeId' => 'iframe_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'iframe_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
              [
                'account',
                'payment_iframe',
              ],
            ],
          ],
        ],
        'init' => [
          'fields' => [
            [
              'name' => 'customer',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'description',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'items',
              'type' => '`$ARRAY`',
            ],
            [
              'name' => 'level2',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'level3',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'shippingAddress',
              'req' => true,
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'trace',
              'type' => '`$OBJECT`',
            ],
          ],
          'name' => 'init',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/payments/init',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'payments',
                    'init',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
            ],
          ],
        ],
        'list_api_key_scopes_entry' => [
          'fields' => [
            [
              'name' => 'category',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'description',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'enabled',
              'type' => '`$BOOLEAN`',
            ],
            [
              'name' => 'level',
              'type' => '`$INTEGER`',
            ],
            [
              'name' => 'scope',
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'list_api_key_scopes_entry',
          'op' => [
            'list' => [
              'input' => 'data',
              'name' => 'list',
              'points' => [
                [
                  'args' => [],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/api-key-scopes',
                  'parts' => [
                    'api',
                    'v4',
                    'api-key-scopes',
                  ],
                  'select' => [],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [],
          ],
        ],
        'payment_iframe' => [
          'fields' => [],
          'name' => 'payment_iframe',
          'op' => [
            'remove' => [
              'input' => 'data',
              'name' => 'remove',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'ifr_d193148ac2624de7b43a191682a8822f',
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'iframe_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'DELETE',
                  'orig' => '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'payment-iframe',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'iframeId' => 'id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
            ],
          ],
        ],
        'three_d_secure_auth' => [
          'fields' => [
            [
              'name' => 'browser',
              'req' => true,
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'card',
              'req' => true,
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'customer',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'form',
              'type' => '`$ANY`',
            ],
            [
              'name' => 'purchase',
              'req' => true,
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'responseCode',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'responseMessage',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'shipping',
              'req' => true,
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'threeDSecureChallengeIndicator',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'trace',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'transactionID',
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'three_d_secure_auth',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 'tds_23d0e53de3c64e94887116da65abc8ce',
                        'kind' => 'param',
                        'name' => '3_d_id',
                        'orig' => 'resource_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    '3DS',
                    '{3_d_id}',
                    'browser-authenticate',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'resourceId' => '3_d_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      '3_d_id',
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
                '3_d',
              ],
            ],
          ],
        ],
        'three_d_secure_browser_init' => [
          'fields' => [
            [
              'name' => 'acsResultUrl',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'acsUrl',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'cvv',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'expiry',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'pan',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'paymentDetailsReference',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'serverTransactionID',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'status',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'threeDSecureData',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'threeDSecureId',
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'three_d_secure_browser_init',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/3DS/init-card-details',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    '3DS',
                    'init-card-details',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
            ],
          ],
        ],
        'three_d_secure_status' => [
          'fields' => [
            [
              'name' => 'error',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'info',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'serverTransactionID',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'status',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'threeDSecure',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'threeDSecureId',
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'three_d_secure_status',
          'op' => [
            'load' => [
              'input' => 'data',
              'name' => 'load',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 'tds_23d0e53de3c64e94887116da65abc8ce',
                        'kind' => 'param',
                        'name' => '3_d_id',
                        'orig' => 'resource_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/3DS/{resourceId}/status',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    '3DS',
                    '{3_d_id}',
                    'status',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'resourceId' => '3_d_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      '3_d_id',
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
                '3_d',
              ],
            ],
          ],
        ],
        'transaction_detail' => [
          'fields' => [
            [
              'name' => 'amounts',
              'req' => true,
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'auth',
              'req' => true,
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'card',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'customer',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'description',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'id',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'items',
              'type' => '`$ARRAY`',
            ],
            [
              'name' => 'level2',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'level3',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'overrides',
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'shippingAddress',
              'op' => [
                'update' => [
                  'type' => '`$OBJECT`',
                ],
              ],
              'req' => true,
              'type' => '`$OBJECT`',
            ],
            [
              'name' => 'status',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'timestamp',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'trace',
              'type' => '`$OBJECT`',
            ],
          ],
          'name' => 'transaction_detail',
          'op' => [
            'load' => [
              'input' => 'data',
              'name' => 'load',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 1861,
                        'kind' => 'param',
                        'name' => 'transaction_id',
                        'orig' => 'transaction_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/payments/{transactionId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'payments',
                    '{transaction_id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'transactionId' => 'transaction_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'transaction_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'update' => [
              'input' => 'data',
              'name' => 'update',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 1861,
                        'kind' => 'param',
                        'name' => 'transaction_id',
                        'orig' => 'transaction_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'PATCH',
                  'orig' => '/api/v4/accounts/{accountId}/payments/{transactionId}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'payments',
                    '{transaction_id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'transactionId' => 'transaction_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'transaction_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
                'payment',
              ],
            ],
          ],
        ],
        'webhook' => [
          'fields' => [
            [
              'name' => 'event',
              'req' => true,
              'type' => '`$STRING`',
            ],
            [
              'name' => 'id',
              'type' => '`$STRING`',
            ],
            [
              'name' => 'url',
              'req' => true,
              'type' => '`$STRING`',
            ],
          ],
          'name' => 'webhook',
          'op' => [
            'create' => [
              'input' => 'data',
              'name' => 'create',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'POST',
                  'orig' => '/api/v4/accounts/{accountId}/webhooks',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'webhooks',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'list' => [
              'input' => 'data',
              'name' => 'list',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => '120615523104',
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/webhooks',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'webhooks',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'load' => [
              'input' => 'data',
              'name' => 'load',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'wbh_d193148ac2624de7b43a191682a8822f',
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'webhook_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'GET',
                  'orig' => '/api/v4/accounts/{accountId}/webhooks/{webhookID}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'webhooks',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'webhookID' => 'id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'remove' => [
              'input' => 'data',
              'name' => 'remove',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'wbh_d193148ac2624de7b43a191682a8822f',
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'webhook_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'DELETE',
                  'orig' => '/api/v4/accounts/{accountId}/webhooks/{webhookID}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'webhooks',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'webhookID' => 'id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
            'update' => [
              'input' => 'data',
              'name' => 'update',
              'points' => [
                [
                  'args' => [
                    'params' => [
                      [
                        'example' => 120615523104,
                        'kind' => 'param',
                        'name' => 'account_id',
                        'orig' => 'account_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                      [
                        'example' => 'wbh_d193148ac2624de7b43a191682a8822f',
                        'kind' => 'param',
                        'name' => 'id',
                        'orig' => 'webhook_id',
                        'reqd' => true,
                        'type' => '`$STRING`',
                      ],
                    ],
                  ],
                  'kind' => 'http',
                  'method' => 'PATCH',
                  'orig' => '/api/v4/accounts/{accountId}/webhooks/{webhookID}',
                  'parts' => [
                    'api',
                    'v4',
                    'accounts',
                    '{account_id}',
                    'webhooks',
                    '{id}',
                  ],
                  'rename' => [
                    'param' => [
                      'accountId' => 'account_id',
                      'webhookID' => 'id',
                    ],
                  ],
                  'select' => [
                    'exist' => [
                      'account_id',
                      'id',
                    ],
                  ],
                  'transform' => [
                    'req' => '`reqdata`',
                    'res' => '`body`',
                  ],
                ],
              ],
            ],
          ],
          'relations' => [
            'ancestors' => [
              [
                'account',
              ],
            ],
          ],
        ],
      ],
        ];
    }


    public static function make_feature(string $name)
    {
        require_once __DIR__ . '/features.php';
        return BluefinPayconexFeatures::make_feature($name);
    }
}
