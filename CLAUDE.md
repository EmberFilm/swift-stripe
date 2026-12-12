# CLAUDE.md

Guidance for Claude Code when working in this repository.

## Overview

`swift-stripe` is a Stripe REST API client for server-side Swift. One product
(`Stripe`) containing the models, request types and one client per resource — all three
generated from Stripe's OpenAPI specification and checked against it in CI — plus a
hand-written request engine, webhook verification and shared types. Swift 6.3 toolchain,
language mode 6, macOS 26+ / Linux.

## Commands

```bash
swift build                          # build the library
swift build --build-tests            # build library + tests (fastest full check)
swift test                           # run everything (249 tests, 15 suites)
swift test --filter "Stripe webhook signatures"   # one suite, by its @Suite name
swift format lint --strict --recursive Sources Tests   # what the soundness job runs
swift format format --in-place --recursive Sources Tests
```

Tests are hermetic: no network, no Stripe credentials.

CI mirrors the swift-server projects (`.github/workflows/`): `pull_request.yml` runs the
swiftlang **soundness** workflow (license headers, `swift format lint --strict`, unacceptable
language, yamllint, flake8 on `Scripts/`, DocC), the swift-nio **unit tests** (Linux 6.3 and
nightlies with `-require-explicit-sendable`), **static Linux SDK** and **release builds**
reusable workflows, and Vapor's **foundation-linking** check. `main.yml` runs unit tests,
release builds and foundation linking on every push and twice a day. The spec gates —
`Scripts/model-drift.py` and both generators' `--check` — are run locally before committing;
they are not a CI job.
`pull_request_label.yml` requires one semver label per PR, and `auto-release.yml` (Mondays, or
on dispatch) cuts the next release from the labels of PRs merged since the last tag — so changes
land through labelled PRs, not direct pushes; a first or major release is tagged by hand.

Every Swift file starts with the Apache-2.0 header in `.license_header_template` and nothing
else above its imports; the generators emit it, and the soundness job rejects a file without it. `.swift-format` is
swift-temporal-sdk's; the generators run `swift format` on what they write, so generated and
hand-written code are held to the same rules and `--check` compares formatted output.

## Architecture

A request flows:

```
StripeClient          value type, holds one client per resource
  → CustomersClient   (Clients/) typed methods, path strings, nothing else
    → StripeAPI       (Core/) build → sign → send → retry → decode
      → StripeFormEncoder   Encodable to Stripe's bracketed form encoding
      → AsyncHTTPClient     used directly; there is no transport protocol
      → JSONDecoder         .convertFromSnakeCase, .secondsSince1970
```

```
Sources/
├── StripeModels/
│   ├── Shared/        the Stripe namespace, Expandable, Boxed, Clearable,
│   │                  Page/SearchPage/RangeQuery, Upload, Error, Interval      hand-written
│   └── Models/        one file per resource in a namespace tree                generated (+ retained hand types)
├── StripeCore/        StripeClient, StripeAPI, StripeConfiguration (+ConfigReader),
│                      StripeClientError, StripeFormEncoder                     hand-written
├── StripeWebhooks/    StripeWebhook signature verification                     hand-written
├── Stripe<Feature>/   one module per namespace: StripeBilling, StripeTax, …
│   ├── Requests/      <Resource>+Requests.swift per resource                   generated (StripeWebElements is hand)
│   └── Clients/       <Resources>Client.swift per resource                     generated
└── Stripe/            the umbrella: re-exports every module (Exports.swift, hand-written)
                       and hosts StripeClient+Resources.swift                   generated
```

The split exists for compile memory: Stripe's object graph is cyclic across products, so the
models stay in one module, while requests and clients are cycle-free. Only the `Stripe` product
is public. A resource's module is its namespace's (`Billing.Invoice` → `StripeBilling`), with the
exceptions listed under "Modules" in `generate-requests.py`; generated imports are read from
`Package.swift`, so dependencies between modules are stated there and nowhere else. A resource in
a new namespace needs a target in `Package.swift` and a line in `Exports.swift`.

Nothing in a generated file marks it as generated; `Scripts/generated-files.txt`, written by the
generators, is what the tooling keys on. Everything else is hand-written.

Key invariants:

- **`StripeAPI` does not own its `HTTPClient`.** It defaults to
  `HTTPClient.shared` and never shuts one down. Keep it that way; lifetime is
  the caller's.
- **`makeRequest` and `decode` are pure and internal.** They exist so
  request-building and every status-code path are testable without I/O. Don't
  fold them back into `perform`.
- **Everything is `Sendable`** and builds under strict concurrency. No
  `@unchecked`.

