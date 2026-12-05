#!perl
# Webhook entity test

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
  my $ent = $testsdk->Webhook(undef);
  ok(defined $ent, 'webhook: create instance');
}

SKIP: {
  skip('feature not present in this SDK: validate', 1)
    unless BluefinPayconexConfig::shared_config()->{feature}{validate};
  my $client = BluefinPayconexSDK->test(undef, { feature => { validate => { active => 1 } } });
  my $err = eval { $client->Webhook(undef)->list({ 'account_id' => 1 }, undef); undef } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'webhook: an invalid request fails with validate_failed');
}

{
  my $client = BluefinPayconexSDK->test(undef, undef);
  my $dflt = BluefinPayconexSDK->test(undef, { 'params' => { 'account_id' => 'route101' } });
  for my $call ([$client->Webhook({ 'account_id' => 'route101' }), {}], [$client->Webhook(undef), { 'account_id' => 'route101' }],
    [$dflt->Webhook(undef), {}]) {
    my ($ent, $data) = @$call;
    is($ent->create($data, undef), $ent,
      'webhook: create takes its route parameters from the entity, the data or the params option');
  }
}

{
  my $given = { 'account_id' => 'route101' };
  my $url = (eval { BluefinPayconexSDK->test(undef, { 'params' => $given })
    ->prepare({ 'path' => '/api/v4/accounts/{accountId}/webhooks', 'method' => 'GET' }) } || {})->{url} // '';
  my @missing = grep { index($url, "$_") < 0 } values %$given;
  ok(!@missing, 'webhook: direct() takes its route parameters from the params option')
    or diag("$url $@");
}

