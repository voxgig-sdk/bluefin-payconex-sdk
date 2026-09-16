

import Path from 'node:path'
import * as Fs from 'node:fs'

import { test, describe, afterEach } from 'node:test'
import assert from 'node:assert'
import { createLiveTransport } from '../../live-runner'
import { runLiveEntity } from '../../live-entity'


import { BluefinPayconexSDK, BaseFeature, stdutil } from '../../..'

import {
  envOverride,
  liveClientOptions,
  liveDelay,
  loadEnvLocal,
  makeCtrl,
  makeMatch,
  makeReqdata,
  makeStepData,
  makeValid,
  maybeSkipControl,
} from '../../utility'


// AFTER the imports on purpose: TypeScript hoists `import` above any
// statement in the emitted CommonJS, so a loader placed above them would
// run only after every imported module had already been evaluated - and
// anything reading process.env at module scope would miss these values.
loadEnvLocal(__dirname + '/../../../.env.local')


describe('ListApiKeyScopesEntryEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
  afterEach(liveDelay('BLUEFIN_PAYCONEX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = BluefinPayconexSDK.test()
    const ent = testsdk.ListApiKeyScopesEntry()
    assert(null != ent)
  })


  test('basic', async (t) => {

    const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE
    for (const op of ['list']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'list_api_key_scopes_entry.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":[{"active":true,"name":"category","req":false,"short":"Scoped category","type":"`$STRING`","index$":0},{"active":true,"name":"description","req":false,"short":"A short description for the scope","type":"`$STRING`","index$":1},{"active":true,"name":"enabled","req":false,"short":"Indicates if the scope is enabled.","type":"`$BOOLEAN`","index$":2},{"active":true,"name":"level","req":false,"short":"The scopes level.","type":"`$INTEGER`","index$":3},{"active":true,"name":"scope","req":false,"short":"| **Scope** | **Description** | |---------------------------------------|------------------------------------| | `pcx:account_updater:results:read` |View Account Updater results | | `pcx:account_updater:schedules:create` |Create an Account…","type":"`$STRING`","index$":4}],"name":"list_api_key_scopes_entry","op":{"list":{"input":"data","name":"list","points":[{"active":true,"args":{},"contract":{"id":"GET /api/v4/api-key-scopes","json":"{\"operationId\":\"listApiKeyScopes\",\"parameters\":[],\"protocol\":\"http\",\"responses\":{\"200\":{\"content\":{\"application/json\":{\"schema\":{\"items\":{\"additionalProperties\":false,\"properties\":{\"category\":{\"description\":\"Scoped category\",\"example\":\"Account Updater\",\"type\":\"string\"},\"description\":{\"description\":\"A short description for the scope\",\"example\":\"Permission to view API Key details\",\"type\":\"string\"},\"enabled\":{\"description\":\"Indicates if the scope is enabled.\",\"example\":true,\"type\":\"boolean\"},\"level\":{\"description\":\"The scopes level. Child scopes have a higher level.\",\"example\":0,\"type\":\"integer\"},\"scope\":{\"description\":\"\\n| **Scope**                              | **Description**                                    |\\n|---------------------------------------|------------------------------------|\\n| `pcx:account_updater:results:read`     |View Account Updater results                        |\\n| `pcx:account_updater:schedules:create` |Create an Account Updater Schedule                  |\\n| `pcx:account_updater:schedules:delete` |Delete an Account Updater Schedule                  |\\n| `pcx:account_updater:schedules:patch`  |Update an Account Updater Schedule                  |\\n| `pcx:account_updater:schedules:post`   |Add data to Account Updater Schedule                |\\n| `pcx:api_key:*`                        |Perform all API Key actions                         |\\n| `pcx:api_key:create`                   |Create API Key                                      |\\n| `pcx:api_key:delete`                   |Delete API Key                                      |\\n| `pcx:api_key:read`                     |View API Key settings                               |\\n| `pcx:api_key:update`                   |Update API Key settings                             |\\n| `pcx:apple_pay:*`                      |Perform all Apple Pay actions                       |\\n| `pcx:apple_pay:account:*`              |Perform all actions on Apple Pay Accounts           |\\n| `pcx:apple_pay:account:create`         |Create an Apple Pay Account                         |\\n| `pcx:apple_pay:account:view`           |View an Apple Pay Account settings                  |\\n| `pcx:apple_pay:session:get`            |Fetch an ApplePay session                           |\\n| `pcx:dynamic_descriptors:*`            |Perform all Dynamic Descriptor actions              |\\n| `pcx:dynamic_descriptors:create`       |Create a Dynamic Descriptor                         |\\n| `pcx:dynamic_descriptors:delete`       |Delete a Dynamic Descriptor                         |\\n| `pcx:dynamic_descriptors:read`         |View a Dynamic Descriptor details                   |\\n| `pcx:dynamic_descriptors:update`       |Update a Dynamic Descriptor                         |\\n| `pcx:iframe:*`                         |Perform all secure iframe checkout related actions  |\\n| `pcx:iframe:create`                    |Create a secure iframe checkout                     |\\n| `pcx:iframe:delete`                    |Delete a secure iframe checkout                     |\\n| `pcx:iframe:instance:*`                |Perform all secure iframe checkout instance actions |\\n| `pcx:iframe:instance:create`           |Create a secure iframe checkout instance            |\\n| `pcx:iframe:instance:read`             |View a secure iframe checkout instance details      |\\n| `pcx:iframe:read`                      |View a secure iframe checkout details               |\\n| `pcx:iframe:update`                    |Update a secure iframe checkout settings            |\\n| `pcx:payments:*`                       |Perform all Payment related actions                 |\\n| `pcx:payments:create`                  |Initialize a Payment                                |\\n| `pcx:payments:read`                    |View Payment Details                                |\\n| `pcx:payments:update`                  |Update a Payment                                    |\\n| `pcx:webhooks:*`                       |Perform all Webhook related actions                 |\\n| `pcx:webhooks:create`                  |Create a Webhook                                    |\\n| `pcx:webhooks:delete`                  |Delete a Webhook                                    |\\n| `pcx:webhooks:read`                    |View Webhook details                                |\\n| `pcx:webhooks:update`                  |Update a Webhook                                    |\\n\",\"enum\":[\"pcx:account_updater:results:read\",\"pcx:account_updater:schedules:create\",\"pcx:account_updater:schedules:delete\",\"pcx:account_updater:schedules:patch\",\"pcx:account_updater:schedules:post\",\"pcx:api_key:*\",\"pcx:api_key:create\",\"pcx:api_key:delete\",\"pcx:api_key:read\",\"pcx:api_key:update\",\"pcx:apple_pay:*\",\"pcx:apple_pay:account:*\",\"pcx:apple_pay:account:create\",\"pcx:apple_pay:account:view\",\"pcx:apple_pay:session:get\",\"pcx:dynamic_descriptors:*\",\"pcx:dynamic_descriptors:create\",\"pcx:dynamic_descriptors:delete\",\"pcx:dynamic_descriptors:read\",\"pcx:dynamic_descriptors:update\",\"pcx:iframe:*\",\"pcx:iframe:create\",\"pcx:iframe:delete\",\"pcx:iframe:instance:*\",\"pcx:iframe:instance:create\",\"pcx:iframe:instance:read\",\"pcx:iframe:read\",\"pcx:iframe:update\",\"pcx:payments:*\",\"pcx:payments:create\",\"pcx:payments:read\",\"pcx:payments:update\",\"pcx:webhooks:*\",\"pcx:webhooks:create\",\"pcx:webhooks:delete\",\"pcx:webhooks:read\",\"pcx:webhooks:update\"],\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"}}},\"description\":\"Response Object\"},\"400\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40001,\"errorType\":\"invalid_request\",\"message\":\"Invalid request. Please check the input parameters and try again.\",\"source\":\"request\",\"traceId\":\"b82f31d2-8a7c-4c5e-934f-17329e57a9b2\",\"value\":\"Invalid Input\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"Bad Request\"},\"401\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40002,\"errorType\":\"authentication\",\"message\":\"Unauthenticated\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided was invalid\"},\"403\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40003,\"errorType\":\"authorization\",\"message\":\"Unauthorized\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided is not allowed to perform this operation\"},\"422\":{\"content\":{\"application/json\":{\"example\":{\"details\":[{\"message\":\"Payload schema violation: property \\\\\\\"random\\\\\\\" is unsupported\",\"source\":\"random\",\"value\":null}],\"errorCode\":40001,\"errorType\":\"invalid_request\",\"message\":\"Invalid Input\",\"source\":\"request\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"The request contained invalid data\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"There was a problem validating your request\"},\"500\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40004,\"errorType\":\"internal_server_error\",\"message\":\"Internal Server Error, Retry or call Bluefin support.\",\"source\":\"request\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Server Error\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"An unexpected error occurred on the server, preventing the request from being processed successfully.\"},\"default\":{\"content\":{\"application/json\":{\"schema\":{\"properties\":{\"code\":{\"description\":\"Error HTTP code.\",\"example\":400,\"type\":\"integer\"},\"message\":{\"description\":\"Error message.\",\"example\":\"Invalid Request\",\"type\":\"string\"}},\"readOnly\":true,\"required\":[\"code\",\"message\"],\"type\":\"object\"}}},\"description\":\"Error\"}},\"security\":[{\"basicAuth\":[]}],\"securitySchemes\":{\"basicAuth\":{\"scheme\":\"basic\",\"type\":\"http\"}},\"securitySource\":\"operation\"}","source":"openapi3","version":1},"kind":"http","method":"GET","orig":"/api/v4/api-key-scopes","segments":[{"lit":"api"},{"lit":"v4"},{"lit":"api-key-scopes"}],"select":{},"transform":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"list"}},"relations":{"ancestors":[]},"key$":"list_api_key_scopes_entry","name__orig":"list_api_key_scopes_entry","Name":"ListApiKeyScopesEntry","name_":"list_api_key_scopes_entry","name-":"list-api-key-scopes-entry","NAME":"LIST_API_KEY_SCOPES_ENTRY","index$":13}, {"active":true,"entity":"list_api_key_scopes_entry","key$":"BasicListApiKeyScopesEntryFlow","kind":"basic","name":"BasicListApiKeyScopesEntryFlow","param":{},"step":[{"active":true,"data":{},"input":{},"match":{},"op":"list","spec":[],"valid":[{"apply":"ItemExists","def":{"ref":"list_api_key_scopes_entry_ref01"}}],"index$":0}]}, 'ListApiKeyScopesEntry')
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let list_api_key_scopes_entry_ref01_data = Object.values(setup.data.existing.list_api_key_scopes_entry)[0] as any

    // LIST
    const list_api_key_scopes_entry_ref01_ent = client.ListApiKeyScopesEntry()
    const list_api_key_scopes_entry_ref01_match: any = {}

    const list_api_key_scopes_entry_ref01_list = (await list_api_key_scopes_entry_ref01_ent.list(list_api_key_scopes_entry_ref01_match)).map((e: any) => e.data())


  })
})



