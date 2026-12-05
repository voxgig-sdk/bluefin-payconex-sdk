#!perl
# IframeInstance direct test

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

DIRECT_LOAD: {
  my $setup = iframe_instance_direct_setup({ 'id' => 'direct01' });
  my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
    'direct', 'direct-load-iframe_instance', $setup->{live} ? 'live' : 'unit');
  if ($_should_skip) {
    note($_reason || 'skipped via sdk-test-control.json');
    pass('direct-load-iframe_instance: skipped via sdk-test-control.json');
    last DIRECT_LOAD;
  }
  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  my $client = $setup->{client};

  my $params = {};
  my $query = {};
  if ($setup->{live}) {
    $params->{'account_id'} = 120615523104;
    $params->{'id'} = 'ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9';
    $params->{'payment_iframe_id'} = 'ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9';
  }
  else {
    $params->{'account_id'} = 'direct01';
    $params->{'id'} = 'direct02';
    $params->{'payment_iframe_id'} = 'direct03';
  }

  my $result = $client->direct({
    'path' => 'api/v4/accounts/{account_id}/payment-iframe/{payment_iframe_id}/instance/{id}',
    'method' => 'GET',
    'params' => $params,
    'query' => $query,
  });
  if ($setup->{live}) {
    if (!live_ok($result)) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'direct-load-iframe_instance', 'Live load failed: ' . BluefinPayconexTestRunner::live_describe($result));
      last DIRECT_LOAD;
    }
    if (!defined $result->{data}) {
      BluefinPayconexTestRunner::live_miss(LIVE_STRICT, 'direct-load-iframe_instance', 'Live load returned no data: ' . BluefinPayconexTestRunner::live_describe($result));
      last DIRECT_LOAD;
    }
    pass('direct-load-iframe_instance: live ok');
  }
  else {
    ok(!defined $result->{err}, 'direct-load-iframe_instance: no error');
    ok($result->{ok}, 'direct-load-iframe_instance: ok');
    is(BluefinPayconexHelpers::to_int($result->{status}), 200, 'direct-load-iframe_instance: status');
    ok(defined $result->{data}, 'direct-load-iframe_instance: data');
    if (Voxgig::Struct::ismap($result->{data})) {
      is($result->{data}{id}, 'direct01', 'direct-load-iframe_instance: id');
    }
    is($result->{text}, $setup->{body}, 'direct-load-iframe_instance: text is the body sent');
    is(scalar @{ $setup->{calls} }, 1, 'direct-load-iframe_instance: 1 call');
  }
}


sub iframe_instance_direct_setup {
  my ($mockres) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $calls = [];

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID' => {},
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
    my $idmap = $env->{'BLUEFIN_PAYCONEX_TEST_IFRAME_INSTANCE_ENTID'};
    # A path parameter's example stands in for an id *_ENTID does not give.
    $idmap = { 'account01' => 120615523104, 'iframe_instance01' => 'ifri_2a08d8fc30b64a8a9d8b9f0ec37b59c9', 'payment_iframe01' => 'ifr_2a08d8fc30b64a8a9d8b9f0ec37b59c9',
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
