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
import StripePaymentMethods

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

/// Operations on Stripe.ThreeDSecure.Authentication.
///
/// A protocol so tests can substitute a double; ``ThreeDSecureAuthenticationsClient`` is the implementation that
/// talks to Stripe.
public protocol ThreeDSecureAuthenticationsAPI: Sendable {
    func cancel(
        id: Stripe.ThreeDSecure.Authentication.ID,
        _ request: Stripe.ThreeDSecure.Authentication.Cancel.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.ThreeDSecure.Authentication.Cancel.Response
    func create(
        _ request: Stripe.ThreeDSecure.Authentication.Create.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.ThreeDSecure.Authentication.Create.Response
    func list(_ request: Stripe.ThreeDSecure.Authentication.List.Request) async throws -> Stripe.ThreeDSecure.Authentication.List.Response
    func retrieve(
        id: Stripe.ThreeDSecure.Authentication.ID,
        _ request: Stripe.ThreeDSecure.Authentication.Retrieve.Request
    ) async throws -> Stripe.ThreeDSecure.Authentication.Retrieve.Response
    func submit(
        id: Stripe.ThreeDSecure.Authentication.ID,
        _ request: Stripe.ThreeDSecure.Authentication.Submit.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.ThreeDSecure.Authentication.Submit.Response
}

public struct ThreeDSecureAuthenticationsClient: ThreeDSecureAuthenticationsAPI {
    private let api: StripeAPI

    public init(api: StripeAPI) { self.api = api }

    public func cancel(
        id: Stripe.ThreeDSecure.Authentication.ID,
        _ request: Stripe.ThreeDSecure.Authentication.Cancel.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.ThreeDSecure.Authentication.Cancel.Response {
        try await api.send(.POST, "v1/three_d_secure/authentications/\(id)/cancel", body: request, idempotencyKey: idempotencyKey)
    }

    public func create(
        _ request: Stripe.ThreeDSecure.Authentication.Create.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.ThreeDSecure.Authentication.Create.Response {
        try await api.send(.POST, "v1/three_d_secure/authentications", body: request, idempotencyKey: idempotencyKey)
    }

    public func list(_ request: Stripe.ThreeDSecure.Authentication.List.Request) async throws -> Stripe.ThreeDSecure.Authentication.List.Response {
        try await api.list("v1/three_d_secure/authentications", parameters: request)
    }

    public func retrieve(
        id: Stripe.ThreeDSecure.Authentication.ID,
        _ request: Stripe.ThreeDSecure.Authentication.Retrieve.Request
    ) async throws -> Stripe.ThreeDSecure.Authentication.Retrieve.Response {
        try await api.list("v1/three_d_secure/authentications/\(id)", parameters: request)
    }

    public func submit(
        id: Stripe.ThreeDSecure.Authentication.ID,
        _ request: Stripe.ThreeDSecure.Authentication.Submit.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.ThreeDSecure.Authentication.Submit.Response {
        try await api.send(.POST, "v1/three_d_secure/authentications/\(id)/submit", body: request, idempotencyKey: idempotencyKey)
    }
}

// A write with no explicit key behaves as it did before idempotency keys existed: no header,
// and no retry. See ``StripeAPI/isSafeToRetry(_:)``.
extension ThreeDSecureAuthenticationsAPI {
    public func cancel(
        id: Stripe.ThreeDSecure.Authentication.ID,
        _ request: Stripe.ThreeDSecure.Authentication.Cancel.Request
    ) async throws -> Stripe.ThreeDSecure.Authentication.Cancel.Response {
        try await cancel(id: id, request, idempotencyKey: nil)
    }

    public func cancel(
        id: Stripe.ThreeDSecure.Authentication.ID,
        idempotencyKey: String? = nil
    ) async throws -> Stripe.ThreeDSecure.Authentication.Cancel.Response {
        try await cancel(id: id, .init(), idempotencyKey: idempotencyKey)
    }

    public func create(
        _ request: Stripe.ThreeDSecure.Authentication.Create.Request
    ) async throws -> Stripe.ThreeDSecure.Authentication.Create.Response {
        try await create(request, idempotencyKey: nil)
    }

    public func list() async throws -> Stripe.ThreeDSecure.Authentication.List.Response {
        try await list(.init())
    }

    public func retrieve(id: Stripe.ThreeDSecure.Authentication.ID) async throws -> Stripe.ThreeDSecure.Authentication.Retrieve.Response {
        try await retrieve(id: id, .init())
    }

    public func submit(
        id: Stripe.ThreeDSecure.Authentication.ID,
        _ request: Stripe.ThreeDSecure.Authentication.Submit.Request
    ) async throws -> Stripe.ThreeDSecure.Authentication.Submit.Response {
        try await submit(id: id, request, idempotencyKey: nil)
    }

    public func submit(
        id: Stripe.ThreeDSecure.Authentication.ID,
        idempotencyKey: String? = nil
    ) async throws -> Stripe.ThreeDSecure.Authentication.Submit.Response {
        try await submit(id: id, .init(), idempotencyKey: idempotencyKey)
    }
}
