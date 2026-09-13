#!perl
# DynamicDescriptor direct test

use strict;
use warnings;
use Test::More;
use FindBin;
use lib "$FindBin::Bin/../lib";
use Cwd ();

use BluefinPayconexSDK;
require(Cwd::abs_path("$FindBin::Bin/runner.pm"));

DIRECT_LIST: {
  my $setup = dynamic_descriptor_direct_setup([
    { 'id' => 'direct01' },
    { 'id' => 'direct02' },
  ]);
  my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
    'direct', 'direct-list-dynamic_descriptor', $setup->{live} ? 'live' : 'unit');
  if ($_should_skip) {
    note($_reason || 'skipped via sdk-test-control.json');
    pass('direct-list-dynamic_descriptor: skipped via sdk-test-control.json');
    last DIRECT_LIST;
  }
  if ($setup->{live}) {
    for my $_live_key ('account01') {
      if (!defined $setup->{idmap}{$_live_key}) {
        note("live test needs $_live_key via *_ENTID env var (synthetic IDs only)");
        pass('direct-list-dynamic_descriptor: skipped');
        last DIRECT_LIST;
      }
    }
  }
  my $client = $setup->{client};

  my $params = {};
  if ($setup->{live}) {
    $params->{'account_id'} = $setup->{idmap}{'account01'};
  }
  else {
    $params->{'account_id'} = 'direct01';
  }

  my $result = $client->direct({
    'path' => 'api/v4/accounts/{account_id}/dynamic_descriptors',
    'method' => 'GET',
    'params' => $params,
  });
  if ($setup->{live}) {
    # Live mode is lenient: synthetic IDs frequently 4xx and the list-
    # response shape varies wildly across public APIs. Skip rather than
    # fail when the call doesn't return a usable list.
    if (defined $result->{err}) {
      note("list call failed (likely synthetic IDs against live API): $result->{err}");
      pass('direct-list-dynamic_descriptor: skipped (live)');
      last DIRECT_LIST;
    }
    unless ($result->{ok}) {
      note('list call not ok (likely synthetic IDs against live API)');
      pass('direct-list-dynamic_descriptor: skipped (live)');
      last DIRECT_LIST;
    }
    my $status = BluefinPayconexHelpers::to_int($result->{status});
    if ($status < 200 || $status >= 300) {
      note("expected 2xx status, got $status");
      pass('direct-list-dynamic_descriptor: skipped (live)');
      last DIRECT_LIST;
    }
    pass('direct-list-dynamic_descriptor: live ok');
  }
  else {
    ok(!defined $result->{err}, 'direct-list-dynamic_descriptor: no error');
    ok($result->{ok}, 'direct-list-dynamic_descriptor: ok');
    is(BluefinPayconexHelpers::to_int($result->{status}), 200, 'direct-list-dynamic_descriptor: status');
    ok(Voxgig::Struct::islist($result->{data}), 'direct-list-dynamic_descriptor: data is array');
    is(scalar @{ $result->{data} }, 2, 'direct-list-dynamic_descriptor: data length');
    is(scalar @{ $setup->{calls} }, 1, 'direct-list-dynamic_descriptor: 1 call');
  }
}

DIRECT_LOAD: {
  my $setup = dynamic_descriptor_direct_setup({ 'id' => 'direct01' });
  my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
    'direct', 'direct-load-dynamic_descriptor', $setup->{live} ? 'live' : 'unit');
  if ($_should_skip) {
    note($_reason || 'skipped via sdk-test-control.json');
    pass('direct-load-dynamic_descriptor: skipped via sdk-test-control.json');
    last DIRECT_LOAD;
  }
  my $client = $setup->{client};

  my $params = {};
  my $query = {};
  if ($setup->{live}) {
    $params->{'account_id'} = 180000027666;
    $params->{'id'} = 'ddesc_1669911404412ae74cd5eef8f463495d6b';
  }
  else {
    $params->{'account_id'} = 'direct01';
    $params->{'id'} = 'direct02';
  }

  my $result = $client->direct({
    'path' => 'api/v4/accounts/{account_id}/dynamic_descriptors/{id}',
    'method' => 'GET',
    'params' => $params,
    'query' => $query,
  });
  if ($setup->{live}) {
    # Live mode is lenient: synthetic IDs frequently 4xx. Skip rather
    # than fail when the load endpoint isn't reachable with the IDs
    # we can construct from setup idmap.
    if (defined $result->{err}) {
      note("load call failed (likely synthetic IDs against live API): $result->{err}");
      pass('direct-load-dynamic_descriptor: skipped (live)');
      last DIRECT_LOAD;
    }
    unless ($result->{ok}) {
      note('load call not ok (likely synthetic IDs against live API)');
      pass('direct-load-dynamic_descriptor: skipped (live)');
      last DIRECT_LOAD;
    }
    my $status = BluefinPayconexHelpers::to_int($result->{status});
    if ($status < 200 || $status >= 300) {
      note("expected 2xx status, got $status");
      pass('direct-load-dynamic_descriptor: skipped (live)');
      last DIRECT_LOAD;
    }
    pass('direct-load-dynamic_descriptor: live ok');
  }
  else {
    ok(!defined $result->{err}, 'direct-load-dynamic_descriptor: no error');
    ok($result->{ok}, 'direct-load-dynamic_descriptor: ok');
    is(BluefinPayconexHelpers::to_int($result->{status}), 200, 'direct-load-dynamic_descriptor: status');
    ok(defined $result->{data}, 'direct-load-dynamic_descriptor: data');
    if (Voxgig::Struct::ismap($result->{data})) {
      is($result->{data}{id}, 'direct01', 'direct-load-dynamic_descriptor: id');
    }
    is(scalar @{ $setup->{calls} }, 1, 'direct-load-dynamic_descriptor: 1 call');
  }
}


sub dynamic_descriptor_direct_setup {
  my ($mockres) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $calls = [];

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_DYNAMIC_DESCRIPTOR_ENTID' => {},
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
    return {
      'client' => $client,
      'calls' => $calls,
      'live' => 1,
      'idmap' => {},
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
