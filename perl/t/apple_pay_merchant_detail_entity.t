#!perl
# ApplePayMerchantDetail entity test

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
  my $ent = $testsdk->ApplePayMerchantDetail(undef);
  ok(defined $ent, 'apple_pay_merchant_detail: create instance');
}

SKIP: {
  skip('feature not present in this SDK: validate', 1)
    unless BluefinPayconexConfig::shared_config()->{feature}{validate};
  my $client = BluefinPayconexSDK->test(undef, { feature => { validate => { active => 1 } } });
  my $err = eval { $client->ApplePayMerchantDetail(undef)->load({ 'account_id' => 'x' }, undef); undef } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'apple_pay_merchant_detail: an invalid request fails with validate_failed');
}

{
  my $client = BluefinPayconexSDK->test(undef, undef);
  my $dflt = BluefinPayconexSDK->test(undef, { 'params' => { 'account_id' => 101 } });
  for my $call ([$client->ApplePayMerchantDetail({ 'account_id' => 101 }), {}], [$client->ApplePayMerchantDetail(undef), { 'account_id' => 101 }],
    [$dflt->ApplePayMerchantDetail(undef), {}]) {
    my ($ent, $data) = @$call;
    is($ent->create($data, undef), $ent,
      'apple_pay_merchant_detail: create takes its route parameters from the entity, the data or the params option');
  }
}

{
  my $given = { 'account_id' => 101 };
  my $url = (eval { BluefinPayconexSDK->test(undef, { 'params' => $given })
    ->prepare({ 'path' => '/api/v4/accounts/{accountId}/applePay/enrollment', 'method' => 'GET' }) } || {})->{url} // '';
  my @missing = grep { index($url, "$_") < 0 } values %$given;
  ok(!@missing, 'apple_pay_merchant_detail: direct() takes its route parameters from the params option')
    or diag("$url $@");
}

BASIC_FLOW: {
  my $setup = apple_pay_merchant_detail_basic_setup(undef);
  my $_live = $setup->{live} ? 1 : 0;
  # Per-op sdk-test-control.json skip.
  for my $_op (('create', 'load')) {
    my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
      'entityOp', "apple_pay_merchant_detail." . $_op, $_live ? 'live' : 'unit');
    if ($_should_skip) {
      note($_reason || 'skipped via sdk-test-control.json');
      pass('apple_pay_merchant_detail: basic flow skipped via sdk-test-control.json');
      last BASIC_FLOW;
    }
  }
  if ($setup->{live} && ($ENV{VOXGIG_GETONLY_GUARD} // '') eq 'TRUE') {
    note('LIVE STEP {"id":"apple_pay_merchant_detail.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /api/v4/accounts/{accountId}/applePay/enrollment"}');
  my $client = $setup->{client};
  my %V;

  # Bootstrap entity data from existing test data.
  $V{apple_pay_merchant_detail_ref01_data_raw} = Voxgig::Struct::items(BluefinPayconexHelpers::to_map(
    BluefinPayconexHelpers::gpath($setup->{data}, 'existing.apple_pay_merchant_detail')));
  $V{apple_pay_merchant_detail_ref01_data} = undef;
  if (@{ $V{apple_pay_merchant_detail_ref01_data_raw} || [] }) {
    $V{apple_pay_merchant_detail_ref01_data} = BluefinPayconexHelpers::to_map($V{apple_pay_merchant_detail_ref01_data_raw}[0][1]);
  }

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LOAD
  $V{apple_pay_merchant_detail_ref01_ent} = $client->ApplePayMerchantDetail(undef);
  $V{apple_pay_merchant_detail_ref01_match_dt0} = {};
  $V{apple_pay_merchant_detail_ref01_data_dt0_loaded} = $V{apple_pay_merchant_detail_ref01_ent}->load($V{apple_pay_merchant_detail_ref01_match_dt0}, undef);
  ok(defined $V{apple_pay_merchant_detail_ref01_data_dt0_loaded}, 'apple_pay_merchant_detail load: data');

    last BASIC_FLOW;
  }

  if ($setup->{live}) {
    my @missing = grep { $setup->{synthetic_only} || !defined $setup->{idmap}{$_} } ('account01');
    if (@missing) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'apple_pay_merchant_detail: basic flow', 'Live entity test blocked: needs ' . join(', ', @missing) . ' via BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID');
      last BASIC_FLOW;
    }
  }
  my $client = $setup->{client};
  my %V;

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # CREATE
  $V{apple_pay_merchant_detail_ref01_ent} = $client->ApplePayMerchantDetail(undef);
  $V{apple_pay_merchant_detail_ref01_data} = BluefinPayconexHelpers::to_map(BluefinPayconexHelpers::gp(
    BluefinPayconexHelpers::gpath($setup->{data}, 'new.apple_pay_merchant_detail'), 'apple_pay_merchant_detail_ref01'));
  $V{apple_pay_merchant_detail_ref01_data}{'account_id'} = $setup->{idmap}{'account01'};

  $V{apple_pay_merchant_detail_ref01_data_result} = $V{apple_pay_merchant_detail_ref01_ent}->create($V{apple_pay_merchant_detail_ref01_data}, undef);
  $V{apple_pay_merchant_detail_ref01_data} = BluefinPayconexHelpers::to_map(ref($V{apple_pay_merchant_detail_ref01_data_result}) && $V{apple_pay_merchant_detail_ref01_data_result}->can('data_get') ? $V{apple_pay_merchant_detail_ref01_data_result}->data_get : $V{apple_pay_merchant_detail_ref01_data_result});
  ok(defined $V{apple_pay_merchant_detail_ref01_data}, 'apple_pay_merchant_detail create: data');

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LOAD
  $V{apple_pay_merchant_detail_ref01_match_dt0} = {};
  $V{apple_pay_merchant_detail_ref01_data_dt0_loaded} = $V{apple_pay_merchant_detail_ref01_ent}->load($V{apple_pay_merchant_detail_ref01_match_dt0}, undef);
  ok(defined $V{apple_pay_merchant_detail_ref01_data_dt0_loaded}, 'apple_pay_merchant_detail load: data');

}

sub apple_pay_merchant_detail_basic_setup {
  my ($extra) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $entity_data_file = Cwd::abs_path(
    "$FindBin::Bin/../../.sdk/test/entity/apple_pay_merchant_detail/ApplePayMerchantDetailTestData.json");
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
    ['apple_pay_merchant_detail01', 'apple_pay_merchant_detail02', 'apple_pay_merchant_detail03', 'account01', 'account02', 'account03'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  my $entid_env_raw = $ENV{'BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID'};
  my $idmap_overridden = (defined $entid_env_raw && $entid_env_raw =~ /^\s*\{/) ? 1 : 0;

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID' => $idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
    'BLUEFIN_PAYCONEX_SECRET' => '',
  });

  my $idmap_resolved = BluefinPayconexHelpers::to_map($env->{'BLUEFIN_PAYCONEX_TEST_APPLE_PAY_MERCHANT_DETAIL_ENTID'});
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
