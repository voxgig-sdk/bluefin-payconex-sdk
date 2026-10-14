#!perl
# ListApiKeyScopesEntry entity test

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
  my $ent = $testsdk->ListApiKeyScopesEntry(undef);
  ok(defined $ent, 'list_api_key_scopes_entry: create instance');
}

{
  package BluefinPayconexEntityTestListApiKeyScopesEntryFailHook;
  our @ISA = ('BluefinPayconexBaseFeature');

  sub new {
    my ($class) = @_;
    my $self = BluefinPayconexBaseFeature::new($class);
    $self->{name} = 'failhook';
    $self->{unexpected} = 0;
    return $self;
  }

  sub init { }
  sub PreSpec { die "list_api_key_scopes_entry hook failed\n" }
  sub PreUnexpected { $_[0]->{unexpected}++; return }
}

{
  my $offline = { net => { offline => 1 } };
  my $died = !eval {
    my $next = BluefinPayconexSDK->test($offline, undef)->ListApiKeyScopesEntry(undef)->stream('list', undef, undef);
    1 while defined $next->();
    1;
  };
  like($died ? "$@" : '', qr/offline/, 'list_api_key_scopes_entry: a failed stream raises');

  ok(eval {
    my $next = BluefinPayconexSDK->test($offline, undef)->ListApiKeyScopesEntry(undef)
      ->stream('list', undef, { ctrl => { throw => 0 } });
    1 while defined $next->();
    1;
  }, 'list_api_key_scopes_entry: under throw false a failed stream ends');

  if (BluefinPayconexConfig::shared_config()->{feature}{rbac}) {
    my $denied = BluefinPayconexSDK->test(undef, { feature => { rbac => { active => 1, deny => 1 } } });
    my $denyerr = eval {
      my $next = $denied->ListApiKeyScopesEntry(undef)->stream('list', undef, undef);
      1 while defined $next->();
      undef;
    } // $@;
    is(ref $denyerr ? $denyerr->{code} : undef, 'rbac_denied',
      'list_api_key_scopes_entry: a denied stream raises');
  }
}

{
  my $explain = {};
  my $ctrl = { explain => $explain };
  my $next = BluefinPayconexSDK->test(undef, undef)->ListApiKeyScopesEntry(undef)
    ->stream('list', undef, { ctrl => $ctrl });
  1 while defined $next->();
  is_deeply([sort keys %$ctrl], ['explain'], 'list_api_key_scopes_entry: the stream leaves the caller ctrl');
  ok($explain == $ctrl->{explain} && 0 < keys %$explain,
    'list_api_key_scopes_entry: the caller explain record is filled');
}

{
  my $hook = BluefinPayconexEntityTestListApiKeyScopesEntryFailHook->new;
  my $client = BluefinPayconexSDK->new({ feature => { test => { active => 1 } }, extend => [$hook] });

  my $err = eval { $client->ListApiKeyScopesEntry(undef)->list(undef, undef); undef } // $@;
  like("$err", qr/hook failed/, 'list_api_key_scopes_entry: a dying hook fails the operation');
  ok(0 < $hook->{unexpected}, 'list_api_key_scopes_entry: PreUnexpected fired');

  my $fired = $hook->{unexpected};
  my $out = eval { $client->ListApiKeyScopesEntry(undef)->list(undef, { throw => 0 }) };
  ok(!$@ && !defined $out, 'list_api_key_scopes_entry: under throw false the call returns undef');
  ok($fired < $hook->{unexpected}, 'list_api_key_scopes_entry: PreUnexpected fired under throw false');
}

{
  my $seed = { entity => { 'list_api_key_scopes_entry' => { l1 => { id => 'l1' }, l2 => { id => 'l2' } } } };
  my $items = BluefinPayconexSDK->test($seed, undef)->ListApiKeyScopesEntry(undef)->list(undef, undef);
  # list resolves to one entity per record; data_get reads the record.
  is(scalar(@$items), 2, 'list_api_key_scopes_entry: list answers each seeded record');
  my $entities = grep {
    Scalar::Util::blessed($_) && $_->can('data_get') && Voxgig::Struct::ismap($_->data_get)
  } @$items;
  is($entities, 2, 'list_api_key_scopes_entry: each listed item is an entity carrying its record');
}

