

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


describe('WebhookEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
  afterEach(liveDelay('BLUEFIN_PAYCONEX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = BluefinPayconexSDK.test()
    const ent = testsdk.Webhook()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } })
    await assert.rejects(client.Webhook().list({"account_id":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })

  test('create-route', async () => {
    const client = BluefinPayconexSDK.test()
    const given: any = { account_id: "route101" }
    const dflt = BluefinPayconexSDK.test(undefined, { params: given })
    for (const [ent, data] of [[client.Webhook(given), {}], [client.Webhook(), given], [dflt.Webhook(), {}]] as any[]) {
      const explain: any = {}
      await ent.create({ ...data }, { explain })
      for (const val of Object.values(given)) {
        assert(String(explain.fetchdef?.url).includes(String(val)), String(explain.fetchdef?.url))
      }
    }
  })

  test('direct-route', async () => {
    const given = { account_id: "route101" }
    const fetchdef: any = await BluefinPayconexSDK.test(undefined, { params: given })
      .prepare({ path: "/api/v4/accounts/{accountId}/webhooks", method: 'GET' })
    for (const val of Object.values(given)) {
      assert(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef))
    }
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE
    for (const op of ['create', 'list', 'update', 'load', 'remove']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'webhook.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"event":{"a":true,"h":"Event","n":"event","r":true,"t":"`$STRING`","key$":"event","index$":0},"id":{"a":true,"fo":"uuid","h":"Id","n":"id","r":false,"t":"`$STRING`","key$":"id","index$":1},"url":{"a":true,"fo":"url","h":"Url","n":"url","r":true,"sh":"Where we should sent a notification about updates","t":"`$STRING`","key$":"url","index$":2}},"id":{"field":"id","name":"id"},"name":"webhook","op":{"create":{"input":"data","name":"create","points":[{"a":true,"bf":["event","url"],"co":{"id":"POST /api/v4/accounts/{accountId}/webhooks","source":"openapi3","version":2},"g":{"params":[{"a":true,"ex":"120615523104","k":"param","n":"account_id","or":"accountId","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"POST","o":"/api/v4/accounts/{accountId}/webhooks","q":{"exist":["account_id"]},"r":{"param":{"accountId":"account_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"webhooks"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"create"},"list":{"input":"data","name":"list","points":[{"a":true,"co":{"id":"GET /api/v4/accounts/{accountId}/webhooks","source":"openapi3","version":2},"g":{"params":[{"a":true,"ex":"120615523104","k":"param","n":"account_id","or":"accountId","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"GET","o":"/api/v4/accounts/{accountId}/webhooks","q":{"exist":["account_id"]},"r":{"param":{"accountId":"account_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"webhooks"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"list"},"load":{"input":"data","name":"load","points":[{"a":true,"co":{"id":"GET /api/v4/accounts/{accountId}/webhooks/{webhookID}","source":"openapi3","version":2},"g":{"params":[{"a":true,"ex":120615523104,"k":"param","n":"account_id","or":"accountId","r":true,"t":"`$STRING`","index$":0},{"a":true,"ex":"wbh_d193148ac2624de7b43a191682a8822f","k":"param","n":"id","or":"webhookID","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"GET","o":"/api/v4/accounts/{accountId}/webhooks/{webhookID}","q":{"exist":["account_id","id"]},"r":{"param":{"accountId":"account_id","webhookID":"id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"webhooks"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"load"},"remove":{"input":"data","name":"remove","points":[{"a":true,"co":{"id":"DELETE /api/v4/accounts/{accountId}/webhooks/{webhookID}","source":"openapi3","version":2},"g":{"params":[{"a":true,"ex":120615523104,"k":"param","n":"account_id","or":"accountId","r":true,"t":"`$STRING`","index$":0},{"a":true,"ex":"wbh_d193148ac2624de7b43a191682a8822f","k":"param","n":"id","or":"webhookID","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"DELETE","o":"/api/v4/accounts/{accountId}/webhooks/{webhookID}","q":{"exist":["account_id","id"]},"r":{"param":{"accountId":"account_id","webhookID":"id"}},"s":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"webhooks"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"remove"},"update":{"input":"data","name":"update","points":[{"a":true,"bf":["event","url"],"co":{"id":"PATCH /api/v4/accounts/{accountId}/webhooks/{webhookID}","source":"openapi3","version":2},"g":{"params":[{"a":true,"ex":120615523104,"k":"param","n":"account_id","or":"accountId","r":true,"t":"`$STRING`","index$":0},{"a":true,"ex":"wbh_d193148ac2624de7b43a191682a8822f","k":"param","n":"id","or":"webhookID","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"PATCH","o":"/api/v4/accounts/{accountId}/webhooks/{webhookID}","q":{"exist":["account_id","id"]},"r":{"param":{"accountId":"account_id","webhookID":"id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"webhooks"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"update"}},"relations":{"ancestors":[["$.main.kit.entity.account"]]},"key$":"webhook","fact":{"desc":{"cell":"","code":"","codecell":"","flat":"","inline":"","label":"","link":"","raw":"","text":"","vendor":true}},"name__orig":"webhook","Name":"Webhook","name_":"webhook","name-":"webhook","NAME":"WEBHOOK","index$":18}, {"active":true,"entity":"webhook","key$":"BasicWebhookFlow","kind":"basic","name":"BasicWebhookFlow","param":{},"step":[{"a":true,"d":{},"i":{"ref":"webhook_ref01"},"m":{"account_id":"account01"},"o":"create","s":[],"v":[],"index$":0},{"a":true,"d":{},"i":{},"m":{"account_id":"account01"},"o":"list","s":[],"v":[{"apply":"ItemExists","def":{"ref":"webhook_ref01"}}],"index$":1},{"a":true,"d":{"account_id":"account01"},"i":{"ref":"webhook_ref01","srcdatavar":"webhook_ref01_data","suffix":"_up0","textfield":"event"},"m":{},"o":"update","s":[{"apply":"TextFieldMark","def":{"mark":"Mark01-webhook_ref01"}}],"v":[],"index$":2},{"a":true,"d":{},"i":{"ref":"webhook_ref01","srcdatavar":"webhook_ref01_data","suffix":"_dt0"},"m":{"account_id":"account01","id":"webhook01"},"o":"load","s":[],"v":[{"apply":"TextFieldMark","def":{"mark":"Mark01-webhook_ref01"}}],"index$":3,"route":"GET /api/v4/accounts/{accountId}/webhooks/{webhookID}","record":{}},{"a":true,"d":{},"i":{"ref":"webhook_ref01","suffix":"_rm0"},"m":{"account_id":"account01","id":"webhook01"},"o":"remove","s":[],"v":[],"index$":4},{"a":true,"d":{},"i":{"suffix":"_rt0"},"m":{"account_id":"account01"},"o":"list","s":[],"v":[{"apply":"ItemNotExists","def":{"ref":"webhook_ref01"}}],"index$":5}]}, 'Webhook', {"POST /api/v4/accounts/{accountId}/webhooks":{"protocol":"http","requestBody":{"description":"Webhook Details.","required":true,"content":{"application/json":{"schema":{"required":["event","url"],"type":"object","properties":{"url":{"type":"string","description":"Where we should sent a notification about updates","format":"url","example":"https://thetiredwindow.com/bfaccountupdate/webhook","key$":"url"},"event":{"type":"string","example":"ACCOUNT_UPDATER_BATCH_UPDATES","enum":["ACCOUNT_UPDATER_BATCH_UPDATES"],"key$":"event"}},"x-ref":"#/components/schemas/Webhook"}}}},"parameters":[{"name":"accountId","in":"path","required":true,"schema":{"type":"string","example":"120615523104","pattern":"^\\d{12}$"},"index$":0}]},"GET /api/v4/accounts/{accountId}/webhooks":{"protocol":"http","parameters":[{"name":"accountId","in":"path","required":true,"schema":{"type":"string","example":"120615523104","pattern":"^\\d{12}$"},"index$":0}]},"GET /api/v4/accounts/{accountId}/webhooks/{webhookID}":{"protocol":"http","parameters":[{"name":"accountId","in":"path","required":true,"schema":{"type":"string","example":120615523104,"pattern":"^\\d{12}$"},"index$":0},{"name":"webhookID","in":"path","required":true,"schema":{"type":"string","example":"wbh_d193148ac2624de7b43a191682a8822f"},"index$":1}]},"DELETE /api/v4/accounts/{accountId}/webhooks/{webhookID}":{"protocol":"http","parameters":[{"name":"accountId","in":"path","required":true,"schema":{"type":"string","example":120615523104,"pattern":"^\\d{12}$"},"index$":0},{"name":"webhookID","in":"path","required":true,"schema":{"type":"string","example":"wbh_d193148ac2624de7b43a191682a8822f"},"index$":1}]},"PATCH /api/v4/accounts/{accountId}/webhooks/{webhookID}":{"protocol":"http","requestBody":{"description":"Webhook Details.","required":true,"content":{"application/json":{"schema":{"required":["event","url"],"type":"object","properties":{"url":{"type":"string","description":"Where we should sent a notification about updates","format":"url","example":"https://thetiredwindow.com/bfaccountupdate/webhook","key$":"url"},"event":{"type":"string","example":"ACCOUNT_UPDATER_BATCH_UPDATES","enum":["ACCOUNT_UPDATER_BATCH_UPDATES"],"key$":"event"}},"x-ref":"#/components/schemas/Webhook"}}}},"parameters":[{"name":"accountId","in":"path","required":true,"schema":{"type":"string","example":120615523104,"pattern":"^\\d{12}$"},"index$":0},{"name":"webhookID","in":"path","required":true,"schema":{"type":"string","example":"wbh_d193148ac2624de7b43a191682a8822f"},"index$":1}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"webhook.create.0":"GET-only live run: needs POST /api/v4/accounts/{accountId}/webhooks","webhook.update.2":"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/webhooks/{webhookID}","webhook.remove.4":"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/webhooks/{webhookID}","webhook.list.5":"GET-only live run: checks a removal this run does not make"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select


    // CREATE
    const webhook_ref01_ent = client.Webhook()
    let webhook_ref01_data = setup.data.new.webhook['webhook_ref01']
    webhook_ref01_data['account_id'] = setup.idmap['account01']

    webhook_ref01_data = (await webhook_ref01_ent.create(webhook_ref01_data)).data()
    assert(null != webhook_ref01_data.id)


    // LIST
    const webhook_ref01_match: any = {}
    webhook_ref01_match['account_id'] = setup.idmap['account01']

    const webhook_ref01_list = (await webhook_ref01_ent.list(webhook_ref01_match)).map((e: any) => e.data())

    assert(!isempty(select(webhook_ref01_list, { id: webhook_ref01_data.id })))


    // UPDATE
    const webhook_ref01_data_up0: any = {}
    webhook_ref01_data_up0.id = webhook_ref01_data.id
    webhook_ref01_data_up0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01']

    const webhook_ref01_markdef_up0 = { name: 'event', value: 'Mark01-webhook_ref01_' + setup.now }
    ;(webhook_ref01_data_up0 as any)[webhook_ref01_markdef_up0.name] = webhook_ref01_markdef_up0.value

    const webhook_ref01_resdata_up0 = (await webhook_ref01_ent.update(webhook_ref01_data_up0)).data()
    assert(webhook_ref01_resdata_up0.id === webhook_ref01_data_up0.id)

    assert((webhook_ref01_resdata_up0 as any)[webhook_ref01_markdef_up0.name] === webhook_ref01_markdef_up0.value)


    // LOAD
    const webhook_ref01_match_dt0: any = {}
    webhook_ref01_match_dt0.id = webhook_ref01_data.id
    webhook_ref01_match_dt0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01']
    const webhook_ref01_data_dt0 = (await webhook_ref01_ent.load(webhook_ref01_match_dt0)).data()
    assert(webhook_ref01_data_dt0.id === webhook_ref01_data.id)


    // REMOVE
    const webhook_ref01_match_rm0: any = { id: webhook_ref01_data.id }
    webhook_ref01_match_rm0['account_id'] = setup.idmap['account_id'] ?? setup.idmap['account01']
    await webhook_ref01_ent.remove(webhook_ref01_match_rm0)
  

    // LIST
    const webhook_ref01_match_rt0: any = {}
    webhook_ref01_match_rt0['account_id'] = setup.idmap['account01']

    const webhook_ref01_list_rt0 = (await webhook_ref01_ent.list(webhook_ref01_match_rt0)).map((e: any) => e.data())

    assert(isempty(select(webhook_ref01_list_rt0, { id: webhook_ref01_data.id })))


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
      '../../../../.sdk/test/entity/webhook/WebhookTestData.json')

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
    ['webhook01','webhook02','webhook03','account01','account02','account03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID': idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY': '',
    'BLUEFIN_PAYCONEX_SECRET': '',
  })

  idmap = env['BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID']

  const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID']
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
  
