
import { test, describe } from 'node:test'
import { equal } from 'node:assert'


import { BluefinPayconexSDK } from '..'


describe('exists', async () => {

  test('test-mode', () => {
    const testsdk = BluefinPayconexSDK.test()
    equal(testsdk instanceof BluefinPayconexSDK, true,
      'BluefinPayconexSDK.test() must return a client synchronously')
  })

})
