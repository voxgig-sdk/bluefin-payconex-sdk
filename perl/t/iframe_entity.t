#!perl
# Iframe entity test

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
  my $ent = $testsdk->Iframe(undef);
  ok(defined $ent, 'iframe: create instance');
}

SKIP: {
  skip('feature not present in this SDK: validate', 1)
    unless BluefinPayconexConfig::shared_config()->{feature}{validate};
  my $client = BluefinPayconexSDK->test(undef, { feature => { validate => { active => 1 } } });
  my $err = eval { $client->Iframe(undef)->list({ 'account_id' => 1 }, undef); undef } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'iframe: an invalid request fails with validate_failed');
}

{
  my $client = BluefinPayconexSDK->test(undef, undef);
  my $dflt = BluefinPayconexSDK->test(undef, { 'params' => { 'account_id' => 'route101' } });
  for my $call ([$client->Iframe({ 'account_id' => 'route101' }), {}], [$client->Iframe(undef), { 'account_id' => 'route101' }],
    [$dflt->Iframe(undef), {}]) {
    my ($ent, $data) = @$call;
    is($ent->create($data, undef), $ent,
      'iframe: create takes its route parameters from the entity, the data or the params option');
  }
}

{
  my $given = { 'account_id' => 'route101' };
  my $url = (eval { BluefinPayconexSDK->test(undef, { 'params' => $given })
    ->prepare({ 'path' => '/api/v4/accounts/{accountId}/payment-iframe', 'method' => 'GET' }) } || {})->{url} // '';
  my @missing = grep { index($url, "$_") < 0 } values %$given;
  ok(!@missing, 'iframe: direct() takes its route parameters from the params option')
    or diag("$url $@");
}

BASIC_FLOW: {
  my $setup = iframe_basic_setup(undef);
  my $_live = $setup->{live} ? 1 : 0;
  # Per-op sdk-test-control.json skip.
  for my $_op (('create', 'list')) {
    my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
      'entityOp', "iframe." . $_op, $_live ? 'live' : 'unit');
    if ($_should_skip) {
      note($_reason || 'skipped via sdk-test-control.json');
      pass('iframe: basic flow skipped via sdk-test-control.json');
      last BASIC_FLOW;
    }
  }
  if ($setup->{live} && ($ENV{VOXGIG_GETONLY_GUARD} // '') eq 'TRUE') {
    note('LIVE STEP {"id":"iframe.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /api/v4/accounts/{accountId}/payment-iframe"}');
    note('LIVE STEP {"id":"iframe.update.2","state":"excluded","attempted":false,"reason":"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/payment-iframe/{iframeId}"}');
    note('LIVE STEP {"id":"iframe.remove.4","state":"excluded","attempted":false,"reason":"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/payment-iframe/{iframeId}"}');
    note('LIVE STEP {"id":"iframe.list.5","state":"excluded","attempted":false,"reason":"GET-only live run: checks a removal this run does not make"}');
  if ($setup->{live}) {
    my %live_ex = ('account01' => '120615523104');
    for my $k (sort keys %live_ex) {
      $setup->{idmap}{$k} = $live_ex{$k} if $setup->{synthetic_only} || !defined $setup->{idmap}{$k};
    }
  }
  my $client = $setup->{client};
  my %V;

  # Bootstrap entity data from existing test data.
  $V{iframe_ref01_data_raw} = Voxgig::Struct::items(BluefinPayconexHelpers::to_map(
    BluefinPayconexHelpers::gpath($setup->{data}, 'existing.iframe')));
  $V{iframe_ref01_data} = undef;
  if (@{ $V{iframe_ref01_data_raw} || [] }) {
    $V{iframe_ref01_data} = BluefinPayconexHelpers::to_map($V{iframe_ref01_data_raw}[0][1]);
  }

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LIST
  $V{iframe_ref01_ent} = $client->Iframe(undef);
  $V{iframe_ref01_match} = {
    'account_id' => $setup->{idmap}{'account01'},
  };

  $V{iframe_ref01_list_result} = $V{iframe_ref01_ent}->list($V{iframe_ref01_match}, undef);
  ok(Voxgig::Struct::islist($V{iframe_ref01_list_result}), 'iframe list: is array');

    last BASIC_FLOW;
  }

  if ($setup->{live}) {
    my @missing = grep { $setup->{synthetic_only} || !defined $setup->{idmap}{$_} } ('account01');
    if (@missing) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'iframe: basic flow', 'Live entity test blocked: needs ' . join(', ', @missing) . ' via BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID');
      last BASIC_FLOW;
    }
  }
  my $client = $setup->{client};
  my %V;

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # CREATE
  $V{iframe_ref01_ent} = $client->Iframe(undef);
  $V{iframe_ref01_data} = BluefinPayconexHelpers::to_map(BluefinPayconexHelpers::gp(
    BluefinPayconexHelpers::gpath($setup->{data}, 'new.iframe'), 'iframe_ref01'));
  $V{iframe_ref01_data}{'account_id'} = $setup->{idmap}{'account01'};

  $V{iframe_ref01_data_result} = $V{iframe_ref01_ent}->create($V{iframe_ref01_data}, undef);
  $V{iframe_ref01_data} = BluefinPayconexHelpers::to_map(ref($V{iframe_ref01_data_result}) && $V{iframe_ref01_data_result}->can('data_get') ? $V{iframe_ref01_data_result}->data_get : $V{iframe_ref01_data_result});
  ok(defined $V{iframe_ref01_data}, 'iframe create: data');
  ok(defined $V{iframe_ref01_data}{id}, 'iframe create: id');

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LIST
  $V{iframe_ref01_match} = {
    'account_id' => $setup->{idmap}{'account01'},
  };

  $V{iframe_ref01_list_result} = $V{iframe_ref01_ent}->list($V{iframe_ref01_match}, undef);
  ok(Voxgig::Struct::islist($V{iframe_ref01_list_result}), 'iframe list: is array');

  $V{found_item} = Voxgig::Struct::select(
    BluefinPayconexTestRunner::entity_list_to_data($V{iframe_ref01_list_result}),
    { 'id' => $V{iframe_ref01_data}{id} });
  ok(!Voxgig::Struct::isempty($V{found_item}), 'iframe list: item exists');

}

sub iframe_basic_setup {
  my ($extra) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $entity_data_file = Cwd::abs_path(
    "$FindBin::Bin/../../.sdk/test/entity/iframe/IframeTestData.json");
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
    ['iframe01', 'iframe02', 'iframe03', 'account01', 'account02', 'account03'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  my $entid_env_raw = $ENV{'BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID'};
  my $idmap_overridden = (defined $entid_env_raw && $entid_env_raw =~ /^\s*\{/) ? 1 : 0;

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID' => $idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
    'BLUEFIN_PAYCONEX_SECRET' => '',
  });

  my $idmap_resolved = BluefinPayconexHelpers::to_map($env->{'BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID'});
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
