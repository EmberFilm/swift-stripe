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

import StripeCore

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

/// You can configure webhook endpoints via the API to be notified about events that happen in your Stripe account or.
public struct Webhook: Codable, Hashable, Sendable, Identifiable {
    public typealias ID = String
    public let id: ID
    /// String representing the object's type.
    public let object: String
    /// The API version that events are rendered as for this webhook endpoint.
    public var apiVersion: String?
    /// The ID of the associated Connect application.
    public var application: String?
    /// Time at which the object was created.
    public var created: Date?
    /// An optional description of what the webhook is used for.
    public var description: String?
    /// The list of events to enable for this endpoint.
    public var enabledEvents: [String]?
    /// If the object exists in live mode, the value is `true`.
    public var livemode: Bool?
    /// Set of key-value pairs that you can attach to an object.
    public var metadata: [String: String]?
    /// The endpoint's secret, used to generate webhook signatures.
    public var secret: String?
    /// The status of the webhook.
    public var status: String?
    /// The URL of the webhook endpoint.
    public var url: String?

    public init(
        id: ID,
        object: String,
        apiVersion: String? = nil,
        application: String? = nil,
        created: Date? = nil,
        description: String? = nil,
        enabledEvents: [String]? = nil,
        livemode: Bool? = nil,
        metadata: [String: String]? = nil,
        secret: String? = nil,
        status: String? = nil,
        url: String? = nil
    ) {
        self.id = id
        self.object = object
        self.apiVersion = apiVersion
        self.application = application
        self.created = created
        self.description = description
        self.enabledEvents = enabledEvents
        self.livemode = livemode
        self.metadata = metadata
        self.secret = secret
        self.status = status
        self.url = url
    }
}

extension Stripe.Ref.WebhookEndpoint: Stripe.ResourceReference {
    public typealias Model = StripeWebhooks.Webhook
}
