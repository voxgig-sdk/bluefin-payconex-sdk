#!perl
# ApiKeyScope entity test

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
  my $ent = $testsdk->ApiKeyScope(undef);
  ok(defined $ent, 'api_key_scope: create instance');
}

{
  package BluefinPayconexEntityTestApiKeyScopeFailHook;
  our @ISA = ('BluefinPayconexBaseFeature');

  sub new {
    my ($class) = @_;
    my $self = BluefinPayconexBaseFeature::new($class);
    $self->{name} = 'failhook';
    $self->{unexpected} = 0;
    return $self;
  }

  sub init { }
  sub PreSpec { die "api_key_scope hook failed\n" }
  sub PreUnexpected { $_[0]->{unexpected}++; return }
}

{
  my $offline = { net => { offline => 1 } };
  my $died = !eval {
    my $next = BluefinPayconexSDK->test($offline, undef)->ApiKeyScope(undef)->stream('list', undef, undef);
    1 while defined $next->();
    1;
  };
  like($died ? "$@" : '', qr/offline/, 'api_key_scope: a failed stream raises');

  ok(eval {
    my $next = BluefinPayconexSDK->test($offline, undef)->ApiKeyScope(undef)
      ->stream('list', undef, { ctrl => { throw => 0 } });
    1 while defined $next->();
    1;
  }, 'api_key_scope: under throw false a failed stream ends');

  if (BluefinPayconexConfig::shared_config()->{feature}{rbac}) {
    my $denied = BluefinPayconexSDK->test(undef, { feature => { rbac => { active => 1, deny => 1 } } });
    my $denyerr = eval {
      my $next = $denied->ApiKeyScope(undef)->stream('list', undef, undef);
      1 while defined $next->();
      undef;
    } // $@;
    is(ref $denyerr ? $denyerr->{code} : undef, 'rbac_denied',
      'api_key_scope: a denied stream raises');
  }
}

{
  my $explain = {};
  my $ctrl = { explain => $explain };
  my $next = BluefinPayconexSDK->test(undef, undef)->ApiKeyScope(undef)
    ->stream('list', undef, { ctrl => $ctrl });
  1 while defined $next->();
  is_deeply([sort keys %$ctrl], ['explain'], 'api_key_scope: the stream leaves the caller ctrl');
  ok($explain == $ctrl->{explain} && 0 < keys %$explain,
    'api_key_scope: the caller explain record is filled');
}

{
  my $hook = BluefinPayconexEntityTestApiKeyScopeFailHook->new;
  my $client = BluefinPayconexSDK->new({ feature => { test => { active => 1 } }, extend => [$hook] });

  my $err = eval { $client->ApiKeyScope(undef)->list(undef, undef); undef } // $@;
  like("$err", qr/hook failed/, 'api_key_scope: a dying hook fails the operation');
  ok(0 < $hook->{unexpected}, 'api_key_scope: PreUnexpected fired');

  my $fired = $hook->{unexpected};
  my $out = eval { $client->ApiKeyScope(undef)->list(undef, { throw => 0 }) };
  ok(!$@ && !defined $out, 'api_key_scope: under throw false the call returns undef');
  ok($fired < $hook->{unexpected}, 'api_key_scope: PreUnexpected fired under throw false');
}

{
  my $seed = { entity => { 'api_key_scope' => { l1 => { id => 'l1' }, l2 => { id => 'l2' } } } };
  my $items = BluefinPayconexSDK->test($seed, undef)->ApiKeyScope(undef)->list(undef, undef);
  # list resolves to one entity per record; data_get reads the record.
  is(scalar(@$items), 2, 'api_key_scope: list answers each seeded record');
  my $entities = grep {
    Scalar::Util::blessed($_) && $_->can('data_get') && Voxgig::Struct::ismap($_->data_get)
  } @$items;
  is($entities, 2, 'api_key_scope: each listed item is an entity carrying its record');
}

