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
import StripeEntitlements

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

/// Operations on Stripe.Products.TrialOffer.
///
/// A protocol so tests can substitute a double; ``ProductCatalogTrialOffersClient`` is the implementation that
/// talks to Stripe.
public protocol ProductCatalogTrialOffersAPI: Sendable {
    func create(
        _ request: Stripe.Products.TrialOffer.Create.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Products.TrialOffer.Create.Response
    func list(_ request: Stripe.Products.TrialOffer.List.Request) async throws -> Stripe.Products.TrialOffer.List.Response
    func retrieve(
        id: Stripe.Products.TrialOffer.ID,
        _ request: Stripe.Products.TrialOffer.Retrieve.Request
    ) async throws -> Stripe.Products.TrialOffer.Retrieve.Response
    func update(
        id: Stripe.Products.TrialOffer.ID,
        _ request: Stripe.Products.TrialOffer.Update.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Products.TrialOffer.Update.Response
}

public struct ProductCatalogTrialOffersClient: ProductCatalogTrialOffersAPI {
    private let api: StripeAPI

    public init(api: StripeAPI) { self.api = api }

    public func create(
        _ request: Stripe.Products.TrialOffer.Create.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Products.TrialOffer.Create.Response {
        try await api.send(.POST, "v1/product_catalog/trial_offers", body: request, idempotencyKey: idempotencyKey)
    }

    public func list(_ request: Stripe.Products.TrialOffer.List.Request) async throws -> Stripe.Products.TrialOffer.List.Response {
        try await api.list("v1/product_catalog/trial_offers", parameters: request)
    }

    public func retrieve(
        id: Stripe.Products.TrialOffer.ID,
        _ request: Stripe.Products.TrialOffer.Retrieve.Request
    ) async throws -> Stripe.Products.TrialOffer.Retrieve.Response {
        try await api.list("v1/product_catalog/trial_offers/\(id)", parameters: request)
    }

    public func update(
        id: Stripe.Products.TrialOffer.ID,
        _ request: Stripe.Products.TrialOffer.Update.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Products.TrialOffer.Update.Response {
        try await api.send(.POST, "v1/product_catalog/trial_offers/\(id)", body: request, idempotencyKey: idempotencyKey)
    }
}

// A write with no explicit key behaves as it did before idempotency keys existed: no header,
// and no retry. See ``StripeAPI/isSafeToRetry(_:)``.
extension ProductCatalogTrialOffersAPI {
    public func create(_ request: Stripe.Products.TrialOffer.Create.Request) async throws -> Stripe.Products.TrialOffer.Create.Response {
        try await create(request, idempotencyKey: nil)
    }

    public func list() async throws -> Stripe.Products.TrialOffer.List.Response {
        try await list(.init())
    }

    public func retrieve(id: Stripe.Products.TrialOffer.ID) async throws -> Stripe.Products.TrialOffer.Retrieve.Response {
        try await retrieve(id: id, .init())
    }

    public func update(
        id: Stripe.Products.TrialOffer.ID,
        _ request: Stripe.Products.TrialOffer.Update.Request
    ) async throws -> Stripe.Products.TrialOffer.Update.Response {
        try await update(id: id, request, idempotencyKey: nil)
    }

    public func update(id: Stripe.Products.TrialOffer.ID, idempotencyKey: String? = nil) async throws -> Stripe.Products.TrialOffer.Update.Response {
        try await update(id: id, .init(), idempotencyKey: idempotencyKey)
    }
}
