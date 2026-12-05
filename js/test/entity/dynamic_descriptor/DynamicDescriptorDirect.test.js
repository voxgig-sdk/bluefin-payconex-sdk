
const envlocal = __dirname + '/../../../../.env.local'
require('../../utility').loadEnvLocal(envlocal)

const { test, describe, afterEach } = require('node:test')
const assert = require('node:assert')


const { BluefinPayconexSDK } = require('../../..')

const {
  envOverride,
  liveClientOptions,
  liveDelay,
  skipIfMissingIds,
  liveMiss,
  liveEmpty,
  describeLive,
} = require('../../utility')


describe('DynamicDescriptorDirect', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when BLUEFIN_PAYCONEX_TEST_LIVE=TRUE.
  afterEach(liveDelay('BLUEFIN_PAYCONEX_TEST_LIVE'))

  test('direct-exists', async () => {
    const sdk = new BluefinPayconexSDK({
      auth: null,
      // Concrete base: a live construction must satisfy any server
      // variables a templated base URL declares; overriding base with a
      // literal (as the direct flow tests do) sidesteps the requirement.
      base: 'http://localhost:8080',
      system: { fetch: async () => ({}) }
    })
    assert('function' === typeof sdk.direct)
    assert('function' === typeof sdk.prepare)
  })


  test('direct-load-dynamic_descriptor', async (t) => {
    if (liveScenariosActive()) { t.skip('Covered by live operation scenarios'); return }
    const setup = directSetup({ id: 'direct01' })
    if (setup.live && 'TRUE' === process.env.VOXGIG_GETONLY_GUARD && null == setup.idmap?.["account01"]) {
      console.log("LIVE STEP {\"id\":\"direct-load-dynamic_descriptor\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives\"}")
      t.skip("Live coverage incomplete: direct-load-dynamic_descriptor excluded (GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives)")
      return
    }
    if (skipIfMissingIds(t, setup, ["account01","dynamic_descriptor01"], LIVE_STRICT)) return
    const { client, calls } = setup

    const params = {}
    const query = {}
    if (setup.live) {
      params.account_id = setup.idmap['account01']
      params.id = setup.idmap['dynamic_descriptor01']
    } else {
      params.account_id = 'direct01'
      params.id = 'direct02'
    }

    const result = await client.direct({
      path: 'api/v4/accounts/{account_id}/dynamic_descriptors/{id}',
      method: 'GET',
      params,
      query,
    })

    if (setup.live) {
      if (!result.ok || result.status < 200 || result.status >= 300) {
        return void liveMiss(t, LIVE_STRICT, 'Live load failed: ' + describeLive(result))
      }
      if (!(null != result.data)) {
        return void liveMiss(t, LIVE_STRICT, 'Live load returned no data: ' + describeLive(result))
      }
    } else {
      assert(result.ok === true)
      assert(result.status === 200)
      assert(null != result.data)
      assert(result.data.id === 'direct01')
      assert(result.text === setup.body)
      assert(calls.length === 1)
      assert(calls[0].init.method === 'GET')
      assert(calls[0].url.includes('direct01'))
      assert(calls[0].url.includes('direct02'))
    }
  })

  test('direct-list-dynamic_descriptor', async (t) => {
    if (liveScenariosActive()) { t.skip('Covered by live operation scenarios'); return }
    const setup = directSetup([{ id: 'direct01' }, { id: 'direct02' }])
    if (setup.live && 'TRUE' === process.env.VOXGIG_GETONLY_GUARD && null == setup.idmap?.["account01"]) {
      console.log("LIVE STEP {\"id\":\"direct-list-dynamic_descriptor\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives\"}")
      t.skip("Live coverage incomplete: direct-list-dynamic_descriptor excluded (GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives)")
      return
    }
    if (skipIfMissingIds(t, setup, ["account01"], LIVE_STRICT)) return
    const { client, calls } = setup

    const params = {}
    const query = {}
    if (setup.live) {
      params.account_id = setup.idmap['account01']
    } else {
      params.account_id = 'direct01'
    }

    const result = await client.direct({
      path: 'api/v4/accounts/{account_id}/dynamic_descriptors',
      method: 'GET',
      params,
      query,
    })

    if (setup.live) {
      if (!result.ok || result.status < 200 || result.status >= 300) {
        return void liveMiss(t, LIVE_STRICT, 'Live list failed: ' + describeLive(result))
      }
      if (!(Array.isArray(result.data))) {
        return void liveMiss(t, LIVE_STRICT, 'Live list returned no list: ' + describeLive(result))
      }
    } else {
      assert(result.ok === true)
      assert(result.status === 200)
      assert(Array.isArray(result.data))
      assert(result.data.length === 2)
      assert(result.text === setup.body)
      assert(calls.length === 1)
      assert(calls[0].init.method === 'GET')
      assert(calls[0].url.includes('direct01'))
    }
  })

})



// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const LIVE_STRICT = true

function liveScenariosActive() { return false && process.env.BLUEFIN_PAYCONEX_TEST_LIVE === 'TRUE' }
function directSetup(mockres) {
  const calls = []

  const env = envOverride({
    'BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID': {},
    'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY': '',
    'BLUEFIN_PAYCONEX_SECRET': '',
  })

  const live = 'TRUE' === env.BLUEFIN_PAYCONEX_TEST_LIVE

  if (live) {
    // Merged so the generated fields win: sdk-test-control.json's
    // test.client.options adds to the live client, it does not redirect it.
    const client = new BluefinPayconexSDK(
      Object.assign({}, liveClientOptions(), {
      apikey: env.BLUEFIN_PAYCONEX_APIKEY,
      secret: env.BLUEFIN_PAYCONEX_SECRET,
      }))

    let idmap = env['BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID']
    if ('string' === typeof idmap && idmap.startsWith('{')) {
      idmap = JSON.parse(idmap)
    }
    // A path parameter's example stands in for an id *_ENTID does not give.
    idmap = Object.assign({ account01: 180000027666, dynamic_descriptor01: 'ddesc_1669911404412ae74cd5eef8f463495d6b' },
      'object' === typeof idmap ? idmap : {})

    return { client, calls, live, idmap }
  }

  const body = JSON.stringify(null != mockres ? mockres : { id: 'direct01' })
  const mockFetch = async (url, init) => {
    calls.push({ url, init })
    return {
      status: 200,
      statusText: 'OK',
      headers: {},
      text: async () => body,
    }
  }

  const client = new BluefinPayconexSDK({
    auth: null,
    base: 'http://localhost:8080',
    system: { fetch: mockFetch },
  })

  return { client, calls, live, idmap: {}, body }
}
  
