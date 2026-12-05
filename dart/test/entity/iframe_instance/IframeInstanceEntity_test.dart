// ignore_for_file: unused_import, unused_local_variable, non_constant_identifier_names

import 'dart:convert';
import 'dart:io';

import '../../harness.dart';
import '../../utility.dart';

import '../../../lib/BluefinPayconexSDK.dart';
import '../../../lib/utility/voxgig_struct.dart' as vs;

void tests() {
  describe('IframeInstanceEntity', () {
    test('instance', (t) async {
      final testsdk = BluefinPayconexSDK.test();
      final ent = testsdk.IframeInstance();
      ok(null != ent);
    });



test('PreDone and PreUnexpected fire once on every exit', (t) async {
      for (final refuse in [true, false]) {
        final probe = HookProbe(refuse);
        final testsdk = BluefinPayconexSDK.test(null, {
          'extend': [probe]
        });
        dynamic failed;
        try {
          await testsdk.IframeInstance().load(<String, dynamic>{});
        } catch (err) {
          failed = err;
        }
        equal(1, probe.count('PreDone'), 'refuse: $refuse');
        equal(null == failed ? 0 : 1, probe.count('PreUnexpected'),
            'refuse: $refuse');
        if (refuse) {
          equal('probe_refused', (failed as dynamic).code);
        }
      }
    });




    test('basic', (t) async {

      final live = 'TRUE' == Platform.environment['BLUEFIN_PAYCONEX_TEST_LIVE'];
      for (final op in ['create', 'load']) {
        if (maybeSkipControl(t, 'entityOp', 'iframe_instance.' + op, live)) {
          return;
        }
      }

      final setup = basicSetup();
      // The basic flow consumes synthetic IDs and field values from the
      // fixture (entity TestData.json). Those don't exist on the live API.
      // Skip live runs unless the user provided a real ENTID env override.
      if (true == setup['syntheticOnly']) {
        t.skip('live entity test uses synthetic IDs from fixture — set BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID JSON to run live');
        return;
      }
      final client = setup['client'];
      final struct = setup['struct'];

      final isempty = struct.isempty;
      final select = struct.select;


      // CREATE
      final iframe_instance_ref01_ent = client.IframeInstance();
      dynamic iframe_instance_ref01_data = setup['data']['new']['iframe_instance']['iframe_instance_ref01'];
      iframe_instance_ref01_data['account_id'] = setup['idmap']['account01'];
      iframe_instance_ref01_data['payment_iframe_id'] = setup['idmap']['payment_iframe01'];

      iframe_instance_ref01_data = (await iframe_instance_ref01_ent.create(iframe_instance_ref01_data)).data();
      ok(null != iframe_instance_ref01_data['id']);


      // LOAD
      final iframe_instance_ref01_match_dt0 = <String, dynamic>{};
      iframe_instance_ref01_match_dt0['id'] = iframe_instance_ref01_data['id'];
      iframe_instance_ref01_match_dt0['account_id'] = setup['idmap']['account_id'] ?? setup['idmap']['account01'];
      iframe_instance_ref01_match_dt0['payment_iframe_id'] = setup['idmap']['payment_iframe_id'] ?? setup['idmap']['payment_iframe01'];
      final iframe_instance_ref01_data_dt0 = (await iframe_instance_ref01_ent.load(iframe_instance_ref01_match_dt0)).data();
      ok(iframe_instance_ref01_data_dt0['id'] == iframe_instance_ref01_data['id']);


    });
  });
}


Map<String, dynamic> basicSetup([dynamic extra]) {
  final options = <String, dynamic>{};

  final entityDataFile = resolveTestPath(
      '../.sdk/test/entity/iframe_instance/IframeInstanceTestData.json');

  final entityDataSource = File(entityDataFile).readAsStringSync();

  final entityData = jsonDecode(entityDataSource);

  options['entity'] = entityData['existing'];

  var client = BluefinPayconexSDK.test(options, extra);
  final struct = client.utility().struct;
  final merge = struct.merge;
  final transform = struct.transform;

  dynamic idmap = transform(
      <dynamic>['iframe_instance01', 'iframe_instance02', 'iframe_instance03', 'account01', 'account02', 'account03', 'payment_iframe01'],
      <String, dynamic>{
        '`\$PACK`': <dynamic>[
          '',
          <String, dynamic>{
            '`\$KEY`': '`\$COPY`',
            '`\$VAL`': <dynamic>['`\$FORMAT`', 'upper', '`\$COPY`'],
          }
        ]
      });

  // Detect whether the user provided a real ENTID JSON via env var. The
  // basic flow consumes synthetic IDs from the fixture file; without an
  // override those synthetic IDs reach the live API and 4xx. Surface this
  // to the test so it can skip rather than fail.
  final idmapEnvVal =
      Platform.environment['BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID'];
  final idmapOverridden =
      null != idmapEnvVal && idmapEnvVal.trim().startsWith('{');

  final env = envOverride({
    'BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID': idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE': 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN': 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY': '',
    'BLUEFIN_PAYCONEX_SECRET': '',
  });

  idmap = env['BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID'];

  final live = 'TRUE' == env['BLUEFIN_PAYCONEX_TEST_LIVE'];

  if (live) {
    client = BluefinPayconexSDK(merge([
      // FIRST, so the generated fields below win: sdk-test-control.json's
      // test.client.options adds to the live client, it does not redirect it.
      liveClientOptions(),
      <String, dynamic>{
        'apikey': env['BLUEFIN_PAYCONEX_APIKEY'],
        'secret': env['BLUEFIN_PAYCONEX_SECRET'],
      },
      // 'extra ?? {}', not a bare 'extra': merge returns null when the last
      // entry is null, and basicSetup is normally called with no argument at
      // all - so a bare 'extra' silently discarded the apikey and server
      // values above and handed the SDK null.
      extra ?? <String, dynamic>{}
    ]));
  }

  final setup = <String, dynamic>{
    'idmap': idmap,
    'env': env,
    'options': options,
    'client': client,
    'struct': struct,
    'data': entityData,
    'explain': 'TRUE' == env['BLUEFIN_PAYCONEX_TEST_EXPLAIN'],
    'live': live,
    'syntheticOnly': live && !idmapOverridden,
    'now': DateTime.now().millisecondsSinceEpoch,
  };

  return setup;
}