## Conventions

### Coding keys and the decoder

Models declare plain camelCase properties and rely on
`JSONDecoder.KeyDecodingStrategy.convertFromSnakeCase`; the form encoder snake-cases keys on
the way out. **Do not declare `CodingKeys` that merely restate the property names**, with or
without snake_case raw values — Swift synthesizes them, and the redundant enums were removed
throughout. A `CodingKeys` enum belongs only where it does work: a custom `init(from:)` that
decodes keys which are not stored properties (a union's payloads, `Event.Object`'s `object`),
or a key whose wire name is not the snake_case of its property.

The encode side mirrors this: `StripeFormEncoder` snake-cases keys itself, so
request payloads follow the same rule.

If a field decodes to `nil` unexpectedly, check the property spelling against
Stripe's wire name — three such defects were inherited from the vendored sources
and corrected (see the Wire format section of README.md).

### File naming

Model and request files are named after the namespace path of their principal
type: `Stripe.Billing.Subscription.swift`,
`Stripe.Customers.API.swift`. Follow that when adding files under `Models/` or
`Requests/`.

### Imports

Every file opens with the conditional Foundation import:

```swift
#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif
```

### Identifiers

Resource IDs are `String` typealiases (`Stripe.Customers.Customer.ID`). Don't
reintroduce wrapper types.

### Adding a resource client

1. Add `Sources/Stripe<Feature>/Clients/<Resource>Client.swift` with a
   `public protocol <Resource>API: Sendable` and a `struct <Resource>Client`
   holding a `StripeAPI`.
2. Wire it into `StripeClient`: a `public let` property plus a line in `init`.
3. Reuse the modelled request/response types from `Requests/`; add them there if
   the endpoint isn't covered yet.
4. Use `api.send(_:_:body:)` for writes and `api.list(_:parameters:)` for list
   endpoints — Stripe wants list filters in the query string, not the body.
5. Give each write an `idempotencyKey: String?` parameter, forward it to
   `api.send`, and add the unkeyed overload to the protocol extension at the
   foot of the file.

The protocol is the mocking seam. There is no transport abstraction to stub.

### Tests

swift-testing (`@Suite` / `@Test` / `#expect` / `#require`), not XCTest.
`@testable import Stripe`.

`Tests/StripeTests/TestHTTPServer.swift` is a local NIO server that records
requests and replays scripted responses; `IntegrationTests.withServer` wires a
client to it. Use it when the assertion is about bytes on the wire. For pure
logic, call `StripeAPI.makeRequest` / `StripeAPI.decode` directly.

Retry tests really sleep through the backoff — keep `maxRetries: 0` in tests
that aren't about retrying.

## Portability

Every file imports `FoundationEssentials` when it is available and `Foundation`
otherwise. **FoundationEssentials is a strict subset**, and a consumer
cross-compiling with the static Linux SDK gets it — so anything Foundation-only
compiles on macOS and fails there. Already hit once each:

- no `CharacterSet` (percent-encoding and validation are written over UTF-8
  bytes / `Character` instead);
- `pow` resolves to the `Decimal` overload, which `Duration.seconds` rejects;
- `ByteBuffer(data:)` needs `NIOFoundationCompat`; `ByteBuffer(bytes:)` is
  NIOCore and takes `Data` directly. Prefer it.

CI runs Vapor's `check-foundation-linking` workflow, which builds a Linux executable against
the library and fails if Foundation, FoundationInternationalization or ICU get linked.
Two things keep it green: no `CharacterSet` (it lives in Foundation proper — trim with the
standard library), and the swift-configuration dependency declared with `traits: []`, because
its default `JSON` trait pulls `JSONSerialization`. To attribute a future failure, build with
the static SDK and count module-mangled symbols per target:
`nm -u .build/aarch64-swift-linux-musl/debug/<Module>.build/*.o | grep -c '\$s10Foundation'`
(`$s20FoundationEssentials` is fine; `$s29FoundationInternationalization` is ICU). The
static-SDK build itself is not a CI job any more; before a release that touches decoding of
large types, build locally with `swift build --swift-sdk aarch64-swift-linux-musl`.

### Stack frames

`Stripe.Events.Event.Object` is an `indirect` enum whose decode is split across small
`@inline(never)` `decodeGroupN` helpers. At `2026-11-18.endive` (Swift 6.4, aarch64-musl release)
the full fixtures of the ten payloads measured, the largest among them, decode within 96 KiB;
`invoice` and `setup_intent` overflow 64 KiB. The margin is real but not generous; re-measure if
a payload type grows.