BASIC_FLOW: {
  my $setup = webhook_basic_setup(undef);
  my $_live = $setup->{live} ? 1 : 0;
  # Per-op sdk-test-control.json skip.
  for my $_op (('create', 'list', 'update', 'load', 'remove')) {
    my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
      'entityOp', "webhook." . $_op, $_live ? 'live' : 'unit');
    if ($_should_skip) {
      note($_reason || 'skipped via sdk-test-control.json');
      pass('webhook: basic flow skipped via sdk-test-control.json');
      last BASIC_FLOW;
    }
  }
  if ($setup->{live} && ($ENV{VOXGIG_GETONLY_GUARD} // '') eq 'TRUE') {
    note('LIVE STEP {"id":"webhook.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /api/v4/accounts/{accountId}/webhooks"}');
    note('LIVE STEP {"id":"webhook.update.2","state":"excluded","attempted":false,"reason":"GET-only live run: needs PATCH /api/v4/accounts/{accountId}/webhooks/{webhookID}"}');
    note('LIVE STEP {"id":"webhook.remove.4","state":"excluded","attempted":false,"reason":"GET-only live run: needs DELETE /api/v4/accounts/{accountId}/webhooks/{webhookID}"}');
    note('LIVE STEP {"id":"webhook.list.5","state":"excluded","attempted":false,"reason":"GET-only live run: checks a removal this run does not make"}');
  if ($setup->{live}) {
    my %live_ex = ('account01' => '120615523104');
    for my $k (sort keys %live_ex) {
      $setup->{idmap}{$k} = $live_ex{$k} if $setup->{synthetic_only} || !defined $setup->{idmap}{$k};
    }
  }
  my $client = $setup->{client};
  if ($setup->{live}) {
    my $live_id = $setup->{synthetic_only} ? undef : $setup->{idmap}{'webhook01'};
    $live_id //= 'wbh_d193148ac2624de7b43a191682a8822f';
    BluefinPayconexTestRunner::live_pace();
    BluefinPayconexTestRunner::live_existing($setup, LIVE_STRICT, 'webhook: basic flow', 'webhook',
      sub { $client->Webhook(undef)->list({'account_id' => $setup->{idmap}{'account01'}}, undef) }, 'id', $live_id)
      or last BASIC_FLOW;
  }
  my %V;

  # Bootstrap entity data from existing test data.
  $V{webhook_ref01_data_raw} = Voxgig::Struct::items(BluefinPayconexHelpers::to_map(
    BluefinPayconexHelpers::gpath($setup->{data}, 'existing.webhook')));
  $V{webhook_ref01_data} = undef;
  if (@{ $V{webhook_ref01_data_raw} || [] }) {
    $V{webhook_ref01_data} = BluefinPayconexHelpers::to_map($V{webhook_ref01_data_raw}[0][1]);
  }

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LIST
  $V{webhook_ref01_ent} = $client->Webhook(undef);
  $V{webhook_ref01_match} = {
    'account_id' => $setup->{idmap}{'account01'},
  };

  $V{webhook_ref01_list_result} = $V{webhook_ref01_ent}->list($V{webhook_ref01_match}, undef);
  ok(Voxgig::Struct::islist($V{webhook_ref01_list_result}), 'webhook list: is array');

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LOAD
  $V{webhook_ref01_match_dt0} = {
    'id' => $V{webhook_ref01_data}{id},
  };
  $V{webhook_ref01_match_dt0}{'account_id'} = $setup->{idmap}{'account_id'} // $setup->{idmap}{'account01'};
  $V{webhook_ref01_data_dt0_loaded} = $V{webhook_ref01_ent}->load($V{webhook_ref01_match_dt0}, undef);
  $V{webhook_ref01_data_dt0_load_result} = BluefinPayconexHelpers::to_map(ref($V{webhook_ref01_data_dt0_loaded}) && $V{webhook_ref01_data_dt0_loaded}->can('data_get') ? $V{webhook_ref01_data_dt0_loaded}->data_get : $V{webhook_ref01_data_dt0_loaded});
  ok(defined $V{webhook_ref01_data_dt0_load_result}, 'webhook load: data');
  is($V{webhook_ref01_data_dt0_load_result}{id}, $V{webhook_ref01_data}{id}, 'webhook load: id');

    last BASIC_FLOW;
  }

  if ($setup->{live}) {
    my @missing = grep { $setup->{synthetic_only} || !defined $setup->{idmap}{$_} } ('account01');
    if (@missing) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'webhook: basic flow', 'Live entity test blocked: needs ' . join(', ', @missing) . ' via BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID');
      last BASIC_FLOW;
    }
  }
  my $client = $setup->{client};
  my %V;

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # CREATE
  $V{webhook_ref01_ent} = $client->Webhook(undef);
  $V{webhook_ref01_data} = BluefinPayconexHelpers::to_map(BluefinPayconexHelpers::gp(
    BluefinPayconexHelpers::gpath($setup->{data}, 'new.webhook'), 'webhook_ref01'));
  $V{webhook_ref01_data}{'account_id'} = $setup->{idmap}{'account01'};

  $V{webhook_ref01_data_result} = $V{webhook_ref01_ent}->create($V{webhook_ref01_data}, undef);
  $V{webhook_ref01_data} = BluefinPayconexHelpers::to_map(ref($V{webhook_ref01_data_result}) && $V{webhook_ref01_data_result}->can('data_get') ? $V{webhook_ref01_data_result}->data_get : $V{webhook_ref01_data_result});
  ok(defined $V{webhook_ref01_data}, 'webhook create: data');
  ok(defined $V{webhook_ref01_data}{id}, 'webhook create: id');

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LIST
  $V{webhook_ref01_match} = {
    'account_id' => $setup->{idmap}{'account01'},
  };

  $V{webhook_ref01_list_result} = $V{webhook_ref01_ent}->list($V{webhook_ref01_match}, undef);
  ok(Voxgig::Struct::islist($V{webhook_ref01_list_result}), 'webhook list: is array');

  $V{found_item} = Voxgig::Struct::select(
    BluefinPayconexTestRunner::entity_list_to_data($V{webhook_ref01_list_result}),
    { 'id' => $V{webhook_ref01_data}{id} });
  ok(!Voxgig::Struct::isempty($V{found_item}), 'webhook list: item exists');

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # UPDATE
  $V{webhook_ref01_data_up0_up} = {
    'id' => $V{webhook_ref01_data}{id},
    'account_id' => $setup->{idmap}{'account_id'},
  };

  $V{webhook_ref01_markdef_up0_name} = 'event';
  $V{webhook_ref01_markdef_up0_value} = 'Mark01-webhook_ref01_' . $setup->{now};
  $V{webhook_ref01_data_up0_up}{ $V{webhook_ref01_markdef_up0_name} } = $V{webhook_ref01_markdef_up0_value};

  $V{webhook_ref01_resdata_up0_result} = $V{webhook_ref01_ent}->update($V{webhook_ref01_data_up0_up}, undef);
  $V{webhook_ref01_resdata_up0} = BluefinPayconexHelpers::to_map(ref($V{webhook_ref01_resdata_up0_result}) && $V{webhook_ref01_resdata_up0_result}->can('data_get') ? $V{webhook_ref01_resdata_up0_result}->data_get : $V{webhook_ref01_resdata_up0_result});
  ok(defined $V{webhook_ref01_resdata_up0}, 'webhook update: data');
  is($V{webhook_ref01_resdata_up0}{id}, $V{webhook_ref01_data_up0_up}{id}, 'webhook update: id');
  is($V{webhook_ref01_resdata_up0}{ $V{webhook_ref01_markdef_up0_name} }, $V{webhook_ref01_markdef_up0_value}, 'webhook update: mark');

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LOAD
  $V{webhook_ref01_match_dt0} = {
    'id' => $V{webhook_ref01_data}{id},
  };
  $V{webhook_ref01_match_dt0}{'account_id'} = $setup->{idmap}{'account_id'} // $setup->{idmap}{'account01'};
  $V{webhook_ref01_data_dt0_loaded} = $V{webhook_ref01_ent}->load($V{webhook_ref01_match_dt0}, undef);
  $V{webhook_ref01_data_dt0_load_result} = BluefinPayconexHelpers::to_map(ref($V{webhook_ref01_data_dt0_loaded}) && $V{webhook_ref01_data_dt0_loaded}->can('data_get') ? $V{webhook_ref01_data_dt0_loaded}->data_get : $V{webhook_ref01_data_dt0_loaded});
  ok(defined $V{webhook_ref01_data_dt0_load_result}, 'webhook load: data');
  is($V{webhook_ref01_data_dt0_load_result}{id}, $V{webhook_ref01_data}{id}, 'webhook load: id');

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # REMOVE
  $V{webhook_ref01_match_rm0} = {
    'id' => $V{webhook_ref01_data}{id},
  };
  $V{webhook_ref01_match_rm0}{'account_id'} = $setup->{idmap}{'account_id'} // $setup->{idmap}{'account01'};
  $V{webhook_ref01_ent}->remove($V{webhook_ref01_match_rm0}, undef);
  pass('webhook remove: completed');

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LIST
  $V{webhook_ref01_match_rt0} = {
    'account_id' => $setup->{idmap}{'account01'},
  };

  $V{webhook_ref01_list_rt0_result} = $V{webhook_ref01_ent}->list($V{webhook_ref01_match_rt0}, undef);
  ok(Voxgig::Struct::islist($V{webhook_ref01_list_rt0_result}), 'webhook list: is array');

  $V{not_found_item} = Voxgig::Struct::select(
    BluefinPayconexTestRunner::entity_list_to_data($V{webhook_ref01_list_rt0_result}),
    { 'id' => $V{webhook_ref01_data}{id} });
  ok(Voxgig::Struct::isempty($V{not_found_item}), 'webhook list: item not exists');

}

sub webhook_basic_setup {
  my ($extra) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $entity_data_file = Cwd::abs_path(
    "$FindBin::Bin/../../.sdk/test/entity/webhook/WebhookTestData.json");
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
    ['webhook01', 'webhook02', 'webhook03', 'account01', 'account02', 'account03'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  my $entid_env_raw = $ENV{'BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID'};
  my $idmap_overridden = (defined $entid_env_raw && $entid_env_raw =~ /^\s*\{/) ? 1 : 0;

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID' => $idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
    'BLUEFIN_PAYCONEX_SECRET' => '',
  });

  my $idmap_resolved = BluefinPayconexHelpers::to_map($env->{'BLUEFIN_PAYCONEX_TEST_WEBHOOK_ENTID'});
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
