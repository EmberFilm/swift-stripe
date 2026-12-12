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

/// Operations on Stripe.Products.Coupon.
///
/// A protocol so tests can substitute a double; ``CouponsClient`` is the implementation that
/// talks to Stripe.
public protocol CouponsAPI: Sendable {
    func create(_ request: Stripe.Products.Coupon.Create.Request, idempotencyKey: String?) async throws -> Stripe.Products.Coupon.Create.Response
    func delete(id: Stripe.Products.Coupon.ID, idempotencyKey: String?) async throws -> Stripe.Products.Coupon.Delete.Response
    func list(_ request: Stripe.Products.Coupon.List.Request) async throws -> Stripe.Products.Coupon.List.Response
    func retrieve(
        id: Stripe.Products.Coupon.ID,
        _ request: Stripe.Products.Coupon.Retrieve.Request
    ) async throws -> Stripe.Products.Coupon.Retrieve.Response
    func update(
        id: Stripe.Products.Coupon.ID,
        _ request: Stripe.Products.Coupon.Update.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Products.Coupon.Update.Response
}

public struct CouponsClient: CouponsAPI {
    private let api: StripeAPI

    public init(api: StripeAPI) { self.api = api }

    public func create(
        _ request: Stripe.Products.Coupon.Create.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Products.Coupon.Create.Response {
        try await api.send(.POST, "v1/coupons", body: request, idempotencyKey: idempotencyKey)
    }

    public func delete(id: Stripe.Products.Coupon.ID, idempotencyKey: String?) async throws -> Stripe.Products.Coupon.Delete.Response {
        try await api.send(.DELETE, "v1/coupons/\(id)", idempotencyKey: idempotencyKey)
    }

    public func list(_ request: Stripe.Products.Coupon.List.Request) async throws -> Stripe.Products.Coupon.List.Response {
        try await api.list("v1/coupons", parameters: request)
    }

    public func retrieve(
        id: Stripe.Products.Coupon.ID,
        _ request: Stripe.Products.Coupon.Retrieve.Request
    ) async throws -> Stripe.Products.Coupon.Retrieve.Response {
        try await api.list("v1/coupons/\(id)", parameters: request)
    }

    public func update(
        id: Stripe.Products.Coupon.ID,
        _ request: Stripe.Products.Coupon.Update.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Products.Coupon.Update.Response {
        try await api.send(.POST, "v1/coupons/\(id)", body: request, idempotencyKey: idempotencyKey)
    }
}

// A write with no explicit key behaves as it did before idempotency keys existed: no header,
// and no retry. See ``StripeAPI/isSafeToRetry(_:)``.
extension CouponsAPI {
    public func create(_ request: Stripe.Products.Coupon.Create.Request) async throws -> Stripe.Products.Coupon.Create.Response {
        try await create(request, idempotencyKey: nil)
    }

    public func create(idempotencyKey: String? = nil) async throws -> Stripe.Products.Coupon.Create.Response {
        try await create(.init(), idempotencyKey: idempotencyKey)
    }

    public func delete(id: Stripe.Products.Coupon.ID) async throws -> Stripe.Products.Coupon.Delete.Response {
        try await delete(id: id, idempotencyKey: nil)
    }

    public func list() async throws -> Stripe.Products.Coupon.List.Response {
        try await list(.init())
    }

    public func retrieve(id: Stripe.Products.Coupon.ID) async throws -> Stripe.Products.Coupon.Retrieve.Response {
        try await retrieve(id: id, .init())
    }

    public func update(
        id: Stripe.Products.Coupon.ID,
        _ request: Stripe.Products.Coupon.Update.Request
    ) async throws -> Stripe.Products.Coupon.Update.Response {
        try await update(id: id, request, idempotencyKey: nil)
    }

    public func update(id: Stripe.Products.Coupon.ID, idempotencyKey: String? = nil) async throws -> Stripe.Products.Coupon.Update.Response {
        try await update(id: id, .init(), idempotencyKey: idempotencyKey)
    }
}