A direct enum with 54 large payloads made the compiler reserve one frame sized for all of
them: `init(from:)` was 47 KB in release (311 KB in debug) and `==` was 473 KB. musl gives a
pthread a **128 KiB** stack and NIO runs channel handlers on those threads, so a
statically-linked Linux build segfaulted — exit 139, no Swift error — on any webhook event
carrying a `data.object`. glibc and Darwin give 8 MiB and never showed it, tests included.

Measured on aarch64-musl release, decoding one event on a thread of the given stack size:

| | 128 KiB | 64 KiB |
|---|---|---|
| neither | segfault | segfault |
| **`indirect` only** | **ok** | segfault |
| split only | segfault | segfault |
| both | ok | ok |

**`indirect` is the fix**; the split on its own does nothing. The split is kept because
`indirect` alone clears 128 KiB with no headroom, and the real call chain sits deeper than a
bare decode — Hummingbird and NIO frames are already on the stack under it.

To re-measure, build a small executable that decodes an event on a `Thread` with an explicit
`stackSize` and run it on the target. Per-symbol frames come from disassembling the release
build and summing `sub sp, sp, #N` (including `, lsl #12`).

`encode(to:)` is still ~41 KB — fine for the encode path, which nothing hot uses, but do not
let the decode path regress to match it.

## Behaviour worth knowing before changing it

- **Retries**: `429` and `5xx` except `501`, exponential backoff (0.5s, 1s, 2s,
  … capped at 8s), `maxRetries` attempts *after* the first — but only for
  requests `StripeAPI.isSafeToRetry` accepts: reads, and writes carrying an
  `Idempotency-Key`. An unkeyed write is never retried; don't loosen that
  without a reason, it is what stops a retried `POST` creating a second charge.
- **Idempotency keys** are an optional trailing `idempotencyKey: String?` on
  every write. It is a *protocol requirement*; the previous unkeyed arity lives
  on as a protocol extension that passes `nil`. Conforming doubles implement the
  keyed form.
- **`timeout` is per attempt**, not per call.
- **Webhooks verify against raw bytes.** Never decode-and-re-encode a payload
  before verification. Signature comparison is constant-time; multiple `v1`
  signatures are accepted for secret rotation.
- **Event decoding is strict about the envelope and lenient about novelty.** `Event`'s
  required fields (`api_version`, `created`, `data`, `livemode`, `pending_webhooks`) are
  non-optional and a malformed object throws — never wrap `data` in `try?` again: that turned
  a model bug into `data == nil`, a 200 response, and an event Stripe never redelivered. Only
  an unknown type (`type == nil`, `rawType`) or object (`.unknown(type:)`) is tolerated. The
  payload's shape follows the webhook endpoint's API version, not the request header.
- **Configuration is taken as given** — no range checking, and an unconvertible
  value falls back to the default rather than throwing. This is deliberate
  (commit `deb8c27`); don't add validation back without asking.
- **Config keys are read unscoped** (`secretKey`, not `stripe.secretKey`) so the
  caller chooses the namespace. Don't scope inside the library.

## Generated models

Every root resource in Stripe's OpenAPI spec is generated (148 at `2026-11-18.endive`; the `deleted_*`
shapes are `DeletedObject`, not resources of their own); do not edit the
files under `Sources/StripeModels/Models/` by hand — regenerate them. Generated files sit
beside the hand-written ones, in a folder tree that mirrors the type's namespace:
`Models/Customers/Customer.swift`, `Models/Billing/Customer/Portal/Portal.Session.swift`,
`StripeCustomers/Requests/Customer+Requests.swift`, `StripeCustomers/Clients/CustomersClient.swift`. The file stem is
the type's leaf name, lengthened by parent components only while it would clash — SwiftPM
requires unique basenames across a target, folders notwithstanding — so `Checkout.Session.swift`
but `Customer.swift` (`layout()` in the generator; `model_file()` spells it). A retained hand
file shares the stem: `Checkout/Checkout.Session+Retained.swift`. What marks a file as generated is its
entry in `Scripts/generated-files.txt`, which the generators rewrite on every run; cleanup,
`--check`, the cutover sweep and namespace detection all key on it:

```bash
curl -sSLO https://raw.githubusercontent.com/stripe/openapi/<pinned commit>/openapi/spec3.sdk.json
Scripts/generate-models.py spec3.sdk.json          # all generated resources
Scripts/generate-models.py spec3.sdk.json --only price --keep   # one, leaving the rest
```

