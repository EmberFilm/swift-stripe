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

/// Operations on Stripe.Connect.AppInstall.
///
/// A protocol so tests can substitute a double; ``AppsInstallsClient`` is the implementation that
/// talks to Stripe.
public protocol AppsInstallsAPI: Sendable {
    func create(
        _ request: Stripe.Connect.AppInstall.Create.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Connect.AppInstall.Create.Response
    func list(_ request: Stripe.Connect.AppInstall.List.Request) async throws -> Stripe.Connect.AppInstall.List.Response
    func retrieve(
        id: Stripe.Connect.AppInstall.ID,
        _ request: Stripe.Connect.AppInstall.Retrieve.Request
    ) async throws -> Stripe.Connect.AppInstall.Retrieve.Response
    func uninstall(
        id: Stripe.Connect.AppInstall.ID,
        _ request: Stripe.Connect.AppInstall.Uninstall.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Connect.AppInstall.Uninstall.Response
    func update(
        id: Stripe.Connect.AppInstall.ID,
        _ request: Stripe.Connect.AppInstall.Update.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Connect.AppInstall.Update.Response
}

public struct AppsInstallsClient: AppsInstallsAPI {
    private let api: StripeAPI

    public init(api: StripeAPI) { self.api = api }

    public func create(
        _ request: Stripe.Connect.AppInstall.Create.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Connect.AppInstall.Create.Response {
        try await api.send(.POST, "v1/apps/installs", body: request, idempotencyKey: idempotencyKey)
    }

    public func list(_ request: Stripe.Connect.AppInstall.List.Request) async throws -> Stripe.Connect.AppInstall.List.Response {
        try await api.list("v1/apps/installs", parameters: request)
    }

    public func retrieve(
        id: Stripe.Connect.AppInstall.ID,
        _ request: Stripe.Connect.AppInstall.Retrieve.Request
    ) async throws -> Stripe.Connect.AppInstall.Retrieve.Response {
        try await api.list("v1/apps/installs/\(id)", parameters: request)
    }

    public func uninstall(
        id: Stripe.Connect.AppInstall.ID,
        _ request: Stripe.Connect.AppInstall.Uninstall.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Connect.AppInstall.Uninstall.Response {
        try await api.send(.POST, "v1/apps/installs/\(id)/uninstall", body: request, idempotencyKey: idempotencyKey)
    }

    public func update(
        id: Stripe.Connect.AppInstall.ID,
        _ request: Stripe.Connect.AppInstall.Update.Request,
        idempotencyKey: String?
    ) async throws -> Stripe.Connect.AppInstall.Update.Response {
        try await api.send(.POST, "v1/apps/installs/\(id)", body: request, idempotencyKey: idempotencyKey)
    }
}

// A write with no explicit key behaves as it did before idempotency keys existed: no header,
// and no retry. See ``StripeAPI/isSafeToRetry(_:)``.
extension AppsInstallsAPI {
    public func create(_ request: Stripe.Connect.AppInstall.Create.Request) async throws -> Stripe.Connect.AppInstall.Create.Response {
        try await create(request, idempotencyKey: nil)
    }

    public func list() async throws -> Stripe.Connect.AppInstall.List.Response {
        try await list(.init())
    }

    public func retrieve(id: Stripe.Connect.AppInstall.ID) async throws -> Stripe.Connect.AppInstall.Retrieve.Response {
        try await retrieve(id: id, .init())
    }

    public func uninstall(
        id: Stripe.Connect.AppInstall.ID,
        _ request: Stripe.Connect.AppInstall.Uninstall.Request
    ) async throws -> Stripe.Connect.AppInstall.Uninstall.Response {
        try await uninstall(id: id, request, idempotencyKey: nil)
    }

    public func uninstall(
        id: Stripe.Connect.AppInstall.ID,
        idempotencyKey: String? = nil
    ) async throws -> Stripe.Connect.AppInstall.Uninstall.Response {
        try await uninstall(id: id, .init(), idempotencyKey: idempotencyKey)
    }

    public func update(
        id: Stripe.Connect.AppInstall.ID,
        _ request: Stripe.Connect.AppInstall.Update.Request
    ) async throws -> Stripe.Connect.AppInstall.Update.Response {
        try await update(id: id, request, idempotencyKey: nil)
    }

    public func update(id: Stripe.Connect.AppInstall.ID, idempotencyKey: String? = nil) async throws -> Stripe.Connect.AppInstall.Update.Response {
        try await update(id: id, .init(), idempotencyKey: idempotencyKey)
    }
}
