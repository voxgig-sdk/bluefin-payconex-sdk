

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


loadEnvLocal(__dirname + '/../../../.env.local')


describe('IFrameInstanceEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
  afterEach(liveDelay('BLUEFIN_PAYCONEX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = BluefinPayconexSDK.test()
    const ent = testsdk.IFrameInstance()
    assert(null != ent)
  })


  test('basic', async (t) => {

    const live = 'TRUE' === process.env.BLUEFIN_PAYCONEX_TEST_LIVE
    for (const op of ['load']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'i_frame_instance.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"id":{"a":true,"h":"Id","n":"id","r":false,"t":"`$STRING`","key$":"id","index$":0}},"id":{"field":"id","name":"id"},"name":"i_frame_instance","op":{"load":{"input":"data","name":"load","points":[{"a":true,"co":{"id":"GET /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}","source":"openapi3","version":2},"g":{"params":[{"a":true,"ex":120615523104,"k":"param","n":"account_id","or":"account_id","r":true,"t":"`$STRING`","index$":0},{"a":true,"ex":"ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9","k":"param","n":"id","or":"iframe_instance_id","r":true,"t":"`$STRING`","index$":1},{"a":true,"ex":"ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9","k":"param","n":"payment_iframe_id","or":"iframe_id","r":true,"t":"`$STRING`","index$":2}]},"k":"http","m":"GET","o":"/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}","q":{"exist":["account_id","id","payment_iframe_id"]},"r":{"param":{"accountId":"account_id","iframeId":"payment_iframe_id","iframeInstanceId":"id"}},"s":[{"lit":"api"},{"lit":"v4"},{"lit":"accounts"},{"var":"account_id"},{"lit":"payment-iframe"},{"var":"payment_iframe_id"},{"lit":"instance"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"load"}},"relations":{"ancestors":[["$.main.kit.entity.payment_iframe"]]},"key$":"i_frame_instance","name__orig":"i_frame_instance","Name":"IFrameInstance","name_":"i_frame_instance","name-":"i-frame-instance","NAME":"I_FRAME_INSTANCE","index$":10}, {"active":true,"entity":"i_frame_instance","key$":"BasicIFrameInstanceFlow","kind":"basic","name":"BasicIFrameInstanceFlow","param":{},"step":[{"a":true,"d":{},"i":{"ref":"i_frame_instance_ref01","srcdatavar":"i_frame_instance_ref01_data","suffix":"_dt0"},"m":{"account_id":"account01","id":"i_frame_instance01","payment_iframe_id":"payment_iframe01"},"o":"load","s":[],"v":[{"apply":"TextFieldMark","def":{"mark":"Mark01-i_frame_instance_ref01"}}],"index$":0}]}, 'IFrameInstance', {"GET /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/{iframeInstanceId}":{"protocol":"http","parameters":[{"name":"accountId","in":"path","required":true,"schema":{"type":"string","example":120615523104,"pattern":"^\\d{12}$"},"index$":0},{"name":"iframeId","in":"path","required":true,"schema":{"type":"string","example":"ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9","pattern":"^ifr_[0-9a-fA-F]{32}$"},"index$":1},{"name":"iframeInstanceId","in":"path","required":true,"schema":{"type":"string","example":"ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9","pattern":"^ifri_[0-9a-fA-F]{32}$"},"index$":2}]}})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let i_frame_instance_ref01_data = Object.values(setup.data.existing.i_frame_instance)[0] as any

    // LOAD
    const i_frame_instance_ref01_ent = client.IFrameInstance()
    const i_frame_instance_ref01_match_dt0: any = {}
    i_frame_instance_ref01_match_dt0.id = i_frame_instance_ref01_data.id
    const i_frame_instance_ref01_data_dt0 = (await i_frame_instance_ref01_ent.load(i_frame_instance_ref01_match_dt0)).data()
    assert(i_frame_instance_ref01_data_dt0.id === i_frame_instance_ref01_data.id)


  })
})



function basicSetup(extra?: any) {
  // TODO: fix test def options
  const options: any = {} // null

  // TODO: needs test utility to resolve path
  const entityDataFile =
    Path.resolve(__dirname, 
      '../../../../.sdk/test/entity/i_frame_instance/IFrameInstanceTestData.json')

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
    ['i_frame_instance01','i_frame_instance02','i_frame_instance03','payment_iframe01','payment_iframe02','payment_iframe03','account01'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID': idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY': '',
    'BLUEFIN_PAYCONEX_SECRET': '',
  })

  idmap = env['BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID']

  const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID']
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
  