Each resource's former hand file survives as `*.Retained.swift`, holding only the nested types
the request layer still names and the generator spells differently (`Price.Tier`,
`Subscription.PaymentBehavior`, `Session.PaymentMethod.Options`). A nested type that exists in
both is the generated one; the retained file must not redeclare it.

To cut a further resource over: add it to `RESOURCES` and `RESOURCE_TYPES`, generate it with
`--only … --keep`, run `Scripts/cutover.py <hand file> <struct> <namespace> <generated file>`,
then `Scripts/cutover.py --sweep <namespace> <generated file>` for sibling files that extend a
nested type the generator now declares, and fix the request layer's references the compiler
reports. `Scripts/batch-cutover.py spec --max-refs N` does all of that for every hand resource
the request layer references at most N times. The collision set is computed, not listed.

Unions are generated too, in three shapes:

- A required `type` string beside object-valued properties named after its values
  (`payment_method_details`, `payment_method`, `next_action`, `refund.destination_details`, 22
  shapes in all) becomes a struct whose `details` is an `indirect enum Details` with one case per
  payload, `unknown(type:)` for a type the package does not model, and an accessor per case
  (`charge.paymentMethodDetails?.details.card?.brand`). The struct's `type` stays as it was; the
  `Details` enum decodes from the struct's own container, so its coding keys are `fileprivate`.
  An expandable-id payload keeps its `Expandable` wrapper so an expanded object is not lost.
- An `anyOf` of resources told apart by `object` (`payment_source`, `external_account`,
  `balance_transaction_source`, `deleted_external_account` — `UNION_RESOURCES`) is an
  `indirect enum` under `Stripe` with `unknown(object:)`; a property whose alternatives are a
  subset of one of them is typed as that union.
- `Event.Object` and `Event.Type` are emitted from the spec's 275 `x-stripeEvent` schemas: one
  `Object` case per resource any event carries, decoded by `object` in `@inline(never)` groups
  of eight (the musl stack rule), and one `Type` case per event. `Event` itself stays
  hand-written: strict about the envelope and the object (a malformed payload throws so the
  endpoint answers 5xx and Stripe redelivers), lenient only about novelty (`type` nil with
  `rawType`, `Object.unknown`). `previousAttributes` is `[String: Stripe.JSONValue]`.

`Scripts/model-drift.py` counts a `Details` case as the property it replaced.

