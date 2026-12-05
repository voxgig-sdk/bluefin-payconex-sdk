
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


describe('IframeInstanceDirect', async () => {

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


  test('direct-load-iframe_instance', async (t) => {
    if (liveScenariosActive()) { t.skip('Covered by live operation scenarios'); return }
    const setup = directSetup({ id: 'direct01' })
    if (setup.live && 'TRUE' === process.env.VOXGIG_GETONLY_GUARD && null == setup.idmap?.["account01"]) {
      console.log("LIVE STEP {\"id\":\"direct-load-iframe_instance\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives\"}")
      t.skip("Live coverage incomplete: direct-load-iframe_instance excluded (GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives)")
      return
    }
    if (setup.live && 'TRUE' === process.env.VOXGIG_GETONLY_GUARD && null == setup.idmap?.["iframe_instance01"]) {
      console.log("LIVE STEP {\"id\":\"direct-load-iframe_instance\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs iframe_instance01, which only POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init gives\"}")
      t.skip("Live coverage incomplete: direct-load-iframe_instance excluded (GET-only live run: needs iframe_instance01, which only POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init gives)")
      return
    }
    if (skipIfMissingIds(t, setup, ["account01","iframe_instance01","payment_iframe01"], LIVE_STRICT)) return
    const { client, calls } = setup

    const params = {}
    const query = {}
    if (setup.live) {
      params.account_id = setup.idmap['account01']
      params.id = setup.idmap['iframe_instance01']
      params.payment_iframe_id = setup.idmap['payment_iframe01']
    } else {
      params.account_id = 'direct01'
      params.id = 'direct02'
      params.payment_iframe_id = 'direct03'
    }

    const result = await client.direct({
      path: 'api/v4/accounts/{account_id}/payment-iframe/{payment_iframe_id}/instance/{id}',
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
      assert(calls[0].url.includes('direct03'))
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
    'BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID': {},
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

    let idmap = env['BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID']
    if ('string' === typeof idmap && idmap.startsWith('{')) {
      idmap = JSON.parse(idmap)
    }
    // A path parameter's example stands in for an id *_ENTID does not give.
    idmap = Object.assign({ account01: 120615523104, iframe_instance01: 'ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9', payment_iframe01: 'ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9' },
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
  
