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

/// Operations on Stripe.Setup.Intent.
///
/// A protocol so tests can substitute a double; ``SetupIntentsClient`` is the implementation that
/// talks to Stripe.
public protocol SetupIntentsAPI: Sendable {
    func cancel(
        id: Stripe.Setup.Intent.ID,
        _ request: Stripe.Setup.Intent.Cancel.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Setup.Intent.Cancel.Response
    func confirm(
        id: Stripe.Setup.Intent.ID,
        _ request: Stripe.Setup.Intent.Confirm.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Setup.Intent.Confirm.Response
    func create(_ request: Stripe.Setup.Intent.Create.Request, idempotencyKey: String?) async throws -> Stripe.Setup.Intent.Create.Response
    func list(_ request: Stripe.Setup.Intent.List.Request) async throws -> Stripe.Setup.Intent.List.Response
    func retrieve(id: Stripe.Setup.Intent.ID, _ request: Stripe.Setup.Intent.Retrieve.Request) async throws -> Stripe.Setup.Intent.Retrieve.Response
    func update(
        id: Stripe.Setup.Intent.ID,
        _ request: Stripe.Setup.Intent.Update.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Setup.Intent.Update.Response
    func verifyMicrodeposits(
        id: Stripe.Setup.Intent.ID,
        _ request: Stripe.Setup.Intent.VerifyMicrodeposits.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Setup.Intent.VerifyMicrodeposits.Response
}

public struct SetupIntentsClient: SetupIntentsAPI {
    private let api: StripeAPI

    public init(api: StripeAPI) { self.api = api }

    public func cancel(
        id: Stripe.Setup.Intent.ID,
        _ request: Stripe.Setup.Intent.Cancel.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Setup.Intent.Cancel.Response {
        try await api.send(.POST, "v1/setup_intents/\(id)/cancel", body: request, idempotencyKey: idempotencyKey)
    }

    public func confirm(
        id: Stripe.Setup.Intent.ID,
        _ request: Stripe.Setup.Intent.Confirm.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Setup.Intent.Confirm.Response {
        try await api.send(.POST, "v1/setup_intents/\(id)/confirm", body: request, idempotencyKey: idempotencyKey)
    }

    public func create(_ request: Stripe.Setup.Intent.Create.Request, idempotencyKey: String?) async throws -> Stripe.Setup.Intent.Create.Response {
        try await api.send(.POST, "v1/setup_intents", body: request, idempotencyKey: idempotencyKey)
    }

    public func list(_ request: Stripe.Setup.Intent.List.Request) async throws -> Stripe.Setup.Intent.List.Response {
        try await api.list("v1/setup_intents", parameters: request)
    }

    public func retrieve(
        id: Stripe.Setup.Intent.ID,
        _ request: Stripe.Setup.Intent.Retrieve.Request
    ) async throws -> Stripe.Setup.Intent.Retrieve.Response {
        try await api.list("v1/setup_intents/\(id)", parameters: request)
    }

    public func update(
        id: Stripe.Setup.Intent.ID,
        _ request: Stripe.Setup.Intent.Update.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Setup.Intent.Update.Response {
        try await api.send(.POST, "v1/setup_intents/\(id)", body: request, idempotencyKey: idempotencyKey)
    }

    public func verifyMicrodeposits(
        id: Stripe.Setup.Intent.ID,
        _ request: Stripe.Setup.Intent.VerifyMicrodeposits.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Setup.Intent.VerifyMicrodeposits.Response {
        try await api.send(.POST, "v1/setup_intents/\(id)/verify_microdeposits", body: request, idempotencyKey: idempotencyKey)
    }
}

// A write with no explicit key behaves as it did before idempotency keys existed: no header,
// and no retry. See ``StripeAPI/isSafeToRetry(_:)``.
extension SetupIntentsAPI {
    public func cancel(id: Stripe.Setup.Intent.ID, _ request: Stripe.Setup.Intent.Cancel.Request) async throws -> Stripe.Setup.Intent.Cancel.Response
    {
        try await cancel(id: id, request, idempotencyKey: nil)
    }

    public func cancel(id: Stripe.Setup.Intent.ID, idempotencyKey: String? = nil) async throws -> Stripe.Setup.Intent.Cancel.Response {
        try await cancel(id: id, .init(), idempotencyKey: idempotencyKey)
    }

    public func confirm(
        id: Stripe.Setup.Intent.ID,
        _ request: Stripe.Setup.Intent.Confirm.Request
    ) async throws -> Stripe.Setup.Intent.Confirm.Response {
        try await confirm(id: id, request, idempotencyKey: nil)
    }

    public func confirm(id: Stripe.Setup.Intent.ID, idempotencyKey: String? = nil) async throws -> Stripe.Setup.Intent.Confirm.Response {
        try await confirm(id: id, .init(), idempotencyKey: idempotencyKey)
    }

    public func create(_ request: Stripe.Setup.Intent.Create.Request) async throws -> Stripe.Setup.Intent.Create.Response {
        try await create(request, idempotencyKey: nil)
    }

    public func create(idempotencyKey: String? = nil) async throws -> Stripe.Setup.Intent.Create.Response {
        try await create(.init(), idempotencyKey: idempotencyKey)
    }

    public func list() async throws -> Stripe.Setup.Intent.List.Response {
        try await list(.init())
    }

    public func retrieve(id: Stripe.Setup.Intent.ID) async throws -> Stripe.Setup.Intent.Retrieve.Response {
        try await retrieve(id: id, .init())
    }

    public func update(id: Stripe.Setup.Intent.ID, _ request: Stripe.Setup.Intent.Update.Request) async throws -> Stripe.Setup.Intent.Update.Response
    {
        try await update(id: id, request, idempotencyKey: nil)
    }

    public func update(id: Stripe.Setup.Intent.ID, idempotencyKey: String? = nil) async throws -> Stripe.Setup.Intent.Update.Response {
        try await update(id: id, .init(), idempotencyKey: idempotencyKey)
    }

    public func verifyMicrodeposits(
        id: Stripe.Setup.Intent.ID,
        _ request: Stripe.Setup.Intent.VerifyMicrodeposits.Request
    ) async throws -> Stripe.Setup.Intent.VerifyMicrodeposits.Response {
        try await verifyMicrodeposits(id: id, request, idempotencyKey: nil)
    }

    public func verifyMicrodeposits(
        id: Stripe.Setup.Intent.ID,
        idempotencyKey: String? = nil
    ) async throws -> Stripe.Setup.Intent.VerifyMicrodeposits.Response {
        try await verifyMicrodeposits(id: id, .init(), idempotencyKey: idempotencyKey)
    }
}
