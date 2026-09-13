
const envlocal = __dirname + '/../../../.env.local'
require('dotenv').config({ quiet: true, path: [envlocal] })

const Path = require('node:path')
const Fs = require('node:fs')

const { test, describe, afterEach } = require('node:test')
const assert = require('node:assert')


const { BluefinPayconexSDK, BaseFeature, stdutil, config } = require('../../..')

const {
  envOverride,
  liveClientOptions,
  liveDelay,
  makeCtrl,
  makeMatch,
  makeReqdata,
  makeStepData,
  makeValid,
} = require('../../utility')


describe('AccountUpdaterSubscriptionWithResultEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
  afterEach(liveDelay('BLUEFIN_PAYCONEX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = BluefinPayconexSDK.test()
    const ent = testsdk.AccountUpdaterSubscriptionWithResult()
    assert(null != ent)
  })


  test('basic', async () => {

    const setup = basicSetup()
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select


    // CREATE
    const account_updater_subscription_with_result_ref01_ent = client.AccountUpdaterSubscriptionWithResult()
    let account_updater_subscription_with_result_ref01_data = setup.data.new.account_updater_subscription_with_result['account_updater_subscription_with_result_ref01']
    account_updater_subscription_with_result_ref01_data['account_id'] = setup.idmap['account01']
    account_updater_subscription_with_result_ref01_data['subscription_id'] = setup.idmap['subscription01']

    account_updater_subscription_with_result_ref01_data = (await account_updater_subscription_with_result_ref01_ent.create(account_updater_subscription_with_result_ref01_data)).data()
    assert(null != account_updater_subscription_with_result_ref01_data.id)


    // UPDATE
    const account_updater_subscription_with_result_ref01_data_up0 = {}
    account_updater_subscription_with_result_ref01_data_up0.id = account_updater_subscription_with_result_ref01_data.id
    account_updater_subscription_with_result_ref01_data_up0 ['account_id'] = setup.idmap['account_id']

    const account_updater_subscription_with_result_ref01_markdef_up0 = { name: 'createdAt', value: 'Mark01-account_updater_subscription_with_result_ref01_' + setup.now }
    account_updater_subscription_with_result_ref01_data_up0 [account_updater_subscription_with_result_ref01_markdef_up0.name] = account_updater_subscription_with_result_ref01_markdef_up0.value

    const account_updater_subscription_with_result_ref01_resdata_up0 = (await account_updater_subscription_with_result_ref01_ent.update(account_updater_subscription_with_result_ref01_data_up0)).data()
    assert(account_updater_subscription_with_result_ref01_resdata_up0.id === account_updater_subscription_with_result_ref01_data_up0.id)

    assert(account_updater_subscription_with_result_ref01_resdata_up0[account_updater_subscription_with_result_ref01_markdef_up0.name] === account_updater_subscription_with_result_ref01_markdef_up0.value)


    // LOAD
    const account_updater_subscription_with_result_ref01_match_dt0 = {}
    account_updater_subscription_with_result_ref01_match_dt0.id = account_updater_subscription_with_result_ref01_data.id
    const account_updater_subscription_with_result_ref01_data_dt0 = (await account_updater_subscription_with_result_ref01_ent.load(account_updater_subscription_with_result_ref01_match_dt0)).data()
    assert(account_updater_subscription_with_result_ref01_data_dt0.id === account_updater_subscription_with_result_ref01_data.id)


  })
})



function basicSetup(extra) {
  // TODO: fix test def options
  const options = {} // null

  // TODO: needs test utility to resolve path
  const entityDataFile =
    Path.resolve(__dirname,
      '../../../../.sdk/test/entity/account_updater_subscription_with_result/AccountUpdaterSubscriptionWithResultTestData.json')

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
    ['account_updater_subscription_with_result01','account_updater_subscription_with_result02','account_updater_subscription_with_result03','account01','account02','account03','subscription01','subscription02','subscription03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID': idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY': '',
  })

  idmap = env['BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID']

  if ('TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE) {
    client = new BluefinPayconexSDK(merge([
      // FIRST, so the generated fields below win: sdk-test-control.json's
      // test.client.options adds to the live client, it does not redirect it.
      liveClientOptions(),
      {
        apikey: env.BLUEFIN_PAYCONEX_APIKEY,
      },
      // 'extra || {}', not a bare 'extra': struct.merge returns UNDEFINED when
      // the last entry is undefined, and basicSetup is normally called with no
      // argument at all - so a bare 'extra' silently discarded the apikey and
      // server values above and handed the SDK undefined.
      extra || {}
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
    now: Date.now(),
  }

  return setup
}
  