SKIP: {
  skip('feature not present in this SDK: validate', 1)
    unless BluefinPayconexConfig::shared_config()->{feature}{validate};
  my $client = BluefinPayconexSDK->test(undef, { feature => { validate => { active => 1 } } });
  my $err = eval { $client->ListApiKeyScopesEntry(undef)->list({ 'category' => 1 }, undef); undef } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'list_api_key_scopes_entry: an invalid request fails with validate_failed');
}

BASIC_FLOW: {
  my $setup = list_api_key_scopes_entry_basic_setup(undef);
  my $_live = $setup->{live} ? 1 : 0;
  # Per-op sdk-test-control.json skip.
  for my $_op (('list')) {
    my ($_should_skip, $_reason) = BluefinPayconexTestRunner::is_control_skipped(
      'entityOp', "list_api_key_scopes_entry." . $_op, $_live ? 'live' : 'unit');
    if ($_should_skip) {
      note($_reason || 'skipped via sdk-test-control.json');
      pass('list_api_key_scopes_entry: basic flow skipped via sdk-test-control.json');
      last BASIC_FLOW;
    }
  }
  my $client = $setup->{client};
  my %V;

  # Bootstrap entity data from existing test data.
  $V{list_api_key_scopes_entry_ref01_data_raw} = Voxgig::Struct::items(BluefinPayconexHelpers::to_map(
    BluefinPayconexHelpers::gpath($setup->{data}, 'existing.list_api_key_scopes_entry')));
  $V{list_api_key_scopes_entry_ref01_data} = undef;
  if (@{ $V{list_api_key_scopes_entry_ref01_data_raw} || [] }) {
    $V{list_api_key_scopes_entry_ref01_data} = BluefinPayconexHelpers::to_map($V{list_api_key_scopes_entry_ref01_data_raw}[0][1]);
  }

  # LIST
  $V{list_api_key_scopes_entry_ref01_ent} = $client->ListApiKeyScopesEntry(undef);
  $V{list_api_key_scopes_entry_ref01_match} = {};

  $V{list_api_key_scopes_entry_ref01_list_result} = $V{list_api_key_scopes_entry_ref01_ent}->list($V{list_api_key_scopes_entry_ref01_match}, undef);
  ok(Voxgig::Struct::islist($V{list_api_key_scopes_entry_ref01_list_result}), 'list_api_key_scopes_entry list: is array');

}

sub list_api_key_scopes_entry_basic_setup {
  my ($extra) = @_;
  BluefinPayconexTestRunner::load_env_local();

  my $entity_data_file = Cwd::abs_path(
    "$FindBin::Bin/../../.sdk/test/entity/list_api_key_scopes_entry/ListApiKeyScopesEntryTestData.json");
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
    ['list_api_key_scopes_entry01', 'list_api_key_scopes_entry02', 'list_api_key_scopes_entry03'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  my $entid_env_raw = $ENV{'BLUEFIN_PAYCONEX_TEST_LIST_API_KEY_SCOPES_ENTRY_ENTID'};
  my $idmap_overridden = (defined $entid_env_raw && $entid_env_raw =~ /^\s*\{/) ? 1 : 0;

  my $env = BluefinPayconexTestRunner::env_override({
    'BLUEFIN_PAYCONEX_TEST_LIST_API_KEY_SCOPES_ENTRY_ENTID' => $idmap,
    'BLUEFIN_PAYCONEX_TEST_LIVE' => 'FALSE',
    'BLUEFIN_PAYCONEX_TEST_EXPLAIN' => 'FALSE',
    'BLUEFIN_PAYCONEX_APIKEY' => '',
  });

  my $idmap_resolved = BluefinPayconexHelpers::to_map($env->{'BLUEFIN_PAYCONEX_TEST_LIST_API_KEY_SCOPES_ENTRY_ENTID'});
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