SKIP: {
  skip('feature not present in this SDK: validate', 2)
    unless BluefinPayconexConfig::shared_config()->{feature}{validate};
  my $opts = { feature => { validate => { active => 1, request => 0, response => 1 } } };
  my $listed = eval {
    BluefinPayconexSDK->test({ entity => { 'api_key_scope' => { v1 => {  } } } }, $opts)->ApiKeyScope(undef)->list(undef, undef)
  };
  is_deeply([map { $_->data_get->{id} } @{ $listed // [] }], ['v1'],
    'api_key_scope: validate checks each listed record') or diag("$@");
  my $err = eval {
    BluefinPayconexSDK->test({ entity => { 'api_key_scope' => { v1 => { 'category' => 1 } } } }, $opts)->ApiKeyScope(undef)->list(undef, undef); undef
  } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'api_key_scope: a mistyped listed record fails with validate_failed');
}

SKIP: {
  skip('feature not present in this SDK: validate', 1)
    unless BluefinPayconexConfig::shared_config()->{feature}{validate};
  my $client = BluefinPayconexSDK->test(undef, { feature => { validate => { active => 1 } } });
  my $err = eval { $client->ApiKeyScope(undef)->list({ 'category' => 1 }, undef); undef } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'api_key_scope: an invalid request fails with validate_failed');
}

BASIC_FLOW: {
  my $setup = api_key_scope_basic_setup(undef);
  my $_live = $setup->{live} ? 1 : 0;
  # Per-op sdk-test-control.json skip.
  for my $_op (('list')) {
    my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
      'entityOp', "api_key_scope." . $_op, $_live ? 'live' : 'unit');
    if ($_should_skip) {
      note($_reason || 'skipped via sdk-test-control.json');
      pass('api_key_scope: basic flow skipped via sdk-test-control.json');
      last BASIC_FLOW;
    }
  }
  my $client = $setup->{client};
  my %V;

  # Bootstrap entity data from existing test data.
  $V{api_key_scope_ref01_data_raw} = Voxgig::Struct::items(BluefinPayconexHelpers::to_map(
    BluefinPayconexHelpers::gpath($setup->{data}, 'existing.api_key_scope')));
  $V{api_key_scope_ref01_data} = undef;
  if (@{ $V{api_key_scope_ref01_data_raw} || [] }) {
    $V{api_key_scope_ref01_data} = BluefinPayconexHelpers::to_map($V{api_key_scope_ref01_data_raw}[0][1]);
  }

  BluefinPayconexTestRunner::live_pace() if $setup->{live};
  # LIST
  $V{api_key_scope_ref01_ent} = $client->ApiKeyScope(undef);
  $V{api_key_scope_ref01_match} = {};

  $V{api_key_scope_ref01_list_result} = $V{api_key_scope_ref01_ent}->list($V{api_key_scope_ref01_match}, undef);
  ok(Voxgig::Struct::islist($V{api_key_scope_ref01_list_result}), 'api_key_scope list: is array');

}

sub api_key_scope_basic_setup {
  my ($extra) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $entity_data_file = Cwd::abs_path(
    "$FindBin::Bin/../../.sdk/test/entity/api_key_scope/ApiKeyScopeTestData.json");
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
    ['api_key_scope01', 'api_key_scope02', 'api_key_scope03'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  my $entid_env_raw = $ENV{'BLUEFIN_PAYCONEX_TEST_API_KEY_SCOPE_ENTID'};
  my $idmap_overridden = (defined $entid_env_raw && $entid_env_raw =~ /^\s*\{/) ? 1 : 0;

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_API_KEY_SCOPE_ENTID' => $idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
    'BLUEFIN_PAYCONEX_SECRET' => '',
  });

  my $idmap_resolved = BluefinPayconexHelpers::to_map($env->{'BLUEFIN_PAYCONEX_TEST_API_KEY_SCOPE_ENTID'});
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
