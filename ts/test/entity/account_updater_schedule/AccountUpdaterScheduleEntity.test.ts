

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


describe('AccountUpdaterScheduleEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
  afterEach(liveDelay('BLUEFIN_PAYCONEX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = BluefinPayconexSDK.test()
    const ent = testsdk.AccountUpdaterSchedule()
    assert(null != ent)
  })


  test('basic', async (t) => {

    const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE
    for (const op of ['create']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'account_updater_schedule.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":[{"active":true,"name":"enabled","req":false,"short":"Whether the schedule is enabled or disabled","type":"`$BOOLEAN`","index$":0},{"active":true,"format":"date","name":"periodDate","req":false,"short":"The date that should be used for calculating when a token should be sent to card_sync","type":"`$STRING`","index$":1},{"active":true,"name":"periodId","req":true,"short":"How often a specified action should happen.","type":"`$STRING`","index$":2},{"active":true,"name":"responseFormat","req":false,"short":"The formats that an Account Updater schedule can be created with, and that the values can be returned in.","type":"`$STRING`","index$":3},{"active":true,"name":"tokens","req":true,"type":"`$ARRAY`","union":{"branches":2,"count":1,"depth":3},"index$":4}],"name":"account_updater_schedule","op":{"create":{"input":"data","name":"create","points":[{"active":true,"args":{"params":[{"active":true,"example":"120615523104","kind":"param","name":"account_id","orig":"account_id","reqd":true,"type":"`$STRING`","index$":0}]},"contract":{"id":"POST /api/v4/accounts/{accountId}/account-updater/payconex/subscribe","json":"{\"operationId\":\"createRecurringAccountUpdaterPayConexUpdate\",\"parameters\":[{\"in\":\"path\",\"name\":\"accountId\",\"required\":true,\"schema\":{\"example\":\"120615523104\",\"pattern\":\"^\\\\d{12}$\",\"type\":\"string\"}}],\"protocol\":\"http\",\"requestBody\":{\"content\":{\"application/json\":{\"schema\":{\"additionalProperties\":false,\"properties\":{\"enabled\":{\"description\":\"Whether the schedule is enabled or disabled\",\"type\":\"boolean\"},\"periodDate\":{\"description\":\"The date that should be used for calculating when a token should be sent to card_sync\",\"format\":\"date\",\"type\":\"string\"},\"periodId\":{\"description\":\"How often a specified action should happen. For example, when creating an account updater schedule, this value will determine how often a PAN will be sent to the Account Updater service to check for updates\\n\\n# Allowed Values\\n\\n| **Period Name** | **Description**                           | **Requires Date** |\\n|-----------------|-------------------------------------------|:-----------------:|\\n| PERIOD_1W       | Every one week                            |        Yes        |\\n| PERIOD_2W       | Every two weeks                           |        Yes        |\\n| PERIOD_1M       | Every one month                           |        Yes        |\\n| PERIOD_2M       | Every two months                          |        Yes        |\\n| PERIOD_3M       | Every three months                        |        Yes        |\\n| PERIOD_6M       | Every six months                          |        Yes        |\\n| PERIOD_1Y       | Every one year                            |        Yes        |\\n| MONTHLY_1_15    | On the first and fifteenth of every month |        No         |\\n| MONTHLY_5_20    | On the fifth and twentieth of every month |        No         |\\n| MONTHLY_FIRST   | On the first day of each month            |        No         |\\n| MONTHLY_LAST    | On the last day of each month             |        No         |\\n| QUARTERLY_1     | On the first day of each quarter          |        No         |\\n| QUARTERLY_LAST  | On the last day of each quarter           |        No         |\\n| YEARLY_Q1_1     | Once a year on the first day of Q1        |        No         |\\n| YEARLY_Q2_1     | Once a year on the first day of Q3        |        No         |\\n| YEARLY_Q3_1     | Once a year on the first day of Q4        |        No         |\\n\",\"enum\":[\"PERIOD_1W\",\"PERIOD_2W\",\"PERIOD_1M\",\"PERIOD_2M\",\"PERIOD_3M\",\"PERIOD_6M\",\"PERIOD_1Y\",\"MONTHLY_1_15\",\"MONTHLY_5_20\",\"MONTHLY_FIRST\",\"MONTHLY_LAST\",\"QUARTERLY_1\",\"QUARTERLY_LAST\",\"YEARLY_Q1_1\",\"YEARLY_Q2_1\",\"YEARLY_Q3_1\"],\"example\":\"PERIOD_1W\",\"type\":\"string\"},\"responseFormat\":{\"description\":\"The formats that an Account Updater schedule can be created with, and that the values can be returned in.\\n\\n\\n# Allowed Values\\n| **Format**  | **Description**                   |\\n|:-----------:|-----------------------------------|\\n|  payconex   | The record is a PayConex token    |\\n| shieldconex | The record is a ShieldConex token |\\n|     pan     | The record is a raw card number   |\\n\",\"enum\":[\"payconex\",\"shieldconex\",\"pan\"],\"type\":\"string\"},\"tokens\":{\"items\":{\"additionalProperties\":false,\"properties\":{\"enabled\":{\"description\":\"Whether this schedule should be sent to AccountUpdater or not\",\"type\":\"boolean\"},\"token\":{\"oneOf\":[{\"description\":\"The PayConex transaction ID\",\"example\":\"100001234567\",\"pattern\":\"^[0-9]{1,12}$\",\"type\":\"string\"},{\"description\":\"The PayConex transaction ID\",\"example\":100001234567,\"maximum\":999999999999,\"minimum\":1,\"type\":\"integer\"}]}},\"required\":[\"token\"],\"type\":\"object\"},\"type\":\"array\"}},\"required\":[\"periodId\",\"tokens\"],\"type\":\"object\"}}},\"description\":\"Transaction Details.\",\"required\":true},\"responses\":{\"201\":{\"content\":{\"application/json\":{\"schema\":{\"properties\":{\"createdAt\":{\"format\":\"date-time\",\"type\":\"string\"},\"enabled\":{\"type\":\"boolean\"},\"id\":{\"format\":\"uuid\",\"readOnly\":true,\"type\":\"string\"},\"periodDate\":{\"format\":\"date\",\"type\":\"string\"},\"periodId\":{\"description\":\"How often a specified action should happen. For example, when creating an account updater schedule, this value will determine how often a PAN will be sent to the Account Updater service to check for updates\\n\\n# Allowed Values\\n\\n| **Period Name** | **Description**                           | **Requires Date** |\\n|-----------------|-------------------------------------------|:-----------------:|\\n| PERIOD_1W       | Every one week                            |        Yes        |\\n| PERIOD_2W       | Every two weeks                           |        Yes        |\\n| PERIOD_1M       | Every one month                           |        Yes        |\\n| PERIOD_2M       | Every two months                          |        Yes        |\\n| PERIOD_3M       | Every three months                        |        Yes        |\\n| PERIOD_6M       | Every six months                          |        Yes        |\\n| PERIOD_1Y       | Every one year                            |        Yes        |\\n| MONTHLY_1_15    | On the first and fifteenth of every month |        No         |\\n| MONTHLY_5_20    | On the fifth and twentieth of every month |        No         |\\n| MONTHLY_FIRST   | On the first day of each month            |        No         |\\n| MONTHLY_LAST    | On the last day of each month             |        No         |\\n| QUARTERLY_1     | On the first day of each quarter          |        No         |\\n| QUARTERLY_LAST  | On the last day of each quarter           |        No         |\\n| YEARLY_Q1_1     | Once a year on the first day of Q1        |        No         |\\n| YEARLY_Q2_1     | Once a year on the first day of Q3        |        No         |\\n| YEARLY_Q3_1     | Once a year on the first day of Q4        |        No         |\\n\",\"enum\":[\"PERIOD_1W\",\"PERIOD_2W\",\"PERIOD_1M\",\"PERIOD_2M\",\"PERIOD_3M\",\"PERIOD_6M\",\"PERIOD_1Y\",\"MONTHLY_1_15\",\"MONTHLY_5_20\",\"MONTHLY_FIRST\",\"MONTHLY_LAST\",\"QUARTERLY_1\",\"QUARTERLY_LAST\",\"YEARLY_Q1_1\",\"YEARLY_Q2_1\",\"YEARLY_Q3_1\"],\"example\":\"PERIOD_1W\",\"type\":\"string\"},\"responseFormat\":{\"description\":\"The formats that an Account Updater schedule can be created with, and that the values can be returned in.\\n\\n\\n# Allowed Values\\n| **Format**  | **Description**                   |\\n|:-----------:|-----------------------------------|\\n|  payconex   | The record is a PayConex token    |\\n| shieldconex | The record is a ShieldConex token |\\n|     pan     | The record is a raw card number   |\\n\",\"enum\":[\"payconex\",\"shieldconex\",\"pan\"],\"type\":\"string\"},\"tokens\":{\"items\":{\"properties\":{\"createdAt\":{\"description\":\"When this record was created\",\"format\":\"date-time\",\"type\":\"string\"},\"enabled\":{\"description\":\"Whether this record is enabled or not\",\"type\":\"boolean\"},\"expiry\":{\"description\":\"The card expiration of the record\",\"example\":\"1230\",\"type\":\"string\"},\"id\":{\"description\":\"The ID of this record\",\"example\":\"cssr_5cd5614dd4514735ae2d274597824c5e\",\"readOnly\":true,\"type\":\"string\"},\"token\":{\"description\":\"The token that can be used to fetch the real PAN to be updated\",\"type\":\"string\"},\"type\":{\"description\":\"The formats that an Account Updater schedule can be created with, and that the values can be returned in.\\n\\n\\n# Allowed Values\\n| **Format**  | **Description**                   |\\n|:-----------:|-----------------------------------|\\n|  payconex   | The record is a PayConex token    |\\n| shieldconex | The record is a ShieldConex token |\\n|     pan     | The record is a raw card number   |\\n\",\"enum\":[\"payconex\",\"shieldconex\",\"pan\"],\"type\":\"string\"},\"updatedAt\":{\"description\":\"When this record was updated\",\"format\":\"date-time\",\"type\":\"string\"}},\"required\":[\"createdAt\",\"enabled\",\"id\",\"token\",\"type\",\"updatedAt\"],\"type\":\"object\"},\"type\":\"array\"},\"updatedAt\":{\"format\":\"date-time\",\"type\":\"string\"}},\"required\":[\"createdAt\",\"enabled\",\"id\",\"periodDate\",\"periodId\",\"responseFormat\",\"templateRef\",\"tokens\",\"updatedAt\"],\"type\":\"object\"}}},\"description\":\"Response Object\",\"links\":{\"GetAccountUpdaterSubscriptionById\":{\"description\":\"The `id` value returned in the response can be used as the `subscriptionId` parameter in `GET /api/v4/accounts/{accountId}/account-updater/subscriptions/{subscriptionId}`\",\"operationId\":\"GetAccountUpdaterSubscriptionById\",\"parameters\":{\"subscriptionId\":\"$response.body#/id\"}},\"GetAccountUpdaterUpdatesByScheduleId\":{\"description\":\"The `id` value returned in the response can be used as the `scheduleId` parameter in `GET /api/v4/accounts/{accountId}/account-updater/schedules/{scheduleId}/results`\",\"operationId\":\"getAccountUpdaterUpdatesByScheduleId\",\"parameters\":{\"scheduleId\":\"$response.body#/id\"}}}},\"400\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40001,\"errorType\":\"invalid_request\",\"message\":\"Invalid request. Please check the input parameters and try again.\",\"source\":\"request\",\"traceId\":\"b82f31d2-8a7c-4c5e-934f-17329e57a9b2\",\"value\":\"Invalid Input\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"Bad Request\"},\"401\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40002,\"errorType\":\"authentication\",\"message\":\"Unauthenticated\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided was invalid\"},\"403\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40003,\"errorType\":\"authorization\",\"message\":\"Unauthorized\",\"source\":\"headers\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Authorization\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The authorization provided is not allowed to perform this operation\"},\"404\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40005,\"errorType\":\"not_found\",\"message\":\"The requested entity was not found\",\"source\":\"request\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"000000000001\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"The requested resource cannot be found\"},\"422\":{\"content\":{\"application/json\":{\"example\":{\"details\":[{\"message\":\"Payload schema violation: property \\\\\\\"random\\\\\\\" is unsupported\",\"source\":\"random\",\"value\":null}],\"errorCode\":40001,\"errorType\":\"invalid_request\",\"message\":\"Invalid Input\",\"source\":\"request\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"The request contained invalid data\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"There was a problem validating your request\"},\"500\":{\"content\":{\"application/json\":{\"example\":{\"details\":[],\"errorCode\":40004,\"errorType\":\"internal_server_error\",\"message\":\"Internal Server Error, Retry or call Bluefin support.\",\"source\":\"request\",\"traceId\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"value\":\"Server Error\"},\"schema\":{\"properties\":{\"details\":{\"description\":\"A list of errors which occurred\",\"items\":{\"description\":\"Details about the current error\\n\",\"properties\":{\"detail\":{\"description\":\"A descriptive message about the error\",\"example\":\"The specified card number\",\"type\":\"string\"},\"source\":{\"description\":\"Where the error came from\",\"example\":\"cards[1].card_number\",\"type\":\"string\"}},\"type\":\"object\"},\"type\":\"array\"},\"errorCode\":{\"description\":\"A code that can be provided to Bluefin to help diagnose the error\",\"example\":\"40001\",\"type\":\"string\"},\"errorType\":{\"description\":\"The type of error that occurred\\n\\n# Allowed Values\\n| **Error Type**        | **Description**                                                 | **HTTP Status Code** |\\n|-----------------------|-----------------------------------------------------------------|:--------------------:|\\n| invalid_request       | There was a problem with the request                            |         422          |\\n| not_found             | The item you were looking for was not found                     |         404          |\\n| internal_server_error | Something went wrong on the server                              |         500          |\\n| authorization         | You do not have sufficient privileges to perform this operation |         403          |\\n| authentication        | The authorization used was invalid                              |         401          |\\n\",\"enum\":[\"invalid_request\",\"not_found\",\"internal_server_error\",\"authorization\",\"authentication\"],\"type\":\"string\"},\"message\":{\"description\":\"The error message\",\"example\":\"Not Found\",\"type\":\"string\"},\"source\":{\"description\":\"The source of the error\",\"example\":\"record\",\"type\":\"string\"},\"traceId\":{\"description\":\"A trace ID that can be provided to Bluefin to diagnose the error,\",\"example\":\"a3692f21-950b-453c-9216-88198e84b5a6\",\"format\":\"uuid\",\"type\":\"string\"},\"value\":{\"description\":\"Some detail about the error that occurred\",\"example\":\"The record was not found\",\"type\":\"string\"}},\"readOnly\":true,\"type\":\"object\"}}},\"description\":\"An unexpected error occurred on the server, preventing the request from being processed successfully.\"},\"default\":{\"content\":{\"application/json\":{\"schema\":{\"properties\":{\"code\":{\"description\":\"Error HTTP code.\",\"example\":400,\"type\":\"integer\"},\"message\":{\"description\":\"Error message.\",\"example\":\"Invalid Request\",\"type\":\"string\"}},\"readOnly\":true,\"required\":[\"code\",\"message\"],\"type\":\"object\"}}},\"description\":\"Error\"}},\"security\":[{\"basicAuth\":[]}],\"securitySchemes\":{\"basicAuth\":{\"scheme\":\"basic\",\"type\":\"http\"}},\"securitySource\":\"operation\"}","source":"openapi3","version":1},"kind":"http","method":"POST","orig":"/api/v4/accounts/{accountId}/account-updater/payconex/subscribe","rename":{"param":{"accountId":"account_id"}},"segments":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"account-updater"},{"lit":"payconex"},{"lit":"subscribe"}],"select":{"exist":["account_id"]},"transform":{"req":{"enabled":"`reqdata.enabled`","periodDate":"`reqdata.period_date`","periodId":"`reqdata.period_id`","responseFormat":"`reqdata.response_format`","tokens":"`reqdata.token`"},"res":"`body`"},"index$":0}],"key$":"create"}},"relations":{"ancestors":[["account"]]},"key$":"account_updater_schedule","name__orig":"account_updater_schedule","Name":"AccountUpdaterSchedule","name_":"account_updater_schedule","name-":"account-updater-schedule","NAME":"ACCOUNT_UPDATER_SCHEDULE","index$":1}, {"active":true,"entity":"account_updater_schedule","key$":"BasicAccountUpdaterScheduleFlow","kind":"basic","name":"BasicAccountUpdaterScheduleFlow","param":{},"step":[{"active":true,"data":{},"input":{"ref":"account_updater_schedule_ref01"},"match":{"account_id":"account01"},"op":"create","spec":[],"valid":[],"index$":0}]}, 'AccountUpdaterSchedule')
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select


    // CREATE
    const account_updater_schedule_ref01_ent = client.AccountUpdaterSchedule()
    let account_updater_schedule_ref01_data = setup.data.new.account_updater_schedule['account_updater_schedule_ref01']
    account_updater_schedule_ref01_data['account_id'] = setup.idmap['account01']

    account_updater_schedule_ref01_data = (await account_updater_schedule_ref01_ent.create(account_updater_schedule_ref01_data)).data()
    assert(null != account_updater_schedule_ref01_data)


  })
})



function basicSetup(extra?: any) {
  // TODO: fix test def options
  const options: any = {} // null

  // TODO: needs test utility to resolve path
  const entityDataFile =
    Path.resolve(__dirname, 
      '../../../../.sdk/test/entity/account_updater_schedule/AccountUpdaterScheduleTestData.json')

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
    ['account_updater_schedule01','account_updater_schedule02','account_updater_schedule03','account01','account02','account03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_ENTID': idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY': '',
    'BLUEFIN_PAYCONEX_SECRET': '',
  })

  idmap = env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_ENTID']

  const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_ENTID']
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
  
