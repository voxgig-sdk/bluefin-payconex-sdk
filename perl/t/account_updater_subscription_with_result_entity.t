#!perl
# AccountUpdaterSubscriptionWithResult entity test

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
  my $ent = $testsdk->AccountUpdaterSubscriptionWithResult(undef);
  ok(defined $ent, 'account_updater_subscription_with_result: create instance');
}

SKIP: {
  skip('feature not present in this SDK: validate', 1)
    unless BluefinPayconexConfig::shared_config()->{feature}{validate};
  my $client = BluefinPayconexSDK->test(undef, { feature => { validate => { active => 1 } } });
  my $err = eval { $client->AccountUpdaterSubscriptionWithResult(undef)->load({ 'account_id' => 1, 'subscription_id' => 'x' }, undef); undef } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'account_updater_subscription_with_result: an invalid request fails with validate_failed');
}

BASIC_FLOW: {
  my $setup = account_updater_subscription_with_result_basic_setup(undef);
  my $_live = $setup->{live} ? 1 : 0;
  # Per-op sdk-test-control.json skip.
  for my $_op (('create', 'update', 'load')) {
    my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
      'entityOp', "account_updater_subscription_with_result." . $_op, $_live ? 'live' : 'unit');
    if ($_should_skip) {
      note($_reason || 'skipped via sdk-test-control.json');
      pass('account_updater_subscription_with_result: basic flow skipped via sdk-test-control.json');
      last BASIC_FLOW;
    }
  }
  if ($setup->{live}) {
    my @missing = grep { $setup->{synthetic_only} || !defined $setup->{idmap}{$_} } ('account01', 'subscription01');
    if (@missing) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'account_updater_subscription_with_result: basic flow', 'Live entity test blocked: needs ' . join(', ', @missing) . ' via BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID');
      last BASIC_FLOW;
    }
  }
  my $client = $setup->{client};
  my %V;

  # CREATE
  $V{account_updater_subscription_with_result_ref01_ent} = $client->AccountUpdaterSubscriptionWithResult(undef);
  $V{account_updater_subscription_with_result_ref01_data} = BluefinPayconexHelpers::to_map(BluefinPayconexHelpers::gp(
    BluefinPayconexHelpers::gpath($setup->{data}, 'new.account_updater_subscription_with_result'), 'account_updater_subscription_with_result_ref01'));
  $V{account_updater_subscription_with_result_ref01_data}{'account_id'} = $setup->{idmap}{'account01'};
  $V{account_updater_subscription_with_result_ref01_data}{'subscription_id'} = $setup->{idmap}{'subscription01'};

  $V{account_updater_subscription_with_result_ref01_data_result} = $V{account_updater_subscription_with_result_ref01_ent}->create($V{account_updater_subscription_with_result_ref01_data}, undef);
  $V{account_updater_subscription_with_result_ref01_data} = BluefinPayconexHelpers::to_map(ref($V{account_updater_subscription_with_result_ref01_data_result}) && $V{account_updater_subscription_with_result_ref01_data_result}->can('data_get') ? $V{account_updater_subscription_with_result_ref01_data_result}->data_get : $V{account_updater_subscription_with_result_ref01_data_result});
  ok(defined $V{account_updater_subscription_with_result_ref01_data}, 'account_updater_subscription_with_result create: data');
  ok(defined $V{account_updater_subscription_with_result_ref01_data}{id}, 'account_updater_subscription_with_result create: id');

  # UPDATE
  $V{account_updater_subscription_with_result_ref01_data_up0_up} = {
    'id' => $V{account_updater_subscription_with_result_ref01_data}{id},
    'account_id' => $setup->{idmap}{'account_id'},
  };

  $V{account_updater_subscription_with_result_ref01_markdef_up0_name} = 'createdAt';
  $V{account_updater_subscription_with_result_ref01_markdef_up0_value} = 'Mark01-account_updater_subscription_with_result_ref01_' . $setup->{now};
  $V{account_updater_subscription_with_result_ref01_data_up0_up}{ $V{account_updater_subscription_with_result_ref01_markdef_up0_name} } = $V{account_updater_subscription_with_result_ref01_markdef_up0_value};

  $V{account_updater_subscription_with_result_ref01_resdata_up0_result} = $V{account_updater_subscription_with_result_ref01_ent}->update($V{account_updater_subscription_with_result_ref01_data_up0_up}, undef);
  $V{account_updater_subscription_with_result_ref01_resdata_up0} = BluefinPayconexHelpers::to_map(ref($V{account_updater_subscription_with_result_ref01_resdata_up0_result}) && $V{account_updater_subscription_with_result_ref01_resdata_up0_result}->can('data_get') ? $V{account_updater_subscription_with_result_ref01_resdata_up0_result}->data_get : $V{account_updater_subscription_with_result_ref01_resdata_up0_result});
  ok(defined $V{account_updater_subscription_with_result_ref01_resdata_up0}, 'account_updater_subscription_with_result update: data');
  is($V{account_updater_subscription_with_result_ref01_resdata_up0}{id}, $V{account_updater_subscription_with_result_ref01_data_up0_up}{id}, 'account_updater_subscription_with_result update: id');
  is($V{account_updater_subscription_with_result_ref01_resdata_up0}{ $V{account_updater_subscription_with_result_ref01_markdef_up0_name} }, $V{account_updater_subscription_with_result_ref01_markdef_up0_value}, 'account_updater_subscription_with_result update: mark');

  # LOAD
  $V{account_updater_subscription_with_result_ref01_match_dt0} = {
    'id' => $V{account_updater_subscription_with_result_ref01_data}{id},
  };
  $V{account_updater_subscription_with_result_ref01_match_dt0}{'account_id'} = $setup->{idmap}{'account_id'} // $setup->{idmap}{'account01'};
  $V{account_updater_subscription_with_result_ref01_data_dt0_loaded} = $V{account_updater_subscription_with_result_ref01_ent}->load($V{account_updater_subscription_with_result_ref01_match_dt0}, undef);
  $V{account_updater_subscription_with_result_ref01_data_dt0_load_result} = BluefinPayconexHelpers::to_map(ref($V{account_updater_subscription_with_result_ref01_data_dt0_loaded}) && $V{account_updater_subscription_with_result_ref01_data_dt0_loaded}->can('data_get') ? $V{account_updater_subscription_with_result_ref01_data_dt0_loaded}->data_get : $V{account_updater_subscription_with_result_ref01_data_dt0_loaded});
  ok(defined $V{account_updater_subscription_with_result_ref01_data_dt0_load_result}, 'account_updater_subscription_with_result load: data');
  is($V{account_updater_subscription_with_result_ref01_data_dt0_load_result}{id}, $V{account_updater_subscription_with_result_ref01_data}{id}, 'account_updater_subscription_with_result load: id');

}

sub account_updater_subscription_with_result_basic_setup {
  my ($extra) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $entity_data_file = Cwd::abs_path(
    "$FindBin::Bin/../../.sdk/test/entity/account_updater_subscription_with_result/AccountUpdaterSubscriptionWithResultTestData.json");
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
    ['account_updater_subscription_with_result01', 'account_updater_subscription_with_result02', 'account_updater_subscription_with_result03', 'account01', 'subscription01'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  my $entid_env_raw = $ENV{'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID'};
  my $idmap_overridden = (defined $entid_env_raw && $entid_env_raw =~ /^\s*\{/) ? 1 : 0;

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID' => $idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
  });

  my $idmap_resolved = BluefinPayconexHelpers::to_map($env->{'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SUBSCRIPTION_WITH_RESULT_ENTID'});
  if (!defined $idmap_resolved) {
    $idmap_resolved = BluefinPayconexHelpers::to_map($idmap);
  }
  if (!defined $idmap_resolved->{'account_id'}) {
    $idmap_resolved->{'account_id'} = $idmap_resolved->{'account01'};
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
