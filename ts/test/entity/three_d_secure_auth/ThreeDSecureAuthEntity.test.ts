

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


describe('ThreeDSecureAuthEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
  afterEach(liveDelay('BLUEFIN_PAYCONEX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = BluefinPayconexSDK.test()
    const ent = testsdk.ThreeDSecureAuth()
    assert(null != ent)
  })


  test('basic', async (t) => {

    const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE
    for (const op of ['create']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'three_d_secure_auth.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":[{"active":true,"name":"browser","req":true,"type":"`$OBJECT`","index$":0},{"active":true,"name":"card","req":true,"type":"`$OBJECT`","index$":1},{"active":true,"name":"customer","req":false,"type":"`$OBJECT`","index$":2},{"active":true,"name":"form","req":false,"type":"`$ANY`","index$":3},{"active":true,"name":"purchase","req":true,"type":"`$OBJECT`","index$":4},{"active":true,"name":"responseCode","req":false,"short":"Response code","type":"`$STRING`","index$":5},{"active":true,"name":"responseMessage","req":false,"short":"Response Message","type":"`$STRING`","index$":6},{"active":true,"name":"shipping","req":true,"type":"`$OBJECT`","index$":7},{"active":true,"name":"threeDSecureChallengeIndicator","req":false,"type":"`$STRING`","index$":8},{"active":true,"name":"trace","req":false,"type":"`$OBJECT`","index$":9},{"active":true,"name":"transactionID","req":false,"short":"3D Secure Id","type":"`$STRING`","index$":10}],"name":"three_d_secure_auth","op":{"create":{"input":"data","name":"create","points":[{"active":true,"args":{"params":[{"active":true,"example":"tds_23d0e53de3c64e94887116da65abc8ce","kind":"param","name":"3_d_id","orig":"resource_id","reqd":true,"type":"`$STRING`","index$":0},{"active":true,"example":"120615523104","kind":"param","name":"account_id","orig":"account_id","reqd":true,"type":"`$STRING`","index$":1}]},"contract":{"id":"POST /api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate","json":"{\"operationId\":\"threeDSecureBrowserAuthId\",\"parameters\":[{\"in\":\"path\",\"name\":\"accountId\",\"required\":true,\"schema\":{\"example\":\"120615523104\",\"pattern\":\"^\\\\d{12}$\",\"type\":\"string\"}},{\"in\":\"path\",\"name\":\"resourceId\",\"required\":true,\"schema\":{\"example\":\"tds_23d0e53de3c64e94887116da65abc8ce\",\"pattern\":\"^tds_[0-9a-fA-F]{32}$\",\"type\":\"string\"}}],\"protocol\":\"http\",\"requestBody\":{\"content\":{\"application/json\":{\"schema\":{\"additionalProperties\":false,\"properties\":{\"browser\":{\"additionalProperties\":false,\"properties\":{\"acceptHeader\":{\"example\":\"*/*\",\"maxLength\":2048,\"type\":\"string\"},\"colorDepth\":{\"enum\":[1,2,4,8,15,16,24,32,48],\"example\":24,\"type\":\"integer\"},\"javaEnabled\":{\"example\":true,\"type\":\"boolean\"},\"javascriptEnabled\":{\"default\":true,\"example\":true,\"type\":\"boolean\"},\"language\":{\"example\":\"en-IE\",\"pattern\":\"^[a-z]{2}(-[A-Z]{2})?$\",\"type\":\"string\"},\"screenHeight\":{\"example\":1200,\"type\":\"integer\"},\"screenWidth\":{\"example\":900,\"type\":\"integer\"},\"timezone\":{\"example\":-120,\"type\":\"integer\"},\"userAgent\":{\"example\":\"Mozilla/5.0 (Windows; U; Windows)\",\"maxLength\":2048,\"type\":\"string\"}},\"required\":[\"acceptHeader\",\"javaEnabled\",\"colorDepth\",\"language\",\"screenHeight\",\"screenWidth\",\"userAgent\",\"timezone\"],\"type\":\"object\"},\"card\":{\"additionalProperties\":false,\"properties\":{\"paymentDetailsReference\":{\"description\":\"This is a reference to your payment details, separate to your Bluefin Payment token reference\",\"example\":\"pdd_5249941f13564471b3be9f96a6d532c1\",\"pattern\":\"^pdd_[a-z0-9]{32}$\",\"type\":\"string\"}},\"required\":[\"paymentDetailsReference\"],\"type\":\"object\"},\"customer\":{\"additionalProperties\":false,\"nullable\":true,\"properties\":{\"billingAddress\":{\"properties\":{\"address1\":{\"example\":\"123 Plain St\",\"type\":\"string\"},\"address2\":{\"example\":\"West Side\",\"type\":\"string\"},\"city\":{\"example\":\"Atlanta\",\"type\":\"string\"},\"company\":{\"example\":\"Acme Inc.\",\"type\":\"string\"},\"country\":{\"example\":\"USA\",\"type\":\"string\"},\"state\":{\"example\":\"GA\",\"type\":\"string\"},\"zip\":{\"example\":\"90210\",\"type\":\"string\"}},\"type\":\"object\"},\"email\":{\"example\":\"jsmith@example.com\",\"type\":\"string\"},\"name\":{\"description\":\"The name of the customer\",\"example\":\"Jane Smith\",\"maxLength\":100,\"type\":\"string\"},\"phone\":{\"example\":\"+14441234321\",\"pattern\":\"\\\\+\\\\d{6,16}$\",\"type\":\"string\"}},\"type\":\"object\"},\"purchase\":{\"additionalProperties\":false,\"properties\":{\"amount\":{\"example\":\"27.50\",\"pattern\":\"(.|\\\\d){1,48}\",\"type\":\"string\"},\"currency\":{\"enum\":[\"USD\"],\"example\":\"USD\",\"type\":\"string\"},\"date\":{\"example\":\"20230628111208\",\"pattern\":\"\\\\d{8,14}\",\"type\":\"string\"},\"deliveryTimeFrame\":{\"default\":\"ELECTRONIC_DELIVERY\",\"enum\":[\"ELECTRONIC_DELIVERY\",\"SAME_DAY_SHIPPING\",\"OVERNIGHT_SHIPPING\",\"TWO_DAYS_OR_MOSRE_SHIPPING\"],\"type\":\"string\"},\"reorderIndicator\":{\"description\":\"Reorder indicator - Indicates whether the cardholder is reordering previously purchased merchandise. 2 characters. 01=First time ordered; 02=Reordered.\",\"enum\":[\"FIRST_TIME_ORDERED\",\"REORDER\"],\"example\":\"FIRST_TIME_ORDERED\",\"type\":\"string\"},\"transactionType\":{\"default\":\"GOODS_SERVICE_PURCHASE\",\"enum\":[\"GOODS_SERVICE_PURCHASE\",\"CHECK_ACCEPTANCE\",\"ACCOUNT_FUNDING\",\"QUSAI_CASH_TRANSACTION\",\"PREPAID_ACTIVATION\"],\"type\":\"string\"}},\"required\":[\"currency\",\"date\",\"amount\"],\"type\":\"object\"},\"shipping\":{\"additionalProperties\":false,\"properties\":{\"address\":{\"properties\":{\"address1\":{\"example\":\"123 Plain St\",\"type\":\"string\"},\"address2\":{\"example\":\"West Side\",\"type\":\"string\"},\"city\":{\"example\":\"Atlanta\",\"type\":\"string\"},\"company\":{\"example\":\"Acme Inc.\",\"type\":\"string\"},\"country\":{\"example\":\"USA\",\"type\":\"string\"},\"state\":{\"example\":\"GA\",\"type\":\"string\"},\"zip\":{\"example\":\"90210\",\"type\":\"string\"}},\"type\":\"object\"},\"indicator\":{\"description\":\"Indicates shipping method chosen for the transaction. 2 characters. 01=Ship to cardholder’s billing address; 02=Ship to another verified address on file with merchant; 03=Ship to address that is different than the cardholder’s billing address; 04=Ship to Store/Pick-up at local store; 05=Digital goods; 06=Travel and Event tickets, not shipped; 07=Other.\",\"enum\":[\"BILLING_ADDRESS\",\"MERCHANT_VERIFIED_ADDRESS\",\"NOT_BILLING_ADDRESS\",\"SHIP_TO_STORE\",\"DIGITAL_GOODS\",\"TRAVEL_AND_EVENT_TICKETS\",\"OTHER\",\"PICK_UP_AND_GO_DELIVERY\",\"LOCKER_DELIVERY\"],\"example\":\"BILLING_ADDRESS\",\"type\":\"string\"}},\"required\":[\"indicator\"],\"type\":\"object\"},\"threeDSecureChallengeIndicator\":{\"default\":\"NO_PREFERENCE\",\"enum\":[\"NO_PREFERENCE\",\"PREFER_NO_CHALLENGE\",\"PREFER_A_CHALLENGE\",\"REQUIRES_MANDATE_CHALLENGE\",\"OVERWRITE_NO_CHALLENGE\"],\"type\":\"string\"},\"trace\":{\"additionalProperties\":false,\"properties\":{\"reference\":{\"example\":\"c73bcdcc-2669-4bf6-81d3-e4ae73fb11fd\",\"pattern\":\"^[0-9a-zA-z-_\\\\s]{1,100}$\",\"type\":\"string\"},\"source\":{\"enum\":[\"PCX_IFRAME_V2\"],\"example\":\"PCX_IFRAME_V2\",\"type\":\"string\"},\"sourceInstanceRef\":{\"example\":\"ifri_5249941f13564471b3be9f96a6d532c1\",\"pattern\":\"^ifri_[0-9a-fA-F]{32}$\",\"type\":\"string\"},\"sourceRef\":{\"example\":\"ifr_5249941f13564471b3be9f96a6d532c1\",\"pattern\":\"^ifr_[0-9a-fA-F]{32}$\",\"type\":\"string\"},\"transactionId\":{\"description\":\"Bluefin transaction id\",\"example\":\"120615523104-AB\",\"pattern\":\"^[0-9a-z-A-Z_\\\\-\\\\+]{1,32}$\",\"type\":\"string\"}},\"type\":\"object\"}},\"type\":\"object\"}}},\"description\":\"???\",\"required\":true},\"responses\":{\"200\":{\"content\":{\"application/json\":{\"schema\":{\"additionalProperties\":false,\"properties\":{\"challenge\":{\"additionalProperties\":false,\"properties\":{\"form\":{\"items\":{\"additionalProperties\":false,\"properties\":{\"action\":{\"description\":\"Form action for UI\",\"example\":\"https://test.tecs.at/challengeRequest\",\"type\":\"string\"},\"id\":{\"description\":\"Form id\",\"example\":\"submitForm\",\"type\":\"string\"},\"inputs\":{\"items\":{\"additionalProperties\":false,\"properties\":{\"name\":{\"description\":\"payment data type\",\"example\":\"creq\",\"type\":\"string\"},\"type\":{\"description\":\"Form field's type\",\"example\":\"hidden\",\"type\":\"string\"},\"value\":{\"description\":\"Form fields value\",\"example\":\"eyJhbiI6IjQwMDAwMjAwMDk5OTk5NTQifQ\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"method\":{\"description\":\"Form method for UI\",\"example\":\"post\",\"type\":\"string\"},\"name\":{\"description\":\"Form name for UI\",\"example\":\"submitForm\",\"type\":\"string\"}},\"type\":\"object\"}},\"responseCode\":{\"description\":\"Response code\",\"example\":\"0\",\"type\":\"string\"},\"responseMessage\":{\"description\":\"Response Message\",\"example\":\"redirect\",\"type\":\"string\"},\"transactionID\":{\"description\":\"3D Secure Id\",\"example\":\"tds_267a4c39aa384cf6be8113e907699bbb\",\"pattern\":\"^tds_[0-9a-fA-F]{32}$\",\"type\":\"string\"}},\"type\":\"object\"},\"serverTransactionID\":{\"description\":\"server transaction id\",\"example\":\"809d2199-895e-46b5-8b7e-01ce9ac8703d\",\"type\":\"string\"},\"status\":{\"description\":\"3DS Internal status\",\"enum\":[\"INIT_STARTED\",\"INIT_FAILED\",\"CARDHOLDER_ACCOUNT_ENROLLED\",\"READY_FOR_AUTH_REQUEST\",\"AUTH_REQUEST_FAILED\",\"CHALLENGE_REQUIRED\",\"CHALLENGE_FAILED\",\"CHALLENGE_DONE\",\"PROCESS_DONE\"],\"example\":\"READY_FOR_AUTH_REQUEST\",\"type\":\"string\"},\"threeDSecureId\":{\"description\":\"3DSecure transaction id\",\"example\":\"tds_facb050d8567583cfaa36f3351cf43b7\",\"type\":\"string\"}},\"type\":\"object\"}}},\"description\":\"Successful operation\"},\"400\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40001,\"errorType\":\"invalid_request\",\"message\":\"Invalid request. Please check the input parameters and try again.\",\"source\":\"request\",\"traceId\":\"b82f31d2-8a7c-4c5e-934f-17329e57a9b2\",\"value\":\"Invalid Input\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"Bad Request\"},\"401\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40002,\"errorType\":\"authentication\",\"message\":\"Unauthenticated\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided was invalid\"},\"403\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40003,\"errorType\":\"authorization\",\"message\":\"Unauthorized\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided is not allowed to perform this operation\"},\"422\":{\"content\":{\"application/json\":{\"example\":{\"details\":[{\"message\":\"Payload schema violation: property \\\\\\\"random\\\\\\\" is unsupported\",\"source\":\"random\",\"value\":null}],\"errorCode\":40001,\"errorType\":\"invalid_request\",\"message\":\"Invalid Input\",\"source\":\"request\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"The request contained invalid data\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"There was a problem validating your request\"},\"500\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40004,\"errorType\":\"internal_server_error\",\"message\":\"Internal Server Error, Retry or call Bluefin support.\",\"source\":\"request\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Server Error\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"An unexpected error occurred on the server, preventing the request from being processed successfully.\"},\"default\":{\"content\":{\"application/json\":{\"schema\":{\"properties\":{\"code\":{\"description\":\"Error HTTP code.\",\"example\":400,\"type\":\"integer\"},\"message\":{\"description\":\"Error message.\",\"example\":\"Invalid Request\",\"type\":\"string\"}},\"readOnly\":true,\"required\":[\"code\",\"message\"],\"type\":\"object\"}}},\"description\":\"Error\"}},\"security\":[{\"basicAuth\":[]}],\"securitySchemes\":{\"basicAuth\":{\"scheme\":\"basic\",\"type\":\"http\"}},\"securitySource\":\"operation\"}","source":"openapi3","version":1},"kind":"http","method":"POST","orig":"/api/v4/accounts/{accountId}/3DS/{resourceId}/browser-authenticate","rename":{"param":{"accountId":"account_id","resourceId":"3_d_id"}},"segments":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"3DS"},{"var":"3_d_id"},{"lit":"browser-authenticate"}],"select":{"exist":["3_d_id","account_id"]},"transform":{"req":{"browser":"`reqdata.browser`","card":"`reqdata.card`","customer":"`reqdata.customer`","purchase":"`reqdata.purchase`","shipping":"`reqdata.shipping`","threeDSecureChallengeIndicator":"`reqdata.three_d_secure_challenge_indicator`","trace":"`reqdata.trace`"},"res":"`body.challenge`"},"index$":0}],"key$":"create"}},"relations":{"ancestors":[["account","3_d"]]},"key$":"three_d_secure_auth","name__orig":"three_d_secure_auth","Name":"ThreeDSecureAuth","name_":"three_d_secure_auth","name-":"three-d-secure-auth","NAME":"THREE_D_SECURE_AUTH","index$":15}, {"active":true,"entity":"three_d_secure_auth","key$":"BasicThreeDSecureAuthFlow","kind":"basic","name":"BasicThreeDSecureAuthFlow","param":{},"step":[{"active":true,"data":{},"input":{"ref":"three_d_secure_auth_ref01"},"match":{"3_d_id":"3_d01","account_id":"account01"},"op":"create","spec":[],"valid":[],"index$":0}]}, 'ThreeDSecureAuth')
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select


    // CREATE
    const three_d_secure_auth_ref01_ent = client.ThreeDSecureAuth()
    let three_d_secure_auth_ref01_data = setup.data.new.three_d_secure_auth['three_d_secure_auth_ref01']
    three_d_secure_auth_ref01_data['3_d_id'] = setup.idmap['3_d01']
    three_d_secure_auth_ref01_data['account_id'] = setup.idmap['account01']

    three_d_secure_auth_ref01_data = (await three_d_secure_auth_ref01_ent.create(three_d_secure_auth_ref01_data)).data()
    assert(null != three_d_secure_auth_ref01_data)


  })
})



function basicSetup(extra?: any) {
  // TODO: fix test def options
  const options: any = {} // null

  // TODO: needs test utility to resolve path
  const entityDataFile =
    Path.resolve(__dirname, 
      '../../../../.sdk/test/entity/three_d_secure_auth/ThreeDSecureAuthTestData.json')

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
    ['three_d_secure_auth01','three_d_secure_auth02','three_d_secure_auth03','account01','account02','account03','3_d01','3_d02','3_d03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_AUTH_ENTID': idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY': '',
    'BLUEFIN_PAYCONEX_SECRET': '',
  })

  idmap = env['BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_AUTH_ENTID']

  const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_AUTH_ENTID']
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
  
