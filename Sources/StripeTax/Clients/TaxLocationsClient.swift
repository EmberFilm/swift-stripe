//===----------------------------------------------------------------------===//
//
// This source file is part of the swift-stripe open source project
//
// Copyright (c) 2026 the swift-stripe project authors
// Licensed under Apache License v2.0
//
// See LICENSE for license information
// See NOTICE for attribution of derived work
//
// SPDX-License-Identifier: Apache-2.0
//
//===----------------------------------------------------------------------===//

import NIOHTTP1
import StripeCore
import StripeIssuing
import StripeModels

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

/// Operations on Stripe.Tax.Location.
///
/// A protocol so tests can substitute a double; ``TaxLocationsClient`` is the implementation that
/// talks to Stripe.
public protocol TaxLocationsAPI: Sendable {
    func create(_ request: Stripe.Tax.Location.Create.Request, idempotencyKey: String?) async throws -> Stripe.Tax.Location.Create.Response
    func list(_ request: Stripe.Tax.Location.List.Request) async throws -> Stripe.Tax.Location.List.Response
    func retrieve(id: Stripe.Tax.Location.ID, _ request: Stripe.Tax.Location.Retrieve.Request) async throws -> Stripe.Tax.Location.Retrieve.Response
}

public struct TaxLocationsClient: TaxLocationsAPI {
    private let api: StripeAPI

    public init(api: StripeAPI) { self.api = api }

    public func create(_ request: Stripe.Tax.Location.Create.Request, idempotencyKey: String?) async throws -> Stripe.Tax.Location.Create.Response {
        try await api.send(.POST, "v1/tax/locations", body: request, idempotencyKey: idempotencyKey)
    }

    public func list(_ request: Stripe.Tax.Location.List.Request) async throws -> Stripe.Tax.Location.List.Response {
        try await api.list("v1/tax/locations", parameters: request)
    }

    public func retrieve(
        id: Stripe.Tax.Location.ID,
        _ request: Stripe.Tax.Location.Retrieve.Request
    ) async throws -> Stripe.Tax.Location.Retrieve.Response {
        try await api.list("v1/tax/locations/\(id)", parameters: request)
    }
}

// A write with no explicit key behaves as it did before idempotency keys existed: no header,
// and no retry. See ``StripeAPI/isSafeToRetry(_:)``.
extension TaxLocationsAPI {
    public func create(_ request: Stripe.Tax.Location.Create.Request) async throws -> Stripe.Tax.Location.Create.Response {
        try await create(request, idempotencyKey: nil)
    }

    public func retrieve(id: Stripe.Tax.Location.ID) async throws -> Stripe.Tax.Location.Retrieve.Response {
        try await retrieve(id: id, .init())
    }
}