The generator also emits `Stripe.generatedAPIVersion` (the spec's version), which
`StripeConfiguration` sends as `Stripe-Version` by default — the models only match that
version. Bumping the pinned spec therefore changes what every request asks for; that is the
point, and the drift and fixture gates are what make it safe.

## Generated requests

Every API operation's request type is generated too, by `Scripts/generate-requests.py`, into
each feature module's `Requests/`. Operations live under the resource's Swift type, named by
the spec's `x-stripeOperations`: `Stripe.Customers.Customer.Create.Request`,
`Stripe.Checkout.Session.Create.Request`, `Stripe.Billing.Invoice.FinalizeInvoice.Request`.
Path parameters are not in the request — they are the client method's arguments. Each
operation also has a `Response` typealias: the resource, `DeletedObject<Resource>`, or
`Stripe.Page<Resource>` / `Stripe.SearchPage<Resource>` for list and search endpoints.

An operation on a child collection is named on its owner the way Stripe's own SDKs name it:
`Customer.CreateTaxId`, `Customer.ListBalanceTransactions`, `Account.RetrieveCapability`.
A resource with the same operation on two paths keeps the parameterised one and names the
account-level one `RetrieveCurrent` (`/v1/account`).

Parameter rules that are not obvious from the types: `integer | "now"`-style unions become a
nested enum with `.value(_:)` and the keyword cases; `created`-style filters are
`Stripe.RangeQuery` (`.exactly(_:)` or `.range(gt:gte:lt:lte:)`); a parameter Stripe clears
with an empty string is `Stripe.Clearable<T>` (`.clear`, or a literal / `.value(_:)` to set —
a plain `String` needs no wrapper, and a keyword union gets a `.clear` case instead); an
object-or-ID parameter is the ID; a `number` is `Decimal`, which `StripeFormEncoder` renders
as decimal text. The timezone list on report runs is a `String`, not a 600-case enum.

There is no hand-written request layer left except the `StripeWebElements` module, which describes
Stripe.js element options rather than an API surface.

## Generated clients

The same generator emits one client per resource into the feature module's `Clients/`:
a `<Resources>API` protocol (so tests can substitute a double) and a `<Resources>Client`
struct over the shared `StripeAPI`, reachable from `StripeClient` as a computed property —
`stripe.customers`, `stripe.checkoutSessions`, `stripe.billingPortalSessions`, `stripe.balance`.
Method names come from `x-stripeOperations` (`create`, `retrieve`, `listTaxIds`,
`finalizeInvoice`); path parameters are arguments — `id:` when there is one,
`(customer:id:)` when nested; a write takes `idempotencyKey:` with a no-key convenience, and an
operation whose request has no required parameter has a request-less convenience
(`stripe.balance.retrieve()`, `stripe.checkoutSessions.expire(id:)`). The file upload takes
`file: Stripe.Upload` and posts multipart to `StripeConfiguration.filesBaseURL`; the quote PDF
returns `Data` from the same host. The one operation not on any client lists a payment
intent's amount-details line items, whose element is an inline type.

The client name is the resource name pluralised (`CheckoutSessions`, `TaxIds`); a resource with
neither `create` nor `list` nor a path parameter stays singular (`Balance`, `TaxSettings`).
`StripeClient` itself is hand-written and holds only the `api`; `portalSessions` is a deprecated
alias of `billingPortalSessions`, kept in the hand-written `StripeClient+Deprecated.swift`.

Rules the generator enforces, and why:

- `format: currency` is `Stripe.Currency`; callers rely on the enum.
- A `$ref` with a `type: string` alternative is `@Expandable`; Stripe's `x-expandableFields`
  lists every object-valued property, so membership alone is not the signal.
- A full resource embedded in another is `@Boxed` — `PaymentIntent → ApiErrors → PaymentIntent`
  is a cycle a struct cannot contain.
- A root resource always gets `typealias ID`, but `id` is optional where the spec says so; an
  upcoming-invoice preview has none.
- Mapped hand types are named as they resolve from inside `Stripe`; there is no
  module-qualified spelling, because inside the module the root enum shadows the module name.
  A nested namespace that shadows a top-level name (`Stripe.Customers.CashBalance`) is handled
  by mapping to a type that lives under the enum.
- `event` is retained by hand; see README.

`Tests/StripeTests/FixtureDecodingTests.swift` decodes every generated resource from a fixture
with every spec field populated (`Scripts/spec-fixture.py`). A hand type the generated ones
reference that rejects a spec-valid value fails there — regenerate the enum's cases from the
spec rather than adding the one value that failed.

## Measuring model drift

The models are a vendored snapshot, not a mirror. `Scripts/model-drift.py` compares them against
Stripe's OpenAPI spec and prints, per resource, how many fields are missing (dropped on decode)
and how many are stale (always nil):

```bash
curl -sSLO https://raw.githubusercontent.com/stripe/openapi/<pinned commit>/openapi/spec3.sdk.json
Scripts/model-drift.py spec3.sdk.json
```

Use `spec3.sdk.json`, not `spec3.json`: it carries `x-expandableFields` (which `@ExpandableOf`
encodes by hand), `x-stripeResource`/`x-stripeOperations`, and expresses union fields such as
`charge.payment_method_details` as `anyOf`.

Run it before adding a field by hand — the answer is often that several neighbouring fields are
missing too.

There is no CI pin: the version the models were generated from is `Stripe.generatedAPIVersion`,
and the drift, `--check` and fixture gates are run locally before committing. To take a newer
spec: download the current `spec3.sdk.json`, add any resource `generate-models.py --check`
reports as missing from `RESOURCES`/`RESOURCE_TYPES`, run both generators and
`Scripts/spec-fixture.py`, model or acknowledge every gap the drift tool reports, update the
README's version badge and intro, and land all of that in one change. Adding a field by hand is
not done until it is decoded in `Tests/StripeTests/AddedFieldDecodingTests.swift` — see the
blind spot noted in the script.

## Documentation

CONTRIBUTING.md is for someone sending a change: bug-report shape, the checks to run before
a pull request, the generated-sources rule and the label-driven release process. README.md is
written for someone adopting the package, in the style of the swift-server
libraries: what it is, how to add it, how to use each part, how it is built, license.
Keep it that way — usage and guarantees, not history or internals; internals belong here.
Its code snippets are **not** compile-checked by the test suite — when changing public API,
update the README by hand and verify the snippets still type-check (the client method
shapes and request spellings in particular). The README shows the API version the models
were generated from (badge and intro); CI checks it matches `Stripe.generatedAPIVersion`, so
bumping the spec pin means updating the README too. swift-configuration support is stated in
one sentence there — no key table or examples, by request.

## Attribution

Model types derive from swift-stripe-standard (Apache 2.0) and, before it,
stripe-kit (MIT). Keep `NOTICE` accurate when vendored sources change; it is
part of the Apache 2.0 obligations.
