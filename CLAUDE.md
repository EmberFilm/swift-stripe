# CLAUDE.md

Guidance for Claude Code when working in this repository.

## Overview

`swift-stripe` is a Stripe REST API client for server-side Swift: a library product per part of
the API (`StripeCheckout`, `StripeBilling`, …) and `Stripe` for all of them. The models, request
types and one client per resource are generated from Stripe's OpenAPI specification; the request
engine, webhook verification and shared types are hand-written. Swift 6.3 toolchain,
language mode 6, macOS 26+ / Linux.

## Commands

```bash
swift build                          # build the library
swift build --build-tests            # build library + tests (fastest full check)
swift test                           # run everything (261 tests, 16 suites)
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
├── StripeCore/
│   ├── Core/          StripeClient, StripeAPI, StripeConfiguration (+ConfigReader),
│   │                  StripeClientError, StripeFormEncoder                     hand-written
│   ├── Shared/        the Stripe namespace, Resource, Expandable, Boxed, Clearable,
│   │                  Page/SearchPage/RangeQuery, Upload, Error, Interval      hand-written
│   └── Models/        Ref.swift, APIVersion.swift, Shared.swift                generated; Address, Currency,
│                      ShippingLabel and DeletedObject are                      hand-written
├── Stripe<Area>/      one module, and one library product, per part of the API
│   ├── Models/        <Resource>.swift, Shared.swift, Namespaces.swift         generated
│   ├── Requests/      <Resource>+Requests.swift per resource                   generated
│   └── Clients/       <Resources>Client.swift, StripeClient+<Area>.swift       generated
├── StripeWebhooks/    an area module too, plus Event.swift and Webhooks/       hand-written
├── StripeWebElements/ Stripe.js element options                                hand-written
└── Stripe/            Exports.swift: re-exports every module                   hand-written
```

### Modules

An application depends on the areas it uses and compiles nothing else, which is the point: keep
it true. `Package.swift` states each module's dependencies, and a module depends on another only
where its own types or responses need that module's types (`Customer.ListPaymentMethods` returns
payment methods, so `StripeCustomers` depends on `StripePaymentMethods`). The generators read the
manifest to decide what a file imports and what it can name.

Stripe's resources refer to each other in circles, which SwiftPM targets cannot, so a reference
that leaves a module's dependencies goes through a placeholder:

- `Stripe.Ref` (generated, in `StripeCore`) declares an empty enum per resource. The module that
  models the resource conforms it to `Stripe.ResourceReference`, naming the model. The generator
  puts that conformance in the model's own file, so a linker that keeps one keeps the other.
- `@Expandable<Stripe.Ref.Customer>` is used for **every** expandable resource, even one in the
  same module, so moving a resource between modules does not change how the property reads.
- `Stripe.Resource<Stripe.Ref.Account>` stands for a resource embedded by value that the module
  cannot see. `@dynamicMemberLookup` makes both read as the model; `.value` is the model.
- Decoding looks the conformance up at run time (`as? any ResourceReference.Type`), so the model
  decodes with the response and a malformed one throws there. With no conformance in the program
  the JSON is kept as sent.

`MODULE_BY_NAMESPACE`, `MODULE_BY_PREFIX` and `MODULE_BY_RESOURCE` in `generate-models.py` place
a resource; a type several resources share goes to the deepest module all of them can see, and to
`StripeCore` only when there is no other. A new module needs a target and a product in
`Package.swift`, a line in `Exports.swift`, a row in the README's table, and an entry in
`.spi.yml`. Swift tests run in one process with every module linked, so a test of the unlinked
case needs a placeholder of its own (`ExpandableTests.Unmodelled`).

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
decodes keys which are not stored properties (a union's payloads, a resource union's `object`),
or a key whose wire name is not the snake_case of its property.

The encode side mirrors this: `StripeFormEncoder` snake-cases keys itself, so
request payloads follow the same rule.

If a field decodes to `nil` unexpectedly, check the property spelling against
Stripe's wire name — three such defects were inherited from the vendored sources
and corrected (see the Wire format section of README.md).

### File naming

