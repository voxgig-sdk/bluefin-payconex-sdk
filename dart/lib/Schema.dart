// BluefinPayconex Dart SDK: the client option spec. Generated; do not edit.
//
// From the model's `main.kit.optspec`; makeOptions validates the options
// against it.

Map<String, dynamic> makeOptspec() => <String, dynamic>{
  'allow': <String, dynamic>{
    'method': 'GET,PUT,POST,PATCH,DELETE,OPTIONS',
    'op': 'create,update,patch,load,list,remove,command,direct,graphql',
  },
  'apikey': '',
  'auth': <String, dynamic>{
    'basic': false,
    'in': '',
    'name': '',
    'prefix': '',
    'scheme': '',
  },
  'base': 'http://localhost:8000',
  'clean': <String, dynamic>{
    'active': true,
    'hint': '0',
    'keys': 'key,secret,token,refresh,password,passwd,authorization,cookie,credential,signature',
    'mask': '[redacted]',
    'min': '4',
    'values': '',
  },
  'entity': <String, dynamic>{
    '`\$CHILD`': <String, dynamic>{
      '`\$OPEN`': true,
      'active': false,
      'alias': <String, dynamic>{},
    },
  },
  'extend': '`\$ANY`',
  'headers': <String, dynamic>{
    '`\$CHILD`': '`\$STRING`',
  },
  'maxBuffer': <dynamic>[
    '`\$NOF`',
    <String, dynamic>{
      'min': 1,
    },
    '`\$NUMBER`',
    '`\$NIL`',
  ],
  'params': <String, dynamic>{
    '`\$CHILD`': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      '`\$STRING`',
      '`\$NUMBER`',
    ],
  },
  'prefix': '',
  'secret': '',
  'server': <dynamic>[
    '`\$NOF`',
    <String, dynamic>{
      'min': 1,
    },
    '`\$STRING`',
    <String, dynamic>{
      '`\$CHILD`': '',
    },
    '`\$NIL`',
  ],
  'suffix': '',
  'system': <String, dynamic>{
    'fetch': '`\$ANY`',
    'nonce': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      '`\$STRING`',
      '`\$NIL`',
    ],
    'now': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      '`\$NUMBER`',
      '`\$NIL`',
    ],
  },
  'test': <String, dynamic>{
    'active': false,
    'entity': <String, dynamic>{
      '`\$OPEN`': true,
    },
  },
  'tls': <String, dynamic>{
    'ca': '',
    'fingerprint': '',
  },
  'utility': <String, dynamic>{},
  'feature': <String, dynamic>{
    '`\$CHILD`': <String, dynamic>{
      '`\$OPEN`': true,
      'active': false,
    },
  },
};
