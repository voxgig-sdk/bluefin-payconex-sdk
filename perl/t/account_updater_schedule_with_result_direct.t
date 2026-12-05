#!perl
# AccountUpdaterScheduleWithResult direct test

use strict;
use warnings;
use Test::More;
use FindBin;
use lib "$FindBin::Bin/../lib";
use Cwd ();
use JSON::PP ();

use BluefinPayconexSDK;
require(Cwd::abs_path("$FindBin::Bin/runner.pm"));

# main.kit.test.live.strict is true (the default is true): a live
# request that fails, or a live test missing an input it needs,
# fails the test.
# An account with no record for a test to read skips it either way.
use constant LIVE_STRICT => 1;

sub live_ok {
  my ($result) = @_;
  my $status = BluefinPayconexHelpers::to_int($result->{status});
  return !defined $result->{err} && $result->{ok} && $status >= 200 && $status < 300;
}

DIRECT_LIST: {
  my $setup = account_updater_schedule_with_result_direct_setup([
    { 'id' => 'direct01' },
    { 'id' => 'direct02' },
  ]);
  my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
    'direct', 'direct-list-account_updater_schedule_with_result', $setup->{live} ? 'live' : 'unit');
  if ($_should_skip) {
    note($_reason || 'skipped via sdk-test-control.json');
    pass('direct-list-account_updater_schedule_with_result: skipped via sdk-test-control.json');
    last DIRECT_LIST;
  }
  if ($setup->{live} && ($ENV{VOXGIG_GETONLY_GUARD} // '') eq 'TRUE' && !defined $setup->{idmap}{'account01'}) {
    note('LIVE STEP {"id":"direct-list-account_updater_schedule_with_result","state":"excluded","attempted":false,"reason":"GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives"}');
    note('Live coverage incomplete: direct-list-account_updater_schedule_with_result excluded (GET-only live run: needs account01, which only POST /api/v4/accounts/{accountId}/account-updater/pan/subscribe gives)');
    pass('direct-list-account_updater_schedule_with_result: skipped, a GET-only live run excludes it');
    last DIRECT_LIST;
  }
  if ($setup->{live}) {
    my @missing = grep { !defined $setup->{idmap}{$_} } ('account01', 'schedule01');
    if (@missing) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'direct-list-account_updater_schedule_with_result', 'Live test blocked: needs ' . join(', ', @missing) . ' via BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_WITH_RESULT_ENTID');
      last DIRECT_LIST;
    }
  }
  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  my $client = $setup->{client};

  my $params = {};
  my $query = {};
  $params->{'account_id'} = $setup->{live} ? $setup->{idmap}{'account01'} : 'direct01';
  $params->{'schedule_id'} = $setup->{live} ? $setup->{idmap}{'schedule01'} : 'direct02';

  my $result = $client->direct({
    'path' => 'api/v4/accounts/{account_id}/account-updater/schedules/{schedule_id}/results',
    'method' => 'GET',
    'params' => $params,
    'query' => $query,
  });
  if ($setup->{live}) {
    if (!live_ok($result)) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'direct-list-account_updater_schedule_with_result', 'Live list failed: ' . BluefinPayconexTestRunner::live_describe($result));
      last DIRECT_LIST;
    }
    if (!defined BluefinPayconexTestRunner::live_list($result->{data})) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'direct-list-account_updater_schedule_with_result', 'Live list returned no list: ' . BluefinPayconexTestRunner::live_describe($result));
      last DIRECT_LIST;
    }
    pass('direct-list-account_updater_schedule_with_result: live ok');
  }
  else {
    ok(!defined $result->{err}, 'direct-list-account_updater_schedule_with_result: no error');
    ok($result->{ok}, 'direct-list-account_updater_schedule_with_result: ok');
    is(BluefinPayconexHelpers::to_int($result->{status}), 200, 'direct-list-account_updater_schedule_with_result: status');
    ok(Voxgig::Struct::islist($result->{data}), 'direct-list-account_updater_schedule_with_result: data is array');
    is(scalar @{ $result->{data} }, 2, 'direct-list-account_updater_schedule_with_result: data length');
    is($result->{text}, $setup->{body}, 'direct-list-account_updater_schedule_with_result: text is the body sent');
    is(scalar @{ $setup->{calls} }, 1, 'direct-list-account_updater_schedule_with_result: 1 call');
  }
}


sub account_updater_schedule_with_result_direct_setup {
  my ($mockres) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $calls = [];

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_WITH_RESULT_ENTID' => {},
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
    'BLUEFIN_PAYCONEX_SECRET' => '',
  });

  my $live = ((($env->{'BLUEFIN_PAYCONEX_TEST_LIVE'}) || '') eq 'TRUE') ? 1 : 0;

  if ($live) {
    # live_client_options() FIRST so the generated fields below win:
    # sdk-test-control.json's test.client.options adds to the live client,
    # it does not redirect it (a later key wins in a Perl hash literal).
    my $client = BluefinPayconexSDK->new({
      %{ BluefinPayconexTestRunner::live_client_options() },
      'apikey' => $env->{'BLUEFIN_PAYCONEX_APIKEY'},
      'secret' => $env->{'BLUEFIN_PAYCONEX_SECRET'},
    });
    my $idmap = $env->{'BLUEFIN_PAYCONEX_TEST_ACCOUNT_UPDATER_SCHEDULE_WITH_RESULT_ENTID'};
    # A path parameter's example stands in for an id *_ENTID does not give.
    $idmap = { 'account01' => 120615523104, 'schedule01' => 'css_42ffe2fd59e74d719970f1c966430323',
      %{ ref $idmap eq 'HASH' ? $idmap : {} } };
    return {
      'client' => $client,
      'calls' => $calls,
      'live' => 1,
      'idmap' => ref $idmap eq 'HASH' ? $idmap : {},
    };
  }

  $mockres = { 'id' => 'direct01' } unless defined $mockres;
  my $body = JSON::PP->new->canonical->encode($mockres);

  my $mock_fetch = sub {
    my ($url, $init) = @_;
    push @$calls, { 'url' => $url, 'init' => $init };
    return ({
      'status' => 200,
      'statusText' => 'OK',
      'headers' => {},
      'json' => sub { return $mockres; },
      'body' => $body,
    }, undef);
  };

  my $client = BluefinPayconexSDK->new({
    'auth' => undef,
    'base' => 'http://localhost:8080',
    'system' => {
      'fetch' => $mock_fetch,
    },
  });

  return {
    'client' => $client,
    'calls' => $calls,
    'live' => 0,
    'idmap' => {},
    'body' => $body,
  };
}

done_testing();
