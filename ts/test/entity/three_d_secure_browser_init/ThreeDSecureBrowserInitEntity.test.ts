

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


describe('ThreeDSecureBrowserInitEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
  afterEach(liveDelay('BLUEFIN_PAYCONEX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = BluefinPayconexSDK.test()
    const ent = testsdk.ThreeDSecureBrowserInit()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = BluefinPayconexSDK.test(undefined, { feature: { validate: { active: true } } })
    await assert.rejects(client.ThreeDSecureBrowserInit().create({"account_id":1,"expiry":"x","pan":"x"} as any),
      (err: any) => 'validate_failed' === err.code)
  })

  test('create-route', async () => {
    const client = BluefinPayconexSDK.test()
    const given: any = { account_id: "route101" }
    const dflt = BluefinPayconexSDK.test(undefined, { params: given })
    for (const [ent, data] of [[client.ThreeDSecureBrowserInit(given), {}], [client.ThreeDSecureBrowserInit(), given], [dflt.ThreeDSecureBrowserInit(), {}]] as any[]) {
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
      .prepare({ path: "/api/v4/accounts/{accountId}/3DS/init-card-details", method: 'GET' })
    for (const val of Object.values(given)) {
      assert(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef))
    }
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE
    for (const op of ['create']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'three_d_secure_browser_init.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"acsResultUrl":{"a":true,"h":"Acs Result Url","n":"acsResultUrl","r":false,"sh":"acs result checker url","t":["`$ONE`",["`$STRING`","`$NULL`"]],"key$":"acsResultUrl","index$":0},"acsUrl":{"a":true,"h":"Acs Url","n":"acsUrl","r":false,"sh":"acs url","t":["`$ONE`",["`$STRING`","`$NULL`"]],"key$":"acsUrl","index$":1},"cvv":{"a":true,"fo":"number","h":"Cvv","n":"cvv","r":false,"t":"`$STRING`","key$":"cvv","index$":2},"expiry":{"a":true,"h":"Expiry","n":"expiry","r":true,"sh":"The expiration date of the card","t":"`$STRING`","key$":"expiry","index$":3},"pan":{"a":true,"fo":"number","h":"Pan","n":"pan","r":true,"t":"`$STRING`","key$":"pan","index$":4},"paymentDetailsReference":{"a":true,"h":"Payment Details Reference","n":"paymentDetailsReference","r":false,"sh":"This is a reference to your payment details, separate to your Bluefin Payment token reference","t":"`$STRING`","key$":"paymentDetailsReference","index$":5},"serverTransactionID":{"a":true,"h":"Server Transaction Id","n":"serverTransactionID","r":false,"sh":"server transaction id","t":"`$STRING`","key$":"serverTransactionID","index$":6},"status":{"a":true,"h":"Status","n":"status","r":false,"sh":"3DS Internal status","t":"`$STRING`","key$":"status","index$":7},"threeDSecureData":{"a":true,"h":"Three D Secure Data","n":"threeDSecureData","r":false,"sh":"Acs method base 64 encoded url and token","t":"`$STRING`","key$":"threeDSecureData","index$":8},"threeDSecureId":{"a":true,"h":"Three D Secure Id","n":"threeDSecureId","r":false,"sh":"3DSecure transaction id","t":"`$STRING`","key$":"threeDSecureId","index$":9}},"name":"three_d_secure_browser_init","op":{"create":{"input":"data","name":"create","points":[{"a":true,"bf":["cvv","expiry","pan"],"co":{"id":"POST /api/v4/accounts/{accountId}/3DS/init-card-details","source":"openapi3","version":2},"g":{"params":[{"a":true,"ex":"120615523104","k":"param","n":"account_id","or":"accountId","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"POST","o":"/api/v4/accounts/{accountId}/3DS/init-card-details","q":{"exist":["account_id"]},"r":{"param":{"accountId":"account_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"3DS"},{"lit":"init-card-details"}],"t":{"req":{"cvv":"`reqdata.cvv`","expiry":"`reqdata.expiry`","pan":"`reqdata.pan`"},"res":"`body`"},"index$":0}],"key$":"create"}},"relations":{"ancestors":[["$.main.kit.entity.account"]]},"key$":"three_d_secure_browser_init","fact":{"desc":{"cell":"","code":"","codecell":"","flat":"","inline":"","label":"","link":"","raw":"","text":"","vendor":true}},"name__orig":"three_d_secure_browser_init","Name":"ThreeDSecureBrowserInit","name_":"three_d_secure_browser_init","name-":"three-d-secure-browser-init","NAME":"THREE_D_SECURE_BROWSER_INIT","index$":15}, {"active":true,"entity":"three_d_secure_browser_init","key$":"BasicThreeDSecureBrowserInitFlow","kind":"basic","name":"BasicThreeDSecureBrowserInitFlow","param":{},"step":[{"a":true,"d":{},"i":{"ref":"three_d_secure_browser_init_ref01"},"m":{"account_id":"account01"},"o":"create","s":[],"v":[],"index$":0}]}, 'ThreeDSecureBrowserInit', {"POST /api/v4/accounts/{accountId}/3DS/init-card-details":{"protocol":"http","requestBody":{"required":true,"description":"???","content":{"application/json":{"schema":{"type":"object","additionalProperties":false,"required":["pan","expiry"],"properties":{"pan":{"type":"string","format":"number","minLength":13,"maxLength":19,"example":"4444333322221111","key$":"pan"},"expiry":{"type":"string","example":"1233","description":"The expiration date of the card","pattern":"^[\\d]{3,4}$","key$":"expiry"},"cvv":{"type":"string","format":"number","minLength":3,"maxLength":4,"example":"555","key$":"cvv"}}}}}},"parameters":[{"name":"accountId","in":"path","required":true,"schema":{"type":"string","example":"120615523104","pattern":"^\\d{12}$"},"index$":0}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"three_d_secure_browser_init.create.0":"GET-only live run: needs POST /api/v4/accounts/{accountId}/3DS/init-card-details"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select


    // CREATE
    const three_d_secure_browser_init_ref01_ent = client.ThreeDSecureBrowserInit()
    let three_d_secure_browser_init_ref01_data = setup.data.new.three_d_secure_browser_init['three_d_secure_browser_init_ref01']
    three_d_secure_browser_init_ref01_data['account_id'] = setup.idmap['account01']

    three_d_secure_browser_init_ref01_data = (await three_d_secure_browser_init_ref01_ent.create(three_d_secure_browser_init_ref01_data)).data()
    assert(null != three_d_secure_browser_init_ref01_data)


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
      '../../../../.sdk/test/entity/three_d_secure_browser_init/ThreeDSecureBrowserInitTestData.json')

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
    ['three_d_secure_browser_init01','three_d_secure_browser_init02','three_d_secure_browser_init03','account01','account02','account03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID': idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY': '',
    'BLUEFIN_PAYCONEX_SECRET': '',
  })

  idmap = env['BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID']

  const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_THREE_D_SECURE_BROWSER_INIT_ENTID']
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
  
