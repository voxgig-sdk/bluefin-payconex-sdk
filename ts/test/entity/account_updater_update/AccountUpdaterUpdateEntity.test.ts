

import Path from 'node:path'
import * as Fs from 'node:fs'
import { createHash } from 'node:crypto'

import { test, describe, afterEach } from 'node:test'
import assert from 'node:assert'
import { createLiveTransport } from '../../live-runner'
import { runLiveEntity } from '../../live-entity'


import { BluefinPayconexSDK, BaseFeature, config, stdutil } from '../../..'

import {
  envOverride,
  fileContent,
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


loadEnvLocal(__dirname + '/../../../../.env.local')


describe('AccountUpdaterUpdateEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
  afterEach(liveDelay('BLUEFIN_PAYCONEX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = BluefinPayconexSDK.test()
    const ent = testsdk.AccountUpdaterUpdate()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } })
    await assert.rejects(client.AccountUpdaterUpdate().list({"account_id":1,"update_id":"x"} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE
    for (const op of ['list']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'account_updater_update.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"accountUpdaterScheduleRecordId":{"a":true,"h":"Account Updater Schedule Record Id","n":"accountUpdaterScheduleRecordId","r":false,"sh":"The Account Updater Schedule record associated with this update","t":"`$STRING`","key$":"accountUpdaterScheduleRecordId","index$":0},"format":{"a":true,"h":"Format","n":"format","r":false,"sh":"The formats that an Account Updater schedule can be created with, and that the values can be returned in.","t":"`$STRING`","key$":"format","index$":1},"id":{"a":true,"h":"Id","n":"id","r":false,"sh":"The ID of this specific update","t":"`$STRING`","key$":"id","index$":2},"newExpiry":{"a":true,"h":"New Expiry","n":"newExpiry","r":false,"sh":"The new expiry that was fetched from the Account Updater","t":"`$STRING`","key$":"newExpiry","index$":3},"newToken":{"a":true,"h":"New Token","n":"newToken","r":false,"sh":"The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, or a raw PAN, depending on the requested format)","t":"`$STRING`","key$":"newToken","index$":4},"oldExpiry":{"a":true,"h":"Old Expiry","n":"oldExpiry","r":false,"sh":"The old expiry from before the update happened","t":"`$STRING`","key$":"oldExpiry","index$":5},"oldToken":{"a":true,"h":"Old Token","n":"oldToken","r":false,"sh":"The old token that was provided to be updated (Note: this can be either a ShieldConex or PayConex token, depending on how the schedule was created)","t":"`$STRING`","key$":"oldToken","index$":6},"recurringSchedules":{"a":true,"h":"Recurring Schedules","n":"recurringSchedules","r":false,"sh":"The list of PayConex recurring schedules associated with this update","t":"`$ARRAY`","key$":"recurringSchedules","index$":7},"status":{"a":true,"h":"Status","n":"status","r":false,"sh":"The status that was returned for a specific update request from the AccountUpdater Service.","t":"`$STRING`","key$":"status","index$":8},"updateId":{"a":true,"h":"Update Id","n":"updateId","r":false,"sh":"The ID linking updates together","t":"`$STRING`","key$":"updateId","index$":9},"updatedAt":{"a":true,"fo":"date-time","h":"Updated At","n":"updatedAt","r":false,"sh":"The time that the record was updated at","t":"`$STRING`","key$":"updatedAt","index$":10}},"id":{"field":"id","name":"id"},"name":"account_updater_update","op":{"list":{"input":"data","name":"list","points":[{"a":true,"co":{"id":"GET /api/v4/accounts/{account}/account-updater/updates/{updateId}","source":"openapi3","version":2},"g":{"params":[{"a":true,"ex":120615523104,"k":"param","n":"account_id","or":"account","r":true,"t":"`$STRING`","index$":0},{"a":true,"ex":120615523104,"k":"param","n":"update_id","or":"updateId","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"GET","o":"/api/v4/accounts/{account}/account-updater/updates/{updateId}","q":{"exist":["account_id","update_id"]},"r":{"param":{"account":"account_id","updateId":"update_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"account-updater"},{"lit":"updates"},{"var":"update_id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"list"}},"relations":{"ancestors":[["$.main.kit.entity.account"]]},"key$":"account_updater_update","fact":{"desc":{"cell":"","code":"","codecell":"","flat":"","inline":"","label":"","link":"","raw":"","text":"","vendor":true}},"name__orig":"account_updater_update","Name":"AccountUpdaterUpdate","name_":"account_updater_update","name-":"account-updater-update","NAME":"ACCOUNT_UPDATER_UPDATE","index$":3}, {"active":true,"entity":"account_updater_update","key$":"BasicAccountUpdaterUpdateFlow","kind":"basic","name":"BasicAccountUpdaterUpdateFlow","param":{},"step":[{"a":true,"d":{},"i":{},"m":{"account_id":"account01","update_id":"update01"},"o":"list","s":[],"v":[{"apply":"ItemExists","def":{"ref":"account_updater_update_ref01"}}],"index$":0}]}, 'AccountUpdaterUpdate', {"GET /api/v4/accounts/{account}/account-updater/updates/{updateId}":{"protocol":"http","parameters":[{"name":"account","in":"path","required":true,"schema":{"type":"string","example":120615523104,"pattern":"^\\d{12}$"},"index$":0},{"name":"updateId","in":"path","required":true,"schema":{"type":"string","example":120615523104,"pattern":"^aupres_[\\dA-Za-z]{32}$"},"index$":1}]}}, { strict: LIVE_STRICT, t })
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let account_updater_update_ref01_data = Object.values(setup.data.existing.account_updater_update)[0] as any

    // LIST
    const account_updater_update_ref01_ent = client.AccountUpdaterUpdate()
    const account_updater_update_ref01_match: any = {}
    account_updater_update_ref01_match['account_id'] = setup.idmap['account01']
    account_updater_update_ref01_match['update_id'] = setup.idmap['update01']

    const account_updater_update_ref01_list = (await account_updater_update_ref01_ent.list(account_updater_update_ref01_match)).map((e: any) => e.data())


  })

  // <[SLOT:file]>
})



// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const LIVE_STRICT = true

function basicSetup(extra?: any) {
  // TODO: fix test def options
  const options: any = {} // null

  // TODO: needs test utility to resolve path
  const entityDataFile =
    Path.resolve(__dirname, 
      '../../../../.sdk/test/entity/account_updater_update/AccountUpdaterUpdateTestData.json')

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
    ['account_updater_update01','account_updater_update02','account_updater_update03','account01','account02','account03','update01'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID': idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY': '',
    'BLUEFIN_PAYCONEX_SECRET': '',
  })

  idmap = env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID']

  const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID']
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
  