function basicSetup(extra?: any) {
  // TODO: fix test def options
  const options: any = {} // null

  // TODO: needs test utility to resolve path
  const entityDataFile =
    Path.resolve(__dirname, 
      '../../../../.sdk/test/entity/list_api_key_scopes_entry/ListApiKeyScopesEntryTestData.json')

  // TODO: file ready util needed?
  const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8')

  // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
  const entityData = JSON.parse(entityDataSource)

  options.entity = entityData.existing

  let client = BluefinPayconexSDK.test(options, extra)
  const struct = client.utility().struct
  const merge = struct.merge
  const transform = struct.transform

  let idmap = transform(
    ['list_api_key_scopes_entry01','list_api_key_scopes_entry02','list_api_key_scopes_entry03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'BLUEFIN_PAYCONEX_TEST_LIST_API_KEY_SCOPES_ENTRY_ENTID': idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY': '',
    'BLUEFIN_PAYCONEX_SECRET': '',
  })

  idmap = env['BLUEFIN_PAYCONEX_TEST_LIST_API_KEY_SCOPES_ENTRY_ENTID']

  const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_LIST_API_KEY_SCOPES_ENTRY_ENTID']
    idmap = rawIds && rawIds.trim() ? JSON.parse(rawIds) : {}
    if (!idmap || Array.isArray(idmap) || typeof idmap !== 'object') {
      throw new Error('Live ENTID must be a JSON object')
    }
    client = new BluefinPayconexSDK(merge([
      // FIRST, so the generated fields below win: sdk-test-control.json's
      // test.client.options adds to the live client, it does not redirect it.
      liveClientOptions(),
      {
        apikey: env.BLUEFIN_PAYCONEX_APIKEY,
        secret: env.BLUEFIN_PAYCONEX_SECRET,
      },
      // 'extra || {}', not a bare 'extra': struct.merge returns UNDEFINED when the
      // last entry is undefined, and basicSetup is normally called with no
      // argument at all - so a bare 'extra' silently discarded the apikey
      // and server values above and handed the SDK undefined. Harmless
      // while there was nothing in that object; not harmless now.
      extra || {},
      { system: { fetch: transport.fetch } }
    ]))
  }

  const setup = {
    idmap,
    env,
    options,
    client,
    struct,
    data: entityData,
    explain: 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_EXPLAIN,
    live,
    transport,
    now: Date.now(),
  }

  return setup
}
  
