#!perl
# IFrameInstance entity test

use strict;
use warnings;
use Test::More;
use FindBin;
use lib "$FindBin::Bin/../lib";
use Cwd ();

use BluefinPayconexSDK;
require(Cwd::abs_path("$FindBin::Bin/runner.pm"));

{
  my $testsdk = BluefinPayconexSDK->test(undef, undef);
  my $ent = $testsdk->IFrameInstance(undef);
  ok(defined $ent, 'i_frame_instance: create instance');
}

BASIC_FLOW: {
  my $setup = i_frame_instance_basic_setup(undef);
  my $_live = $setup->{live} ? 1 : 0;
  # Per-op sdk-test-control.json skip.
  for my $_op (('load')) {
    my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
      'entityOp', "i_frame_instance." . $_op, $_live ? 'live' : 'unit');
    if ($_should_skip) {
      note($_reason || 'skipped via sdk-test-control.json');
      pass('i_frame_instance: basic flow skipped via sdk-test-control.json');
      last BASIC_FLOW;
    }
  }
  # The basic flow consumes synthetic IDs from the fixture. In live mode
  # without an *_ENTID env override, those IDs hit the live API and 4xx.
  if ($setup->{synthetic_only}) {
    note('live entity test uses synthetic IDs from fixture - set BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID JSON to run live');
    pass('i_frame_instance: basic flow skipped (synthetic IDs only)');
    last BASIC_FLOW;
  }
  my $client = $setup->{client};
  my %V;

  # Bootstrap entity data from existing test data.
  $V{i_frame_instance_ref01_data_raw} = Voxgig::Struct::items(BluefinPayconexHelpers::to_map(
    BluefinPayconexHelpers::gpath($setup->{data}, 'existing.i_frame_instance')));
  $V{i_frame_instance_ref01_data} = undef;
  if (@{ $V{i_frame_instance_ref01_data_raw} || [] }) {
    $V{i_frame_instance_ref01_data} = BluefinPayconexHelpers::to_map($V{i_frame_instance_ref01_data_raw}[0][1]);
  }

  # LOAD
  $V{i_frame_instance_ref01_ent} = $client->IFrameInstance(undef);
  $V{i_frame_instance_ref01_match_dt0} = {
    'id' => $V{i_frame_instance_ref01_data}{id},
  };
  $V{i_frame_instance_ref01_data_dt0_loaded} = $V{i_frame_instance_ref01_ent}->load($V{i_frame_instance_ref01_match_dt0}, undef);
  $V{i_frame_instance_ref01_data_dt0_load_result} = BluefinPayconexHelpers::to_map(ref($V{i_frame_instance_ref01_data_dt0_loaded}) && $V{i_frame_instance_ref01_data_dt0_loaded}->can('data_get') ? $V{i_frame_instance_ref01_data_dt0_loaded}->data_get : $V{i_frame_instance_ref01_data_dt0_loaded});
  ok(defined $V{i_frame_instance_ref01_data_dt0_load_result}, 'i_frame_instance load: data');
  is($V{i_frame_instance_ref01_data_dt0_load_result}{id}, $V{i_frame_instance_ref01_data}{id}, 'i_frame_instance load: id');

}

sub i_frame_instance_basic_setup {
  my ($extra) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $entity_data_file = Cwd::abs_path(
    "$FindBin::Bin/../../.sdk/test/entity/i_frame_instance/IFrameInstanceTestData.json");
  my $entity_data = do {
    open my $fh, '<:raw', $entity_data_file or die "Cannot open $entity_data_file: $!";
    local $/;
    Voxgig::Struct::parse_json(<$fh>);
  };

  my $options = {};
  $options->{entity} = $entity_data->{existing};

  my $client = BluefinPayconexSDK->test($options, $extra);

  # Generate idmap via transform.
  my $idmap = Voxgig::Struct::transform(
    ['i_frame_instance01', 'i_frame_instance02', 'i_frame_instance03', 'account01', 'account02', 'account03', 'payment_iframe01', 'payment_iframe02', 'payment_iframe03'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Detect ENTID env override before env_override consumes it. When live
  # mode is on without a real override, the basic test runs against
  # synthetic IDs from the fixture and 4xx's. Surface this so the test can
  # skip.
  my $entid_env_raw = $ENV{'BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID'};
  my $idmap_overridden = (defined $entid_env_raw && $entid_env_raw =~ /^\s*\{/) ? 1 : 0;

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID' => $idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
  });

  my $idmap_resolved = BluefinPayconexHelpers::to_map($env->{'BLUEFIN_PAYCONEX_TEST_I_FRAME_INSTANCE_ENTID'});
  if (!defined $idmap_resolved) {
    $idmap_resolved = BluefinPayconexHelpers::to_map($idmap);
  }

  if ((($env->{'BLUEFIN_PAYCONEX_TEST_LIVE'}) || '') eq 'TRUE') {
    my $merged_opts = Voxgig::Struct::merge([
      # FIRST, so the generated fields below win: sdk-test-control.json's
      # test.client.options adds to the live client, it does not redirect it.
      BluefinPayconexTestRunner::live_client_options(),
      {
        'apikey' => $env->{'BLUEFIN_PAYCONEX_APIKEY'},
      },
      (Voxgig::Struct::ismap($extra) ? $extra : {}),
    ]);
    $client = BluefinPayconexSDK->new(BluefinPayconexHelpers::to_map($merged_opts));
  }

  my $live = ((($env->{'BLUEFIN_PAYCONEX_TEST_LIVE'}) || '') eq 'TRUE') ? 1 : 0;
  return {
    'client' => $client,
    'data' => $entity_data,
    'idmap' => $idmap_resolved,
    'env' => $env,
    'explain' => ((($env->{'BLUEFIN_PAYCONEX_TEST_EXPLAIN'}) || '') eq 'TRUE') ? 1 : 0,
    'live' => $live,
    'synthetic_only' => ($live && !$idmap_overridden) ? 1 : 0,
    'now' => BluefinPayconexHelpers::now_ms(),
  };
}

done_testing();
