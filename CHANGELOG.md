# Changelog

All notable changes to the generated BluefinPayconex SDK are documented here.
This project follows [Keep a Changelog](https://keepachangelog.com) and
[Semantic Versioning](https://semver.org).

## [Unreleased]

### Breaking

This regeneration is a breaking release for an integrator of the SDK
generated with `@voxgig/sdkgen` 4.34.

Sixteen of the API definition's 44 operations now belong to a different
entity or operation. Routes are under `/api/v4/accounts/{accountId}/`, except
`api-key-scopes`, which is `/api/v4/api-key-scopes`.

| Routes | 4.34 SDK | Regenerated SDK |
| --- | --- | --- |
| `payment-iframe`, `payment-iframe/{iframeId}` | `Iframe` (create, list, load, update), `PaymentIframe` (remove) | `Iframe`, all five operations |
| `payment-iframe/{iframeId}/instance/init`, `payment-iframe/{iframeId}/instance/{iframeInstanceId}` | `IFrameCreateInstance.create`, `IFrameInstance.load` | `IframeInstance`, create and load |
| `account-updater/{kind}/subscribe`, for `pan`, `payconex` and `shieldconex` | create on `AccountUpdaterSchedule` and `AccountUpdaterScheduleWithResult` | `Account.create`, with `$action` naming the kind: `account_updater_pan_subscribe`, `account_updater_payconex_subscribe` or `account_updater_shieldconex_subscribe` |
| `account-updater/subscriptions/{subscriptionId}` | `AccountUpdater.remove`, `AccountUpdaterSubscriptionWithResult` load and update | `Subscription` load, update and remove |
| `account-updater/subscriptions/{subscriptionId}/records/{recordId}` | `AccountUpdater.remove` | `Record.remove` |
| `3DS/{resourceId}/status` | `ThreeDSecureStatus.load` | `N3D.load` with `$action: 'status'` |
| `3DS/{resourceId}/browser-authenticate` | `ThreeDSecureAuth.create` | `ThreeDSecureBrowserAuthenticate.create` |
| `payments/init` | `Init.create` | `TransactionMeta.create` |
| `api-key-scopes` | `ListApiKeyScopesEntry.list` | `ApiKeyScope.list` |
| `applePay/enrollment`, GET | `ApplePayMerchantDetail.list` | `ApplePayMerchantDetail.load` |
| `account-updater/updates/{updateId}` | `AccountUpdaterUpdate.load` | `AccountUpdaterUpdate.list` |

The project's guide names `Iframe` and `IframeInstance`; the other rows take
the names `@voxgig/apidef` 8.37.1 derives. An operation that sends `PATCH` is
`update`.

- In every SDK but dart, haskell and lean, a client made without the
  credential both of the API's schemes need, `apikey` and `secret`, is
  refused at construction with the error code `auth_required`, because the
  project's model asks for it: `main: kit: config: auth: required: true` in
  `.sdk/model/project.aontu`. From `@voxgig/sdkgen` 4.63.0 the generator
  refuses such a client only where the project asks. A client built with
  `auth: null`, for endpoints that need no credential, and one in test mode
  still construct. The dart, haskell and lean SDKs do not refuse it: there
  a client made without the credential constructs
  (voxgig/sdkgen-langpack#61).
- HMAC is now the API's primary scheme. In every SDK but dart, haskell and
  lean, a client made with no `server`, or with `base` and no `server`,
  signs each request with HMAC, where it sent HTTP Basic before. To keep
  Basic, pass `auth: { scheme: 'basic' }`, or name the certification server
  with `server: 'cert'`.
- The dart, haskell and lean SDKs, from `@voxgig/sdkgen-langpack` 0.3.0,
  cannot sign, and the language pack's latest release, 0.8.0, has no signer
  either. A client of theirs now sends its `apikey` as a bearer credential,
  `Authorization: Bearer <apikey>`, where it sent HTTP Basic before, and a
  bearer credential is neither of the API's two schemes. To send Basic to
  the certification server, pass `auth: { basic: true, prefix: 'Basic' }`.
  These three SDKs still cannot reach production.
- The Go, Rust, Zig and C constructors return an error beside the client:
  in Go, `NewBluefinPayconexSDK(options)` returns
  `(*BluefinPayconexSDK, error)`.
- The C++ SDK is no longer header-only. `make lib` builds `libsdk.a`, and a
  program that includes `core/sdk.hpp` links it, as the C++ README shows.
- An `options.feature` entry naming a feature this SDK does not generate is
  refused with `feature_unknown`.
- The Ruby SDK declares its entity classes and typed models under the
  `BluefinPayconex` module.
- The `param` pipeline utility takes a parameter record (`ParamDef`) alone,
  so a custom `param` passed in `options.utility` receives the record, never
  a name.
- The explain record's fetch definition carries `bodySize` in place of the
  request body, which stays readable, masked, in `explain.spec.body`.

### Added

- Two servers, chosen by name with the `server` option: `prod`
  (`https://api.payconex.net/`, Production, the default) and `cert`
  (`https://api-cert.payconex.net`, Certification). A name the API does not
  declare is refused with `server_unknown`, and a `base` option still wins.
- The `params` client option holds defaults for the path and query
  parameters an operation declares, such as `params: { account_id }`. A value
  the call or the entity gives wins, and a default never enters a request
  body. `direct()` fills a path placeholder from it as well.
- A create or update body accepts each field under the API's name
  (`cardSettings`) or the canonical name (`card_setting`), and passes through
  a field the model does not declare.
- A create on a nested route takes its path parameter from the entity's
  match as well as from the data: `client.Iframe({ account_id }).create(data)`.
- The `debug` feature's `trace` option records a summary of each call's
  context, its spec and its fetch definition, cleaned like the rest of the
  entry.
- The `REFERENCE.md` of every SDK but dart, haskell and lean has a Client
  options table, with each option's type, default and meaning.
- PayConex's HMAC request signing, the scheme its production server
  requires and its API definition leaves out, is declared in the project's
  guide, and every SDK but dart, haskell and lean carries the `hmac`
  feature, on by default. A default client, and one made with
  `server: 'prod'`, signs every request with HMAC; one made with
  `server: 'cert'` sends HTTP Basic; `auth.scheme`, `'hmac'` or `'basic'`,
  overrides either way. With the feature switched off, a client whose
  scheme signs is refused at construction with `hmac_inactive`, outside
  test mode. In test mode, the `system.now` and `system.nonce` options fix
  the timestamp and the nonce, so a test can assert an exact signature.
  Each of these SDKs has the feature's own test suite.
- Every SDK but dart, haskell and lean builds a file source from bytes, a
  stream or a path: through the client's `binary` (`Binary` in Go), or
  through functions that take the client in C, C++, C#, Swift, OCaml,
  Elixir and Clojure. A stream or path source needs the `binary` feature,
  which this SDK does not generate, so building one is refused with
  `binary_feature_inactive`.
  No released version has this builder. `main` carried an earlier form of
  it from 2026-12-05, generated by `@voxgig/sdkgen` 4.61.0, that built from
  bytes alone, and code written against that form needs these changes. In
  Java and Kotlin the builder's type is `BinarySources`, where it was a
  `Binary` class, now gone. In PHP `binary()` returns a
  `BluefinPayconexBinaryMaker` made for the client, where it returned a
  `BluefinPayconexBinary`, and in Ruby `binary` returns one too, where it
  returned the `BluefinPayconexBinary` module. In Python `binary` is an
  attribute of each client, where it was one of the class, and the module
  that defines it is `bluefinpayconex_sdk.core.binary_source`, where it was
  `bluefinpayconex_sdk.core.binary`. The Scala client had no builder. The
  `bytes` method takes what it took.
- The core of every SDK but dart, haskell and lean carries the `binary`
  feature's transfer runtime: a request control's `progress` callback, a
  response's body `stream`, and an error's `resume` token and `timeout`
  limit, each in the SDK's own form. This API declares no binary slot.
- The `test` feature takes a `binary` option, the bytes its mock holds for
  each entity, record and slot, and every SDK's README lists it among the
  test options.
- Each SDK but dart, haskell and lean has a test that builds a client
  without the credential, outside test mode, and requires the refusal. It
  skips where the first declared scheme signs, as HMAC does here, printing
  `keyless: skipped, the first scheme signs, which the hmac feature does`.
- Each SDK's config carries a `credential` entry on every operation point:
  what the API's definition says of whether the operation needs the
  credential. It reads `unspecified` on all 44, because the definition is
  read by `@voxgig/apidef` 8.37.1, which does not record it. No runtime
  reads the entry.
- Each SDK's config but dart's and lean's carries `needs`, the names of the
  options that set the credential: `apikey` and `secret`. The auth step
  reads it in every SDK but dart, haskell and lean.
- Each SDK but dart, haskell and lean has a test that answers a client
  `401` from a stub of its own and checks the error's message, for a client
  with auth switched off and for one made with the credential. It skips
  here as the keyless test does.

### Changed

- Regenerated on `@voxgig/sdkgen` 4.66.0, from 4.34.7, with
  `@voxgig/apidef` 8.37.1, `@voxgig/docgen` 0.30.11 and `@voxgig/model`
  12.0.3. The copies of the generator's templates and components in `.sdk/`
  moved to 4.61.0, to 4.63.1, to 4.64.0, to 4.65.0 and then to 4.66.0 with
  `voxgig-sdkgen package update`, and the shared test corpus was refreshed
  at 4.61.0.
- The dart, haskell and lean SDKs come from `@voxgig/sdkgen-langpack`, now
  0.3.0, from 0.0.14, and held there. They take the renamed entities and
  moved operations, but not the generator's other changes listed here yet.
- The TS and JS SDKs no longer use `pino` or `pino-pretty`. The `log` feature
  writes through the `logger` option, else one JSON line per record to
  standard output.
- The C++ pipeline utilities are one file each under `cpp/utility/`, each
  file named after the TS SDK's utility in snake case, and the functions
  carry the TS SDK's names: `cleanAdd` and `cleanAddSensitive` were
  `cleanAddCfg` and `cleanAddSensitiveCfg`. `utility/pipeline.hpp` still
  includes them all. The Kotlin utilities are split the same way.
- Every SDK but dart, haskell and lean names the parameter record,
  `ParamDef` or its language's form, and its pipeline utilities carry typed
  signatures in the language's own form.
- The Error handling and Entity state sections of each README are written
  in that SDK's own language.
- The how-to guides in the README of the C, Clojure, C#, Elixir, Go, Java,
  Kotlin, Lua, OCaml, Perl, PHP, Python, Ruby, Rust, Scala, Swift and Zig
  SDKs set `apikey` and `secret`, read from the environment, on each client
  they build outside test mode, as the quick starts do. The SDK refuses a
  client made without them.
- The README example tests of the Go, Lua, Perl, PHP, Python, Ruby and TS
  SDKs build each client an example constructs as the example wrote it,
  outside test mode, and then run its calls on a seeded test client as
  before. An example the SDK would refuse now fails its test.
- In every SDK but dart, haskell and lean, the message of the
  `request_status` error for a `401` or `403` gains an ending where the
  client was made with auth switched off, by `auth: null` or, in Lua,
  `auth = false`. The message then reads
  `request: 401: Unauthorized: auth is switched off for this client`.
  The error's code and its status are as they were, and no request is
  added, retried or altered. A client made with `apikey` and `secret` gets
  the message it had, and a client made without one of them is still
  refused before any request. No README describes the ending: the
  generator leaves that paragraph out where the primary scheme signs.
- The Swift SDK's transport and its transfer and result utilities take the
  generator's resumable file transfer runtime. Its public declarations
  only gain, among them the error type's `resume` member, and its
  `REFERENCE.md` says of each entity factory that its result is typed as
  the base class.
- The Python SDK sends with the standard library and no longer depends on
  `requests`.
- An entity's `data()`, given a record that holds a binary source anywhere,
  refuses it with `binary_source_refused` and keeps the record it had, in
  every SDK but C, C++, OCaml, Rust, Zig, dart, haskell and lean. Go's
  `Data()` panics with that error. A source in an operation's data was
  already refused when the request was made.
- The `retry` feature sends a request whose body is a stream again only
  where the method may be repeated and the stream can be reopened. Where the
  method may not be repeated it returns the failure, and where the stream
  cannot be read again it fails with `binary_source_spent`.
  The `timeout` feature leaves a file transfer to the transfer's own connect
  and idle limits.
- The Rust SDK depends on `ureq` 2 without its default features, with
  `tls` alone, and on `ring` 0.17. Without ureq's `gzip` feature a request
  no longer sends `Accept-Encoding: gzip`, and the SDK reads a gzip or
  deflate response itself.
- The Perl and PHP SDKs' copies of the struct library take upstream fixes.
  In Perl a blessed object reads as an instance, and `jsonify` and
  `stringify` return their failure markers for a structure that contains
  itself. In PHP `setprop` no longer writes into the shared placeholder
  that stands for an absent value.
- The Zig SDK's source is laid out as `zig fmt` writes it.
- The OCaml SDK's `.gitignore` names the test programs its Makefile links,
  `run_concurrency_test` among them.
- The Clojure entity namespaces exclude `send` from `clojure.core`, as well
  as `load`, `list`, `remove` and `update`.

## [0.0.1]

- Initial generated release of the BluefinPayconex SDK (TypeScript, Python, PHP, Go,
  Ruby, and Lua, plus CLI and MCP surfaces), generated from the upstream
  OpenAPI specification by @voxgig/sdkgen.
