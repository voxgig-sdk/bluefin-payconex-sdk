#!perl
# IframeInstance entity test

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
  my $ent = $testsdk->IframeInstance(undef);
  ok(defined $ent, 'iframe_instance: create instance');
}

SKIP: {
  skip('feature not present in this SDK: validate', 1)
    unless BluefinPayconexConfig::shared_config()->{feature}{validate};
  my $client = BluefinPayconexSDK->test(undef, { feature => { validate => { active => 1 } } });
  my $err = eval { $client->IframeInstance(undef)->load({ 'account_id' => 1, 'id' => 'x', 'payment_iframe_id' => 'x' }, undef); undef } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'iframe_instance: an invalid request fails with validate_failed');
}

{
  my $client = BluefinPayconexSDK->test(undef, undef);
  my $dflt = BluefinPayconexSDK->test(undef, { 'params' => { 'account_id' => 'route101', 'payment_iframe_id' => 'route102' } });
  for my $call ([$client->IframeInstance({ 'account_id' => 'route101', 'payment_iframe_id' => 'route102' }), {}], [$client->IframeInstance(undef), { 'account_id' => 'route101', 'payment_iframe_id' => 'route102' }],
    [$dflt->IframeInstance(undef), {}]) {
    my ($ent, $data) = @$call;
    is($ent->create($data, undef), $ent,
      'iframe_instance: create takes its route parameters from the entity, the data or the params option');
  }
}

{
  my $given = { 'account_id' => 'route101', 'payment_iframe_id' => 'route102' };
  my $url = (eval { BluefinPayconexSDK->test(undef, { 'params' => $given })
    ->prepare({ 'path' => '/api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init', 'method' => 'GET' }) } || {})->{url} // '';
  my @missing = grep { index($url, "$_") < 0 } values %$given;
  ok(!@missing, 'iframe_instance: direct() takes its route parameters from the params option')
    or diag("$url $@");
}

BASIC_FLOW: {
  my $setup = iframe_instance_basic_setup(undef);
  my $_live = $setup->{live} ? 1 : 0;
  # Per-op sdk-test-control.json skip.
  for my $_op (('create', 'load')) {
    my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
      'entityOp', "iframe_instance." . $_op, $_live ? 'live' : 'unit');
    if ($_should_skip) {
      note($_reason || 'skipped via sdk-test-control.json');
      pass('iframe_instance: basic flow skipped via sdk-test-control.json');
      last BASIC_FLOW;
    }
  }
  if ($setup->{live} && ($ENV{VOXGIG_GETONLY_GUARD} // '') eq 'TRUE') {
    note('LIVE STEP {"id":"iframe_instance.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init"}');
    note('LIVE STEP {"id":"iframe_instance.load.1","state":"excluded","attempted":false,"reason":"GET-only live run: reads a record only iframe_instance.create.0 gives"}');
    note('Live coverage incomplete: iframe_instance.create.0 excluded (GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe/{iframeId}/instance/init); iframe_instance.load.1 excluded (GET-only live run: reads a record only iframe_instance.create.0 gives)');
    pass('iframe_instance: basic flow skipped, the live run leaves no step to run');
    last BASIC_FLOW;
  }

  if ($setup->{live}) {
    my @missing = grep { $setup->{synthetic_only} || !defined $setup->{idmap}{$_} } ('account01', 'payment_iframe01');
    if (@missing) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'iframe_instance: basic flow', 'Live entity test blocked: needs ' . join(', ', @missing) . ' via BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID');
      last BASIC_FLOW;
    }
  }
  my $client = $setup->{client};
  my %V;

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # CREATE
  $V{iframe_instance_ref01_ent} = $client->IframeInstance(undef);
  $V{iframe_instance_ref01_data} = BluefinPayconexHelpers::to_map(BluefinPayconexHelpers::gp(
    BluefinPayconexHelpers::gpath($setup->{data}, 'new.iframe_instance'), 'iframe_instance_ref01'));
  $V{iframe_instance_ref01_data}{'account_id'} = $setup->{idmap}{'account01'};
  $V{iframe_instance_ref01_data}{'payment_iframe_id'} = $setup->{idmap}{'payment_iframe01'};

  $V{iframe_instance_ref01_data_result} = $V{iframe_instance_ref01_ent}->create($V{iframe_instance_ref01_data}, undef);
  $V{iframe_instance_ref01_data} = BluefinPayconexHelpers::to_map(ref($V{iframe_instance_ref01_data_result}) && $V{iframe_instance_ref01_data_result}->can('data_get') ? $V{iframe_instance_ref01_data_result}->data_get : $V{iframe_instance_ref01_data_result});
  ok(defined $V{iframe_instance_ref01_data}, 'iframe_instance create: data');
  ok(defined $V{iframe_instance_ref01_data}{id}, 'iframe_instance create: id');

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LOAD
  $V{iframe_instance_ref01_match_dt0} = {
    'id' => $V{iframe_instance_ref01_data}{id},
  };
  $V{iframe_instance_ref01_match_dt0}{'account_id'} = $setup->{idmap}{'account_id'} // $setup->{idmap}{'account01'};
  $V{iframe_instance_ref01_match_dt0}{'payment_iframe_id'} = $setup->{idmap}{'payment_iframe_id'} // $setup->{idmap}{'payment_iframe01'};
  $V{iframe_instance_ref01_data_dt0_loaded} = $V{iframe_instance_ref01_ent}->load($V{iframe_instance_ref01_match_dt0}, undef);
  $V{iframe_instance_ref01_data_dt0_load_result} = BluefinPayconexHelpers::to_map(ref($V{iframe_instance_ref01_data_dt0_loaded}) && $V{iframe_instance_ref01_data_dt0_loaded}->can('data_get') ? $V{iframe_instance_ref01_data_dt0_loaded}->data_get : $V{iframe_instance_ref01_data_dt0_loaded});
  ok(defined $V{iframe_instance_ref01_data_dt0_load_result}, 'iframe_instance load: data');
  is($V{iframe_instance_ref01_data_dt0_load_result}{id}, $V{iframe_instance_ref01_data}{id}, 'iframe_instance load: id') unless $setup->{live};

}

sub iframe_instance_basic_setup {
  my ($extra) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $entity_data_file = Cwd::abs_path(
    "$FindBin::Bin/../../.sdk/test/entity/iframe_instance/IframeInstanceTestData.json");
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
    ['iframe_instance01', 'iframe_instance02', 'iframe_instance03', 'account01', 'account02', 'account03', 'payment_iframe01'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  my $entid_env_raw = $ENV{'BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID'};
  my $idmap_overridden = (defined $entid_env_raw && $entid_env_raw =~ /^\s*\{/) ? 1 : 0;

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID' => $idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
    'BLUEFIN_PAYCONEX_SECRET' => '',
  });

  my $idmap_resolved = BluefinPayconexHelpers::to_map($env->{'BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID'});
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
