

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


describe('ApplePayMerchantDetailEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
  afterEach(liveDelay('BLUEFIN_PAYCONEX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = BluefinPayconexSDK.test()
    const ent = testsdk.ApplePayMerchantDetail()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } })
    await assert.rejects(client.ApplePayMerchantDetail().load({"account_id":"x"} as any),
      (err: any) => 'validate_failed' === err.code)
  })

  test('create-route', async () => {
    const client = BluefinPayconexSDK.test()
    const given: any = { account_id: 101 }
    const dflt = BluefinPayconexSDK.test(undefined, { params: given })
    for (const [ent, data] of [[client.ApplePayMerchantDetail(given), {}], [client.ApplePayMerchantDetail(), given], [dflt.ApplePayMerchantDetail(), {}]] as any[]) {
      const explain: any = {}
      await ent.create({ ...data }, { explain })
      for (const val of Object.values(given)) {
        assert(String(explain.fetchdef?.url).includes(String(val)), String(explain.fetchdef?.url))
      }
    }
  })

  test('direct-route', async () => {
    const given = { account_id: 101 }
    const fetchdef: any = await BluefinPayconexSDK.test(undefined, { params: given })
      .prepare({ path: "/api/v4/accounts/{accountId}/applePay/enrollment", method: 'GET' })
    for (const val of Object.values(given)) {
      assert(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef))
    }
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE
    for (const op of ['create', 'load']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'apple_pay_merchant_detail.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"domains":{"a":true,"h":"Domains","n":"domains","r":true,"sh":"The list of domains registered with ApplePay","t":"`$ARRAY`","key$":"domains","index$":0},"merchantUrl":{"a":true,"h":"Merchant Url","n":"merchantUrl","op":{"create":{"req":false,"type":"`$STRING`"}},"r":true,"sh":"The Merchant URL","t":"`$STRING`","key$":"merchantUrl","index$":1},"partnerMerchantName":{"a":true,"h":"Partner Merchant Name","n":"partnerMerchantName","r":false,"sh":"The display name of the merchant","t":"`$STRING`","key$":"partnerMerchantName","index$":2},"payconexAccountId":{"a":true,"h":"Payconex Account Id","n":"payconexAccountId","r":true,"sh":"The Account ID of the account that made the request","t":"`$STRING`","key$":"payconexAccountId","index$":3}},"name":"apple_pay_merchant_detail","op":{"create":{"input":"data","name":"create","points":[{"a":true,"bf":["domains","merchantUrl"],"co":{"id":"POST /api/v4/accounts/{accountId}/applePay/enrollment","source":"openapi3","version":2},"g":{"params":[{"a":true,"k":"param","n":"account_id","or":"accountId","r":true,"t":"`$INTEGER`","index$":0}]},"k":"http","m":"POST","o":"/api/v4/accounts/{accountId}/applePay/enrollment","q":{"exist":["account_id"]},"r":{"param":{"accountId":"account_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"applePay"},{"lit":"enrollment"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"create"},"load":{"input":"data","name":"load","points":[{"a":true,"co":{"id":"GET /api/v4/accounts/{accountId}/applePay/enrollment","source":"openapi3","version":2},"g":{"params":[{"a":true,"k":"param","n":"account_id","or":"accountId","r":true,"t":"`$INTEGER`","index$":0}]},"k":"http","m":"GET","o":"/api/v4/accounts/{accountId}/applePay/enrollment","q":{"exist":["account_id"]},"r":{"param":{"accountId":"account_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"applePay"},{"lit":"enrollment"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"load"}},"relations":{"ancestors":[["$.main.kit.entity.account"]]},"key$":"apple_pay_merchant_detail","fact":{"desc":{"cell":"","code":"","codecell":"","flat":"","inline":"","label":"","link":"","raw":"","text":"","vendor":true}},"name__orig":"apple_pay_merchant_detail","Name":"ApplePayMerchantDetail","name_":"apple_pay_merchant_detail","name-":"apple-pay-merchant-detail","NAME":"APPLE_PAY_MERCHANT_DETAIL","index$":6}, {"active":true,"entity":"apple_pay_merchant_detail","key$":"BasicApplePayMerchantDetailFlow","kind":"basic","name":"BasicApplePayMerchantDetailFlow","param":{},"step":[{"a":true,"d":{},"i":{"ref":"apple_pay_merchant_detail_ref01"},"m":{"account_id":"account01"},"o":"create","s":[],"v":[],"index$":0},{"a":true,"d":{},"i":{"ref":"apple_pay_merchant_detail_ref01","srcdatavar":"apple_pay_merchant_detail_ref01_data","suffix":"_dt0"},"m":{"id":"apple_pay_merchant_detail01"},"o":"load","s":[],"v":[{"apply":"TextFieldMark","def":{"mark":"Mark01-apple_pay_merchant_detail_ref01"}}],"index$":1}]}, 'ApplePayMerchantDetail', {"POST /api/v4/accounts/{accountId}/applePay/enrollment":{"protocol":"http","requestBody":{"content":{"application/json":{"schema":{"type":"object","properties":{"domains":{"type":"array","items":{"type":"string","format":"url"},"key$":"domains"},"merchantUrl":{"type":"string","key$":"merchantUrl"}},"required":["domains"]}}}},"parameters":[{"in":"path","name":"accountId","schema":{"type":"integer","pattern":"^\\d{12}$"},"required":true,"description":"Numeric ID of the account to be registered","index$":0}]},"GET /api/v4/accounts/{accountId}/applePay/enrollment":{"protocol":"http","parameters":[{"in":"path","name":"accountId","schema":{"type":"integer","pattern":"^\\d{12}$"},"required":true,"description":"Numeric ID of the account to get","index$":0}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"apple_pay_merchant_detail.create.0":"GET-only live run: needs POST /api/v4/accounts/{accountId}/applePay/enrollment"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select


    // CREATE
    const apple_pay_merchant_detail_ref01_ent = client.ApplePayMerchantDetail()
    let apple_pay_merchant_detail_ref01_data = setup.data.new.apple_pay_merchant_detail['apple_pay_merchant_detail_ref01']
    apple_pay_merchant_detail_ref01_data['account_id'] = setup.idmap['account01']

    apple_pay_merchant_detail_ref01_data = (await apple_pay_merchant_detail_ref01_ent.create(apple_pay_merchant_detail_ref01_data)).data()
    assert(null != apple_pay_merchant_detail_ref01_data)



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
      '../../../../.sdk/test/entity/apple_pay_merchant_detail/ApplePayMerchantDetailTestData.json')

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
    ['apple_pay_merchant_detail01','apple_pay_merchant_detail02','apple_pay_merchant_detail03','account01','account02','account03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID': idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY': '',
    'BLUEFIN_PAYCONEX_SECRET': '',
  })

  idmap = env['BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID']

  const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID']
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
  
