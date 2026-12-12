# swift-stripe

[![CI](https://github.com/EmberFilm/swift-stripe/actions/workflows/main.yml/badge.svg)](https://github.com/EmberFilm/swift-stripe/actions/workflows/main.yml)
[![Swift 6.3](https://img.shields.io/badge/swift-6.3-orange.svg)](https://swift.org)
[![License](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)
[![Stripe API 2026-11-18.endive](https://img.shields.io/badge/Stripe%20API-2026--11--18.endive-635bff.svg)](https://docs.stripe.com/api/versioning)

A Stripe API client for server-side Swift. Every resource, request type and client is
generated from Stripe's OpenAPI specification — currently API version **2026-11-18.endive** —
and checked against it in CI, so the types on your side match the bytes on the wire. Built on
[AsyncHTTPClient](https://github.com/swift-server/async-http-client), `FoundationEssentials`,
and strict Swift 6 concurrency.

```swift
import Stripe

let stripe = StripeClient(configuration: .init(secretKey: secretKey))

let customer = try await stripe.customers.create(
    .init(email: "ada@example.com", name: "Ada Lovelace")
)

let session = try await stripe.checkoutSessions.create(
    .init(
        customer: customer.id,
        lineItems: [.init(price: "price_123", quantity: 1)],
        mode: .subscription,
        successUrl: "https://example.com/welcome"
    )
)
```

## Features

- **The whole API, typed.** One client per resource — `stripe.customers`, `stripe.invoices`,
  `stripe.checkoutSessions`, `stripe.billingPortalSessions`, … — with one method per
  operation: 134 resources, 558 operations.
- **Models that match the wire.** Every field the specification describes, every enum case,
  nothing transcribed by hand. Polymorphic objects are Swift enums:
  `charge.paymentMethodDetails?.details.card?.brand`. A value the package does not know
  decodes as `.unknown` instead of failing the request.
- **Only what you use.** Each part of the API is its own module, so an application that takes
  payments through Checkout does not compile Issuing, Terminal or Treasury.
- **Correct by construction.** Requests send the API version the models were generated from;
  writes take idempotency keys and are retried only when they carry one; `metadata: .clear`
  unsets a field the way Stripe expects.
- **Built for servers.** `Sendable` value types, a shared `HTTPClient`, no Foundation beyond
  `FoundationEssentials`, Linux and static Linux (musl) builds.
- **Webhooks, Connect, uploads.** Constant-time signature verification with replay
  protection, `Stripe-Account` on behalf of connected accounts, multipart file uploads.

## Getting started

### Requirements

- Swift 6.3
- macOS 26 or Linux

### Adding the dependency

```swift
// Package.swift
dependencies: [
    .package(url: "https://github.com/EmberFilm/swift-stripe.git", from: "0.16.0"),
],
targets: [
    .target(name: "App", dependencies: [
        .product(name: "StripeCheckout", package: "swift-stripe"),
        .product(name: "StripeWebhooks", package: "swift-stripe"),
    ]),
]
```

### Choosing modules

Depend on the modules for the parts of Stripe you use. Each one brings its models, requests
and clients, and adds those clients to `StripeClient`:

| Module | Covers |
|---|---|
| `StripeCheckout` | Checkout Sessions, Payment Links |
| `StripePayments` | Payment Intents, Setup Intents, charges, refunds, disputes, payouts, balance, 3D Secure |
| `StripePaymentMethods` | payment methods, cards, bank accounts, sources, tokens, mandates |
| `StripeCustomers` | customers, customer sessions, cash balances, ephemeral keys |
| `StripeBilling` | subscriptions, invoices, quotes, credit notes, meters, the customer portal |
| `StripeProducts` | products, prices, coupons, promotion codes, shipping rates, trial offers |
| `StripeTax` | tax rates, IDs, calculations, registrations |
| `StripeConnect` | accounts, account links and sessions, transfers, application fees, top-ups |
| `StripeWebhooks` | signature verification, events, webhook endpoints |
| `StripeClimate`, `StripeEntitlements`, `StripeFiles`, `StripeFinancialConnections`, `StripeForwarding`, `StripeIdentity`, `StripeIssuing`, `StripeRadar`, `StripeReporting`, `StripeTerminal`, `StripeTreasury` | the product each is named for |
| `StripeWebElements` | Stripe.js element options |
| `Stripe` | all of the above |

Every module re-exports `StripeCore`, which holds the client, its configuration and errors.
The examples below use `import Stripe`; the modules named above work the same way.

### Creating a client

```swift
import Stripe

let stripe = StripeClient(configuration: StripeConfiguration(secretKey: secretKey))
```

`StripeClient` is a `Sendable` value: create one at startup and share it across tasks. It
uses `HTTPClient.shared` unless you pass your own, in which case you own its lifetime:

```swift
let httpClient = HTTPClient(eventLoopGroupProvider: .singleton)
let stripe = StripeClient(configuration: configuration, httpClient: httpClient)
// …
try await httpClient.shutdown()
```

`StripeConfiguration` can also be read from a
[swift-configuration](https://github.com/apple/swift-configuration) `ConfigReader`.

## Usage

### Requests and responses

Each operation's request type lives under its resource, with every parameter Stripe
documents and an enum for each enumerated one:

```swift
let intent = try await stripe.paymentIntents.create(
    .init(amount: 2_000, currency: .usd, customer: customer.id, metadata: ["order_id": "ord_123"])
)

let updated = try await stripe.customers.update(id: customer.id, .init(name: "Ada King"))

let invoice = try await stripe.invoices.retrieve(id: "in_123", .init(expand: ["parent.subscription_details.subscription"]))
if let subscription = invoice.parent?.subscriptionDetails?.$subscription {
    print(subscription.status)
}
```

An expandable reference holds the ID, and its `$` projection the object when the request
expanded it. The projection reads like the object; `value` is the object itself:

```swift
charge.customer                // "cus_123"
charge.$customer?.email        // "ada@example.com", if expanded
let customer: Stripe.Customers.Customer? = charge.$customer?.value
```

Reading an expanded object needs the module that models it — here `StripeCustomers`. Without
it the ID is still there.

Operations on a child collection are methods on the owner, named as in Stripe's own SDKs:

```swift
try await stripe.customers.createTaxId(id: customer.id, .init(type: .euVat, value: "DE123456789"))
try await stripe.customers.listPaymentMethods(id: customer.id)
```

### Pagination

List responses are `Stripe.Page<Resource>`: `data`, `hasMore`, and the cursor is the last
element's `id`, passed as `startingAfter` on the next request. Search endpoints return
`Stripe.SearchPage`, which paginates by `nextPage` token instead.

### Clearing a field

Stripe unsets a parameter that is posted empty. Parameters that allow it are
`Stripe.Clearable`: leave the property `nil` to leave the field alone, set it as usual, or
pass `.clear`.

```swift
try await stripe.customers.update(id: customer.id, .init(metadata: .clear, shipping: .clear))
```

### Errors

Failures are `StripeClientError`:

| Case | Meaning |
|---|---|
| `.api(status:error:requestID:)` | Stripe returned an error — card declined, invalid parameter, … |
| `.unexpectedStatus(status:body:requestID:)` | A non-2xx response that was not a Stripe error |
| `.decoding(underlying:body:)` | A 2xx body that did not decode |
| `.invalidURL(_:)` | The request could not be built |

```swift
do {
    try await stripe.paymentIntents.confirm(id: intent.id)
} catch StripeClientError.api(_, let error, let requestID) {
    logger.error("Stripe: \(error.message ?? "")", metadata: ["request_id": "\(requestID ?? "-")"])
}
```

`error.code` has a name for each code Stripe documents, so it can be switched on, and one newer
than the package still arrives with its `rawValue`. Both cases for a failed response carry
Stripe's `Request-Id` when it had one.

### Idempotency and retries

Every write takes an idempotency key. Stripe replays the original response for a repeated
key, so a retried create returns the object it created the first time:

```swift
let customer = try await stripe.customers.create(
    .init(email: "ada@example.com"),
    idempotencyKey: "customer-\(userID)"
)
```

Requests are retried on `429` and `5xx` with exponential backoff (`maxRetries`, default 2).
Reads are always retried; a write is retried only when it carries a key, so an unkeyed write
that fails surfaces the error rather than risking a second charge. `timeout` (default 60 s)
applies per attempt.

### Stripe Connect

Set `connectedAccount` to act on behalf of a connected account; it is sent as
`Stripe-Account` on every request. `StripeConfiguration` is a value, so a per-account client
is a cheap copy sharing the same `HTTPClient`:

```swift
var configuration = platformConfiguration
configuration.connectedAccount = "acct_123"
let connected = StripeClient(configuration: configuration, httpClient: httpClient)
```

### Webhooks

Verify against the raw request body — re-encoding the JSON changes the bytes:

```swift
let event = try StripeWebhook.constructEvent(
    payload: rawBody,
    signatureHeader: signatureHeader,
    secret: webhookSecret
)

switch (event.type, event.data.object) {
case (.checkoutSessionCompleted, let session as Stripe.Checkout.Session):
    try await fulfil(session)
case (.customerSubscriptionUpdated, let subscription as Stripe.Billing.Subscription):
    try await reconcile(subscription)
default:
    break
}
```

Signatures are compared in constant time, timestamps are checked against a five-minute
tolerance (`tolerance:`), and multiple `v1` signatures are accepted so secrets can rotate.

An event's object decodes as its own type when you import the module that models it, and as
`Event.UnknownObject`, with the JSON Stripe sent, when you do not or when the object is newer
than the package. An event type newer than the package decodes as `type == nil` with `rawType`
set. Neither rejects the delivery. A malformed payload, on the other hand, throws — answer 5xx
and Stripe redelivers.
On `*.updated` events, `event.data.previousAttributes` holds what changed.

A webhook payload takes the shape of the *endpoint's* API version, not the version this
package sends on requests: set the endpoint to `Stripe.generatedAPIVersion` in the Stripe
dashboard so the two agree. Snapshot (v1) events are supported; Event Destinations' thin
`v2.core.event` payloads are not.

### File uploads

```swift
let file = try await stripe.files.create(
    .init(purpose: .disputeEvidence),
    file: .init(data: receipt, filename: "receipt.pdf", contentType: "application/pdf")
)
let pdf: Data = try await stripe.quotes.pdf(id: "qt_123")
```

Uploads and downloads go to `files.stripe.com` (`filesBaseURL`).

### Testing

Every resource client is a protocol, so a test double needs no network:

```swift
struct StubCustomers: CustomersAPI {
    func create(
        _ request: Stripe.Customers.Customer.Create.Request, idempotencyKey: String?
    ) async throws -> Stripe.Customers.Customer {
        .init(id: "cus_stub", object: "customer")
    }
    // …
}
```

To exercise the real stack, point a client at a local server and assert on the bytes it
receives; `Tests/StripeTests/TestHTTPServer.swift` is a small NIO server that records
requests and replays scripted responses.

## How the package is built

The models, request types and clients are generated from Stripe's
[OpenAPI specification](https://github.com/stripe/openapi) — one spec commit, pinned in CI:

```bash
Scripts/generate-models.py spec3.sdk.json      # Models/ in each module
Scripts/generate-requests.py spec3.sdk.json    # Requests/ and Clients/ in each module
```

CI regenerates and fails if anything on disk differs, measures each model against the spec
field by field, and decodes a fixture with every field populated for every resource.
Requests send that version — `2026-11-18.endive`, available as `Stripe.generatedAPIVersion` — as
`Stripe-Version`, so a field Stripe has moved between versions is where the model expects it
whatever the account's default; pass `apiVersion:` to override it.

Hand-written code is confined to the request engine, property wrappers and shared types in
`StripeCore`, and webhook verification and `Event`'s lenient decoding in `StripeWebhooks`. Anything Stripe adds to the specification is a regenerate away.

## Development

```bash
swift build
swift test
swift format lint --strict --recursive Sources Tests
Scripts/generate-models.py spec3.sdk.json --check
Scripts/generate-requests.py spec3.sdk.json --check
```

[CONTRIBUTING.md](CONTRIBUTING.md) covers bug reports, pull requests and the release process;
[CLAUDE.md](CLAUDE.md) describes the architecture and the generator's rules.

## License

Apache 2.0 — see [LICENSE](LICENSE). The model types originated in
[swift-stripe-standard](https://github.com/swift-standards/swift-stripe-standard) and
[stripe-kit](https://github.com/vapor-community/stripe-kit); see [NOTICE](NOTICE).