Model and request files are named after their principal type, in folders that follow its
namespace: see "Generated models".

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

### No compatibility layers

The package is pre-1.0. When a name or a shape changes, change it: no deprecated aliases, no hand
copies of what the generator now produces, no allowances for what an older version sent.

### Tests

swift-testing (`@Suite` / `@Test` / `#expect` / `#require`), not XCTest.
`@testable import Stripe`.

`Tests/StripeTests/TestHTTPServer.swift` is a local NIO server that records
requests and replays scripted responses; `IntegrationTests.withServer` wires a
client to it. Use it when the assertion is about bytes on the wire. For pure
logic, call `StripeAPI.makeRequest` / `StripeAPI.decode` directly.

The suite runs on Linux in CI, where a test file importing `FoundationEssentials` has no `Bundle`
or `JSONSerialization`; `FixtureDecodingTests` is the one that imports `Foundation`.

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

musl gives a pthread a **128 KiB** stack, and NIO runs channel handlers on those threads; glibc and
Darwin give 8 MiB, so an overflow there never shows in the tests. It is exit 139 with no Swift
error, on a webhook whose payload is large.

An event's object is an existential, decoded behind a runtime lookup, so no frame is sized for
more than one resource. (It was an enum of 54 large payloads once, and `init(from:)` reserved a
frame for all of them.) Measured at `2026-11-18.endive` with Swift 6.4 on aarch64-musl release, the
full fixtures of the ten payloads tried, the largest among them, decode on a 48 KiB stack. Keep any
enum over whole resources `indirect`, and re-measure if a decode path gains one.

To re-measure, build a small executable that decodes an event on a `Thread` with an explicit
`stackSize` and run it on the target. Per-symbol frames come from disassembling the release
build and summing `sub sp, sp, #N` (including `, lsl #12`).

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
  an unknown type (`type == nil`, `rawType`) or object (`Event.UnknownObject`) is tolerated. The
  payload's shape follows the webhook endpoint's API version, not the request header.
- **Configuration is taken as given** — no range checking, and an unconvertible
  value falls back to the default rather than throwing. This is deliberate
  (commit `deb8c27`); don't add validation back without asking.
- **Config keys are read unscoped** (`secretKey`, not `stripe.secretKey`) so the
  caller chooses the namespace. Don't scope inside the library.

## Generated models

Every root resource in Stripe's OpenAPI spec is generated (148 at `2026-11-18.endive`; the `deleted_*`
shapes are `DeletedObject`, not resources of their own); do not edit the
files listed in `Scripts/generated-files.txt` by hand — regenerate them. Generated files sit
beside the hand-written ones, in a folder tree that mirrors the type's namespace less the part
its module is named for: `StripeBilling/Models/Customer/Portal/Portal.Session.swift`,
`StripePayments/Models/Charges/Charge.swift`,
`StripeCustomers/Requests/Customer+Requests.swift`, `StripeCustomers/Clients/CustomersClient.swift`. The file stem is
the type's leaf name, lengthened by parent components only while it would clash — SwiftPM
requires unique basenames across a target, folders notwithstanding — so `Checkout.Session.swift`
but `Customer.swift` (`layout()` in the generator; `model_file()` spells it).
What marks a file as generated is its
entry in `Scripts/generated-files.txt`, which the generators rewrite on every run; cleanup,
`--check` and namespace detection all key on it:

```bash
curl -sSLO https://raw.githubusercontent.com/stripe/openapi/<pinned commit>/openapi/spec3.sdk.json
Scripts/generate-models.py spec3.sdk.json          # all generated resources
Scripts/generate-models.py spec3.sdk.json --only price --keep   # one, leaving the rest
```

Only `Event`, `Address`, `ShippingLabel`, `Currency` and `DeletedObject` are modelled by hand. To add
a resource, give it a place under `Stripe` in `RESOURCES`; its module follows from its namespace.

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
- `Event.Type` is emitted from the spec's 275 `x-stripeEvent` schemas, a case per event, and
  `Stripe.Ref.named(_:)` maps every `object` value an event can carry to its placeholder.
  `Event` itself stays hand-written: its object is any model, which the caller casts
  (`case let session as Stripe.Checkout.Session`). It is strict about the envelope and the object
  (a malformed payload throws so the endpoint answers 5xx and Stripe redelivers), lenient only
  about novelty (`type` nil with `rawType`, `Event.UnknownObject`). `previousAttributes` is
  `[String: Stripe.JSONValue]`. `application` and `discount` are event objects that Stripe does not
  call resources; they are in `RESOURCES` all the same.

