// swift-tools-version: 6.3

import PackageDescription

// A product for each part of the Stripe API, so an application compiles only the parts it uses,
// and `Stripe` for all of them. A module depends on another only where its own types or responses
// need that module's types; everything else refers to `Stripe.Ref` placeholders in `StripeCore`.
// The generators read these dependencies: see "Modules" in CLAUDE.md before changing one.

let package = Package(
    name: "swift-stripe",
    platforms: [
        .macOS(.v26)
    ],
    products: [
        .library(name: "Stripe", targets: ["Stripe"]),
        .library(name: "StripeBilling", targets: ["StripeBilling"]),
        .library(name: "StripeCheckout", targets: ["StripeCheckout"]),
        .library(name: "StripeClimate", targets: ["StripeClimate"]),
        .library(name: "StripeConnect", targets: ["StripeConnect"]),
        .library(name: "StripeCore", targets: ["StripeCore"]),
        .library(name: "StripeCustomers", targets: ["StripeCustomers"]),
        .library(name: "StripeEntitlements", targets: ["StripeEntitlements"]),
        .library(name: "StripeFiles", targets: ["StripeFiles"]),
        .library(name: "StripeFinancialConnections", targets: ["StripeFinancialConnections"]),
        .library(name: "StripeForwarding", targets: ["StripeForwarding"]),
        .library(name: "StripeIdentity", targets: ["StripeIdentity"]),
        .library(name: "StripeIssuing", targets: ["StripeIssuing"]),
        .library(name: "StripePaymentMethods", targets: ["StripePaymentMethods"]),
        .library(name: "StripePayments", targets: ["StripePayments"]),
        .library(name: "StripeProducts", targets: ["StripeProducts"]),
        .library(name: "StripeRadar", targets: ["StripeRadar"]),
        .library(name: "StripeReporting", targets: ["StripeReporting"]),
        .library(name: "StripeTax", targets: ["StripeTax"]),
        .library(name: "StripeTerminal", targets: ["StripeTerminal"]),
        .library(name: "StripeTreasury", targets: ["StripeTreasury"]),
        .library(name: "StripeWebElements", targets: ["StripeWebElements"]),
        .library(name: "StripeWebhooks", targets: ["StripeWebhooks"]),
    ],
    dependencies: [
        .package(url: "https://github.com/swift-server/async-http-client.git", from: "1.36.0"),
        .package(url: "https://github.com/apple/swift-crypto.git", from: "4.0.0"),
        // No traits: the default `JSON` file provider needs Foundation proper (JSONSerialization),
        // and this package links only FoundationEssentials. A dependent that wants JSON config
        // files enables the trait itself; traits unify across the graph.
        .package(url: "https://github.com/apple/swift-configuration.git", from: "1.2.0", traits: []),
        // Build-time only: the soundness workflow's documentation check and Swift Package Index.
        .package(url: "https://github.com/swiftlang/swift-docc-plugin", from: "1.4.0"),
    ],
    targets: [
        .target(
            name: "StripeCore",
            dependencies: [
                .product(name: "AsyncHTTPClient", package: "async-http-client"),
                .product(name: "Crypto", package: "swift-crypto"),
                .product(name: "Configuration", package: "swift-configuration"),
            ]
        ),
        .target(name: "StripeBilling", dependencies: ["StripeCore", "StripeCheckout", "StripeProducts", "StripeTax"]),
        .target(name: "StripeCheckout", dependencies: ["StripeCore", "StripeProducts", "StripeTax"]),
        .target(name: "StripeClimate", dependencies: ["StripeCore"]),
        .target(name: "StripeConnect", dependencies: ["StripeCore", "StripePaymentMethods"]),
        .target(name: "StripeCustomers", dependencies: ["StripeCore", "StripePaymentMethods", "StripeProducts", "StripeTax"]),
        .target(name: "StripeEntitlements", dependencies: ["StripeCore"]),
        .target(name: "StripeFiles", dependencies: ["StripeCore"]),
        .target(name: "StripeFinancialConnections", dependencies: ["StripeCore", "StripePaymentMethods"]),
        .target(name: "StripeForwarding", dependencies: ["StripeCore"]),
        .target(name: "StripeIdentity", dependencies: ["StripeCore"]),
        .target(name: "StripeIssuing", dependencies: ["StripeCore"]),
        .target(name: "StripePaymentMethods", dependencies: ["StripeCore"]),
        .target(name: "StripePayments", dependencies: ["StripeCore", "StripePaymentMethods"]),
        .target(name: "StripeProducts", dependencies: ["StripeCore", "StripeEntitlements"]),
        .target(name: "StripeRadar", dependencies: ["StripeCore"]),
        .target(name: "StripeReporting", dependencies: ["StripeCore", "StripeFiles"]),
        .target(name: "StripeTax", dependencies: ["StripeCore"]),
        .target(name: "StripeTerminal", dependencies: ["StripeCore"]),
        .target(name: "StripeTreasury", dependencies: ["StripeCore", "StripeIssuing"]),
        .target(name: "StripeWebElements", dependencies: ["StripeCore"]),
        .target(name: "StripeWebhooks", dependencies: ["StripeCore", .product(name: "Crypto", package: "swift-crypto")]),
        .target(
            name: "Stripe",
            dependencies: [
                "StripeBilling", "StripeCheckout", "StripeClimate", "StripeConnect", "StripeCore", "StripeCustomers", "StripeEntitlements",
                "StripeFiles", "StripeFinancialConnections", "StripeForwarding", "StripeIdentity", "StripeIssuing", "StripePaymentMethods",
                "StripePayments", "StripeProducts", "StripeRadar", "StripeReporting", "StripeTax", "StripeTerminal", "StripeTreasury",
                "StripeWebElements", "StripeWebhooks",
            ]
        ),
        .testTarget(
            name: "StripeTests",
            dependencies: ["Stripe"],
            resources: [.copy("Fixtures")]
        ),
    ],
    swiftLanguageModes: [.v6]
)
