#!perl
# AccountUpdaterUpdate entity test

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
  my $ent = $testsdk->AccountUpdaterUpdate(undef);
  ok(defined $ent, 'account_updater_update: create instance');
}

SKIP: {
  skip('feature not present in this SDK: validate', 1)
    unless BluefinPayconexConfig::shared_config()->{feature}{validate};
  my $client = BluefinPayconexSDK->test(undef, { feature => { validate => { active => 1 } } });
  my $err = eval { $client->AccountUpdaterUpdate(undef)->load({ 'account_id' => 1, 'id' => 'x' }, undef); undef } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'account_updater_update: an invalid request fails with validate_failed');
}

BASIC_FLOW: {
  my $setup = account_updater_update_basic_setup(undef);
  my $_live = $setup->{live} ? 1 : 0;
  # Per-op sdk-test-control.json skip.
  for my $_op (('load')) {
    my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
      'entityOp', "account_updater_update." . $_op, $_live ? 'live' : 'unit');
    if ($_should_skip) {
      note($_reason || 'skipped via sdk-test-control.json');
      pass('account_updater_update: basic flow skipped via sdk-test-control.json');
      last BASIC_FLOW;
    }
  }
  if ($setup->{live}) {
    BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'account_updater_update: basic flow', 'Live entity test blocked: the flow loads a account_updater_update record it has no list to find');
    last BASIC_FLOW;
  }
  my $client = $setup->{client};
  my %V;

  # Bootstrap entity data from existing test data.
  $V{account_updater_update_ref01_data_raw} = Voxgig::Struct::items(BluefinPayconexHelpers::to_map(
    BluefinPayconexHelpers::gpath($setup->{data}, 'existing.account_updater_update')));
  $V{account_updater_update_ref01_data} = undef;
  if (@{ $V{account_updater_update_ref01_data_raw} || [] }) {
    $V{account_updater_update_ref01_data} = BluefinPayconexHelpers::to_map($V{account_updater_update_ref01_data_raw}[0][1]);
  }

  # LOAD
  $V{account_updater_update_ref01_ent} = $client->AccountUpdaterUpdate(undef);
  $V{account_updater_update_ref01_match_dt0} = {
    'id' => $V{account_updater_update_ref01_data}{id},
  };
  $V{account_updater_update_ref01_match_dt0}{'account_id'} = $setup->{idmap}{'account_id'} // $setup->{idmap}{'account01'};
  $V{account_updater_update_ref01_data_dt0_loaded} = $V{account_updater_update_ref01_ent}->load($V{account_updater_update_ref01_match_dt0}, undef);
  $V{account_updater_update_ref01_data_dt0_load_result} = BluefinPayconexHelpers::to_map(ref($V{account_updater_update_ref01_data_dt0_loaded}) && $V{account_updater_update_ref01_data_dt0_loaded}->can('data_get') ? $V{account_updater_update_ref01_data_dt0_loaded}->data_get : $V{account_updater_update_ref01_data_dt0_loaded});
  ok(defined $V{account_updater_update_ref01_data_dt0_load_result}, 'account_updater_update load: data');
  is($V{account_updater_update_ref01_data_dt0_load_result}{id}, $V{account_updater_update_ref01_data}{id}, 'account_updater_update load: id');

}

sub account_updater_update_basic_setup {
  my ($extra) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $entity_data_file = Cwd::abs_path(
    "$FindBin::Bin/../../.sdk/test/entity/account_updater_update/AccountUpdaterUpdateTestData.json");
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
    ['account_updater_update01', 'account_updater_update02', 'account_updater_update03', 'account01'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  my $entid_env_raw = $ENV{'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID'};
  my $idmap_overridden = (defined $entid_env_raw && $entid_env_raw =~ /^\s*\{/) ? 1 : 0;

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID' => $idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
  });

  my $idmap_resolved = BluefinPayconexHelpers::to_map($env->{'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_UPDATE_ENTID'});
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
