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

# main.kit.test.live.strict is true (the default is true): a live
# request that fails, or a live test missing an input it needs,
# fails the test.
# An account with no record for a test to read skips it either way.
use constant LIVE_STRICT => 1;

{
  my $testsdk = BluefinPayconexSDK->test(undef, undef);
  my $ent = $testsdk->IFrameInstance(undef);
  ok(defined $ent, 'i_frame_instance: create instance');
}

SKIP: {
  skip('feature not present in this SDK: validate', 1)
    unless BluefinPayconexConfig::shared_config()->{feature}{validate};
  my $client = BluefinPayconexSDK->test(undef, { feature => { validate => { active => 1 } } });
  my $err = eval { $client->IFrameInstance(undef)->load({ 'account_id' => 1, 'id' => 'x', 'payment_iframe_id' => 'x' }, undef); undef } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'i_frame_instance: an invalid request fails with validate_failed');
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
  if ($setup->{live}) {
    BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'i_frame_instance: basic flow', 'Live entity test blocked: the flow loads a i_frame_instance record it has no list to find');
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
  $V{i_frame_instance_ref01_match_dt0}{'account_id'} = $setup->{idmap}{'account_id'} // $setup->{idmap}{'account01'};
  $V{i_frame_instance_ref01_match_dt0}{'payment_iframe_id'} = $setup->{idmap}{'payment_iframe_id'} // $setup->{idmap}{'payment_iframe01'};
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
    ['i_frame_instance01', 'i_frame_instance02', 'i_frame_instance03', 'payment_iframe01', 'payment_iframe02', 'payment_iframe03', 'account01'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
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
