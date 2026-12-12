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

/// Operations on Stripe.Connect.Secret.
///
/// A protocol so tests can substitute a double; ``AppsSecretsClient`` is the implementation that
/// talks to Stripe.
public protocol AppsSecretsAPI: Sendable {
    func create(_ request: Stripe.Connect.Secret.Create.Request, idempotencyKey: String?) async throws -> Stripe.Connect.Secret.Create.Response
    func deleteWhere(
        _ request: Stripe.Connect.Secret.DeleteWhere.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Connect.Secret.DeleteWhere.Response
    func find(_ request: Stripe.Connect.Secret.Find.Request) async throws -> Stripe.Connect.Secret.Find.Response
    func list(_ request: Stripe.Connect.Secret.List.Request) async throws -> Stripe.Connect.Secret.List.Response
}

public struct AppsSecretsClient: AppsSecretsAPI {
    private let api: StripeAPI

    public init(api: StripeAPI) { self.api = api }

    public func create(_ request: Stripe.Connect.Secret.Create.Request, idempotencyKey: String?) async throws -> Stripe.Connect.Secret.Create.Response
    {
        try await api.send(.POST, "v1/apps/secrets", body: request, idempotencyKey: idempotencyKey)
    }

    public func deleteWhere(
        _ request: Stripe.Connect.Secret.DeleteWhere.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Connect.Secret.DeleteWhere.Response {
        try await api.send(.POST, "v1/apps/secrets/delete", body: request, idempotencyKey: idempotencyKey)
    }

    public func find(_ request: Stripe.Connect.Secret.Find.Request) async throws -> Stripe.Connect.Secret.Find.Response {
        try await api.list("v1/apps/secrets/find", parameters: request)
    }

    public func list(_ request: Stripe.Connect.Secret.List.Request) async throws -> Stripe.Connect.Secret.List.Response {
        try await api.list("v1/apps/secrets", parameters: request)
    }
}

// A write with no explicit key behaves as it did before idempotency keys existed: no header,
// and no retry. See ``StripeAPI/isSafeToRetry(_:)``.
extension AppsSecretsAPI {
    public func create(_ request: Stripe.Connect.Secret.Create.Request) async throws -> Stripe.Connect.Secret.Create.Response {
        try await create(request, idempotencyKey: nil)
    }

    public func deleteWhere(_ request: Stripe.Connect.Secret.DeleteWhere.Request) async throws -> Stripe.Connect.Secret.DeleteWhere.Response {
        try await deleteWhere(request, idempotencyKey: nil)
    }
}