`Scripts/model-drift.py` counts a `Details` case as the property it replaced.

The generator also emits `Stripe.generatedAPIVersion` (the spec's version), which
`StripeConfiguration` sends as `Stripe-Version` by default — the models only match that
version. Bumping the pinned spec therefore changes what every request asks for; that is the
point, and the drift and fixture gates are what make it safe.

## Generated requests

Every API operation's request type is generated too, by `Scripts/generate-requests.py`, into
each module's `Requests/`. Operations live under the resource's Swift type, named by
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

The same generator emits one client per resource into its module's `Clients/`:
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
`StripeClient` itself is hand-written and holds only the `api`.

Rules the generator enforces, and why:

- `format: currency` is `Stripe.Currency`; callers rely on the enum.
- An enumeration is a Swift `enum`, so a response with a value the spec does not list is rejected.
  Stripe's error codes are the exception (`OPEN_ENUMS`): they are added outside API versions, and an
  error that failed to decode would lose its message too, so they are structs with a constant each.
- A `$ref` with a `type: string` alternative is `@Expandable`; Stripe's `x-expandableFields`
  lists every object-valued property, so membership alone is not the signal.
- A full resource embedded in another is `@Boxed` where the module can name it, since a resource
  that reaches itself is a cycle a struct cannot contain. Elsewhere it is a `Stripe.Resource`,
  which is already a box.
- An object whose values the spec leaves open (`additionalProperties: true`) is
  `[String: Stripe.JSONValue]`. `next_action.use_stripe_sdk` is one: it carries nested objects,
  lists and nulls, and one value that failed to decode would lose the whole event.
- A root resource always gets `typealias ID`, but `id` is optional where the spec says so; an
  upcoming-invoice preview has none.
- A type is named as it resolves from inside `Stripe`, where a nested namespace can shadow a
  top-level name.
- `Event` is hand-written; see README.

`Tests/StripeTests/FixtureDecodingTests.swift` decodes every generated resource from a fixture
with every spec field populated (`Scripts/spec-fixture.py`). There are no allowances: a type that
rejects a spec-valid value is wrong.

## Measuring model drift

The models are a vendored snapshot, not a mirror. `Scripts/model-drift.py` compares them against
Stripe's OpenAPI spec and prints, per resource, how many fields are missing (dropped on decode)
and how many are stale (always nil):

```bash
curl -sSLO https://raw.githubusercontent.com/stripe/openapi/<pinned commit>/openapi/spec3.sdk.json
Scripts/model-drift.py spec3.sdk.json
```

Use `spec3.sdk.json`, not `spec3.json`: it carries `x-expandableFields` (which `@Expandable`
encodes by hand), `x-stripeResource`/`x-stripeOperations`, and expresses union fields such as
`charge.payment_method_details` as `anyOf`.

Run it before adding a field by hand — the answer is often that several neighbouring fields are
missing too.

There is no CI pin: the version the models were generated from is `Stripe.generatedAPIVersion`,
and the drift, `--check` and fixture gates are run locally before committing. To take a newer
spec: download the current `spec3.sdk.json`, add any resource `generate-models.py --check`
reports as missing to `RESOURCES`, run both generators and
`Scripts/spec-fixture.py`, model or acknowledge every gap the drift tool reports, update the
README's version badge and intro, and land all of that in one change. Adding a field by hand is
not done until it is decoded in `Tests/StripeTests/AddedFieldDecodingTests.swift` — see the
blind spot noted in the script.

## Documentation

A doc comment can link (` ``Symbol`` `) only to its own module; name a symbol of another, `StripeCore`
included, in single back-ticks. The soundness job fails on a link DocC cannot resolve.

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
