#!perl
# Iframe direct test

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

sub live_ok {
  my ($result) = @_;
  my $status = BluefinPayconexHelpers::to_int($result->{status});
  return !defined $result->{err} && $result->{ok} && $status >= 200 && $status < 300;
}

DIRECT_LIST: {
  my $setup = iframe_direct_setup([
    { 'id' => 'direct01' },
    { 'id' => 'direct02' },
  ]);
  my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
    'direct', 'direct-list-iframe', $setup->{live} ? 'live' : 'unit');
  if ($_should_skip) {
    note($_reason || 'skipped via sdk-test-control.json');
    pass('direct-list-iframe: skipped via sdk-test-control.json');
    last DIRECT_LIST;
  }
  if ($setup->{live}) {
    my @missing = grep { !defined $setup->{idmap}{$_} } ('account01');
    if (@missing) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'direct-list-iframe', 'Live test blocked: needs ' . join(', ', @missing) . ' via BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID');
      last DIRECT_LIST;
    }
  }
  my $client = $setup->{client};

  my $params = {};
  $params->{'account_id'} = $setup->{live} ? $setup->{idmap}{'account01'} : 'direct01';

  my $result = $client->direct({
    'path' => 'api/v4/accounts/{account_id}/payment-iframe',
    'method' => 'GET',
    'params' => $params,
  });
  if ($setup->{live}) {
    if (!live_ok($result)) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'direct-list-iframe', 'Live list failed: ' . BluefinPayconexTestRunner::live_describe($result));
      last DIRECT_LIST;
    }
    if (!defined BluefinPayconexTestRunner::live_list($result->{data})) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'direct-list-iframe', 'Live list returned no list: ' . BluefinPayconexTestRunner::live_describe($result));
      last DIRECT_LIST;
    }
    pass('direct-list-iframe: live ok');
  }
  else {
    ok(!defined $result->{err}, 'direct-list-iframe: no error');
    ok($result->{ok}, 'direct-list-iframe: ok');
    is(BluefinPayconexHelpers::to_int($result->{status}), 200, 'direct-list-iframe: status');
    ok(Voxgig::Struct::islist($result->{data}), 'direct-list-iframe: data is array');
    is(scalar @{ $result->{data} }, 2, 'direct-list-iframe: data length');
    is(scalar @{ $setup->{calls} }, 1, 'direct-list-iframe: 1 call');
  }
}

DIRECT_LOAD: {
  my $setup = iframe_direct_setup({ 'id' => 'direct01' });
  my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
    'direct', 'direct-load-iframe', $setup->{live} ? 'live' : 'unit');
  if ($_should_skip) {
    note($_reason || 'skipped via sdk-test-control.json');
    pass('direct-load-iframe: skipped via sdk-test-control.json');
    last DIRECT_LOAD;
  }
  my $client = $setup->{client};

  my $params = {};
  my $query = {};
  if ($setup->{live}) {
    $params->{'account_id'} = 120615523104;
    $params->{'iframe_id'} = 'ifr_d193148ac2624de7b43a191682a8822f';
  }
  else {
    $params->{'account_id'} = 'direct01';
    $params->{'iframe_id'} = 'direct02';
  }

  my $result = $client->direct({
    'path' => 'api/v4/accounts/{account_id}/payment-iframe/{iframe_id}',
    'method' => 'GET',
    'params' => $params,
    'query' => $query,
  });
  if ($setup->{live}) {
    if (!live_ok($result)) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'direct-load-iframe', 'Live load failed: ' . BluefinPayconexTestRunner::live_describe($result));
      last DIRECT_LOAD;
    }
    if (!defined $result->{data}) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'direct-load-iframe', 'Live load returned no data: ' . BluefinPayconexTestRunner::live_describe($result));
      last DIRECT_LOAD;
    }
    pass('direct-load-iframe: live ok');
  }
  else {
    ok(!defined $result->{err}, 'direct-load-iframe: no error');
    ok($result->{ok}, 'direct-load-iframe: ok');
    is(BluefinPayconexHelpers::to_int($result->{status}), 200, 'direct-load-iframe: status');
    ok(defined $result->{data}, 'direct-load-iframe: data');
    if (Voxgig::Struct::ismap($result->{data})) {
      is($result->{data}{id}, 'direct01', 'direct-load-iframe: id');
    }
    is(scalar @{ $setup->{calls} }, 1, 'direct-load-iframe: 1 call');
  }
}


sub iframe_direct_setup {
  my ($mockres) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $calls = [];

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID' => {},
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
  });

  my $live = ((($env->{'BLUEFIN_PAYCONEX_TEST_LIVE'}) || '') eq 'TRUE') ? 1 : 0;

  if ($live) {
    # live_client_options() FIRST so the generated fields below win:
    # sdk-test-control.json's test.client.options adds to the live client,
    # it does not redirect it (a later key wins in a Perl hash literal).
    my $client = BluefinPayconexSDK->new({
      %{ BluefinPayconexTestRunner::live_client_options() },
      'apikey' => $env->{'BLUEFIN_PAYCONEX_APIKEY'},
    });
    my $idmap = $env->{'BLUEFIN_PAYCONEX_TEST_IFRAME_ENTID'};
    return {
      'client' => $client,
      'calls' => $calls,
      'live' => 1,
      'idmap' => ref $idmap eq 'HASH' ? $idmap : {},
    };
  }

  my $mock_fetch = sub {
    my ($url, $init) = @_;
    push @$calls, { 'url' => $url, 'init' => $init };
    return ({
      'status' => 200,
      'statusText' => 'OK',
      'headers' => {},
      'json' => sub {
        return defined $mockres ? $mockres : { 'id' => 'direct01' };
      },
      'body' => 'mock',
    }, undef);
  };

  my $client = BluefinPayconexSDK->new({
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
  };
}

done_testing();
