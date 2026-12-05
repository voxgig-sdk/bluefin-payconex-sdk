#!perl
# Subscription entity test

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
  my $ent = $testsdk->Subscription(undef);
  ok(defined $ent, 'subscription: create instance');
}

SKIP: {
  skip('feature not present in this SDK: validate', 1)
    unless BluefinPayconexConfig::shared_config()->{feature}{validate};
  my $client = BluefinPayconexSDK->test(undef, { feature => { validate => { active => 1 } } });
  my $err = eval { $client->Subscription(undef)->load({ 'account_id' => 1, 'id' => 'x' }, undef); undef } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'subscription: an invalid request fails with validate_failed');
}

BASIC_FLOW: {
  my $setup = subscription_basic_setup(undef);
  my $_live = $setup->{live} ? 1 : 0;
  # Per-op sdk-test-control.json skip.
  for my $_op (('update', 'load')) {
    my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
      'entityOp', "subscription." . $_op, $_live ? 'live' : 'unit');
    if ($_should_skip) {
      note($_reason || 'skipped via sdk-test-control.json');
      pass('subscription: basic flow skipped via sdk-test-control.json');
      last BASIC_FLOW;
    }
  }
  if ($setup->{live} && ($ENV{VOXGIG_GETONLY_GUARD} // '') eq 'TRUE') {
    note('LIVE STEP {"id":"subscription.update.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs PATCH /api/v4/accounts/{account}/account-updater/subscriptions/{subscriptionId}"}');
  if ($setup->{live}) {
    my %live_ex = ('account01' => 120615523104, 'subscription01' => 'css_42ffe2fd59e74d719970f1c966430323');
    for my $k (sort keys %live_ex) {
      $setup->{idmap}{$k} = $live_ex{$k} if $setup->{synthetic_only} || !defined $setup->{idmap}{$k};
    }
  }
  my $client = $setup->{client};
  if ($setup->{live}) {
    BluefinPayconexTestRunner::live_existing($setup, LIVE_STRICT, 'subscription: basic flow', 'subscription',
      sub { [{ 'id' => $setup->{idmap}{'subscription01'} }] }, 'id', $setup->{idmap}{'subscription01'}) or last BASIC_FLOW;
  }
  my %V;

  # Bootstrap entity data from existing test data.
  $V{subscription_ref01_data_raw} = Voxgig::Struct::items(BluefinPayconexHelpers::to_map(
    BluefinPayconexHelpers::gpath($setup->{data}, 'existing.subscription')));
  $V{subscription_ref01_data} = undef;
  if (@{ $V{subscription_ref01_data_raw} || [] }) {
    $V{subscription_ref01_data} = BluefinPayconexHelpers::to_map($V{subscription_ref01_data_raw}[0][1]);
  }

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LOAD
  $V{subscription_ref01_ent} = $client->Subscription(undef);
  $V{subscription_ref01_match_dt0} = {
    'id' => $V{subscription_ref01_data}{id},
  };
  $V{subscription_ref01_match_dt0}{'account_id'} = $setup->{idmap}{'account_id'} // $setup->{idmap}{'account01'};
  $V{subscription_ref01_data_dt0_loaded} = $V{subscription_ref01_ent}->load($V{subscription_ref01_match_dt0}, undef);
  $V{subscription_ref01_data_dt0_load_result} = BluefinPayconexHelpers::to_map(ref($V{subscription_ref01_data_dt0_loaded}) && $V{subscription_ref01_data_dt0_loaded}->can('data_get') ? $V{subscription_ref01_data_dt0_loaded}->data_get : $V{subscription_ref01_data_dt0_loaded});
  ok(defined $V{subscription_ref01_data_dt0_load_result}, 'subscription load: data');
  is($V{subscription_ref01_data_dt0_load_result}{id}, $V{subscription_ref01_data}{id}, 'subscription load: id');

    last BASIC_FLOW;
  }

  if ($setup->{live}) {
    my @missing = grep { $setup->{synthetic_only} || !defined $setup->{idmap}{$_} } ('account01');
    if (@missing) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'subscription: basic flow', 'Live entity test blocked: needs ' . join(', ', @missing) . ' via BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID');
      last BASIC_FLOW;
    }
  }
  if ($setup->{live}) {
    BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'subscription: basic flow', 'Live entity test blocked: the flow updates a subscription record it did not create');
    last BASIC_FLOW;
  }
  my $client = $setup->{client};
  my %V;

  # Bootstrap entity data from existing test data.
  $V{subscription_ref01_data_raw} = Voxgig::Struct::items(BluefinPayconexHelpers::to_map(
    BluefinPayconexHelpers::gpath($setup->{data}, 'existing.subscription')));
  $V{subscription_ref01_data} = undef;
  if (@{ $V{subscription_ref01_data_raw} || [] }) {
    $V{subscription_ref01_data} = BluefinPayconexHelpers::to_map($V{subscription_ref01_data_raw}[0][1]);
  }

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # UPDATE
  $V{subscription_ref01_ent} = $client->Subscription(undef);
  $V{subscription_ref01_data_up0_up} = {
    'id' => $V{subscription_ref01_data}{id},
    'account_id' => $setup->{idmap}{'account_id'},
  };

  $V{subscription_ref01_markdef_up0_name} = 'createdAt';
  $V{subscription_ref01_markdef_up0_value} = 'Mark01-subscription_ref01_' . $setup->{now};
  $V{subscription_ref01_data_up0_up}{ $V{subscription_ref01_markdef_up0_name} } = $V{subscription_ref01_markdef_up0_value};

  $V{subscription_ref01_resdata_up0_result} = $V{subscription_ref01_ent}->update($V{subscription_ref01_data_up0_up}, undef);
  $V{subscription_ref01_resdata_up0} = BluefinPayconexHelpers::to_map(ref($V{subscription_ref01_resdata_up0_result}) && $V{subscription_ref01_resdata_up0_result}->can('data_get') ? $V{subscription_ref01_resdata_up0_result}->data_get : $V{subscription_ref01_resdata_up0_result});
  ok(defined $V{subscription_ref01_resdata_up0}, 'subscription update: data');
  is($V{subscription_ref01_resdata_up0}{id}, $V{subscription_ref01_data_up0_up}{id}, 'subscription update: id');
  is($V{subscription_ref01_resdata_up0}{ $V{subscription_ref01_markdef_up0_name} }, $V{subscription_ref01_markdef_up0_value}, 'subscription update: mark');

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LOAD
  $V{subscription_ref01_match_dt0} = {
    'id' => $V{subscription_ref01_data}{id},
  };
  $V{subscription_ref01_match_dt0}{'account_id'} = $setup->{idmap}{'account_id'} // $setup->{idmap}{'account01'};
  $V{subscription_ref01_data_dt0_loaded} = $V{subscription_ref01_ent}->load($V{subscription_ref01_match_dt0}, undef);
  $V{subscription_ref01_data_dt0_load_result} = BluefinPayconexHelpers::to_map(ref($V{subscription_ref01_data_dt0_loaded}) && $V{subscription_ref01_data_dt0_loaded}->can('data_get') ? $V{subscription_ref01_data_dt0_loaded}->data_get : $V{subscription_ref01_data_dt0_loaded});
  ok(defined $V{subscription_ref01_data_dt0_load_result}, 'subscription load: data');
  is($V{subscription_ref01_data_dt0_load_result}{id}, $V{subscription_ref01_data}{id}, 'subscription load: id');

}

sub subscription_basic_setup {
  my ($extra) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $entity_data_file = Cwd::abs_path(
    "$FindBin::Bin/../../.sdk/test/entity/subscription/SubscriptionTestData.json");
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
    ['subscription01', 'subscription02', 'subscription03', 'account01', 'account02', 'account03'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  my $entid_env_raw = $ENV{'BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID'};
  my $idmap_overridden = (defined $entid_env_raw && $entid_env_raw =~ /^\s*\{/) ? 1 : 0;

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID' => $idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
    'BLUEFIN_PAYCONEX_SECRET' => '',
  });

  my $idmap_resolved = BluefinPayconexHelpers::to_map($env->{'BLUEFIN_PAYCONEX_TEST_SUBSCRIPTION_ENTID'});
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
        'secret' => $env->{'BLUEFIN_PAYCONEX_SECRET'},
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
