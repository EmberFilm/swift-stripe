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

// https://docs.stripe.com/api/events/object.md

extension Stripe {
    public enum Events {}
}

extension Stripe.Events {
    /// A snapshot event, as delivered to a webhook endpoint or listed from `/v1/events`.
    ///
    /// Decoding is strict about the envelope and about the object it carries — a malformed
    /// payload throws, so a webhook endpoint answers 5xx and Stripe redelivers — but lenient
    /// about novelty: an event type this package does not model leaves `type` nil with the wire
    /// string in `rawType`, and an object it does not model decodes as ``UnknownObject``.
    ///
    /// The payload's shape follows the API version of the webhook endpoint (`apiVersion`), not
    /// the version this package sends on requests. Set the endpoint's version to
    /// ``Stripe/generatedAPIVersion`` so the two agree.
    public struct Event: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public var id: ID
        /// String representing the object's type; always `event`.
        public var object: String
        /// The Stripe API version the payload was rendered with.
        public var apiVersion: String
        public var created: Date
        /// The object the event is about, and what changed.
        public var data: Data
        public var livemode: Bool
        /// Webhooks yet to be successfully delivered for this event.
        public var pendingWebhooks: Int
        /// The event's type, or `nil` for a type newer than this package.
        ///
        /// `rawType` always has it.
        public var type: `Type`?
        /// The event's type as Stripe sent it.
        public var rawType: String
        /// The API request that caused the event, when there was one.
        public var request: Request?
        /// The connected account the event is for, on Connect webhooks.
        public var account: String?
        public var context: String?

        public init(
            id: ID,
            object: String = "event",
            apiVersion: String,
            created: Date,
            data: Data,
            livemode: Bool,
            pendingWebhooks: Int = 0,
            type: `Type`? = nil,
            rawType: String? = nil,
            request: Request? = nil,
            account: String? = nil,
            context: String? = nil
        ) {
            self.id = id
            self.object = object
            self.apiVersion = apiVersion
            self.created = created
            self.data = data
            self.livemode = livemode
            self.pendingWebhooks = pendingWebhooks
            self.type = type
            self.rawType = rawType ?? type?.rawValue ?? ""
            self.request = request
            self.account = account
            self.context = context
        }

        // `rawType` is read from `type`; it is not a wire field.
        private enum CodingKeys: String, CodingKey {
            case id, object, apiVersion, created, data, livemode, pendingWebhooks, type, request, account, context
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.id = try container.decode(ID.self, forKey: .id)
            self.object = try container.decode(String.self, forKey: .object)
            self.apiVersion = try container.decode(String.self, forKey: .apiVersion)
            self.created = try container.decode(Date.self, forKey: .created)
            self.data = try container.decode(Data.self, forKey: .data)
            self.livemode = try container.decode(Bool.self, forKey: .livemode)
            self.pendingWebhooks = try container.decode(Int.self, forKey: .pendingWebhooks)
            self.rawType = try container.decode(String.self, forKey: .type)
            self.type = `Type`(rawValue: rawType)
            self.request = try container.decodeIfPresent(Request.self, forKey: .request)
            self.account = try container.decodeIfPresent(String.self, forKey: .account)
            self.context = try container.decodeIfPresent(String.self, forKey: .context)
        }
    }
}

extension Stripe.Events.Event {
    public struct Data: Codable, Hashable, Sendable {
        /// The object the event is about, at the time of the event.
        ///
        /// Cast it to the type the event carries:
        ///
        /// ```swift
        /// switch event.data.object {
        /// case let session as Stripe.Checkout.Session: …
        /// case let invoice as Stripe.Billing.Invoice: …
        /// default: break
        /// }
        /// ```
        ///
        /// A resource decodes as its own type when the module that models it is part of the
        /// program, and as ``UnknownObject`` otherwise.
        public var object: Stripe.AnyResource
        /// On `*.updated` events, the attributes that changed with their previous values.
        ///
        /// Keyed by wire name and shaped as they are on the object.
        public var previousAttributes: [String: Stripe.JSONValue]?

        public init(object: Stripe.AnyResource, previousAttributes: [String: Stripe.JSONValue]? = nil) {
            self.object = object
            self.previousAttributes = previousAttributes
        }

        private enum CodingKeys: String, CodingKey {
            case object, previousAttributes
        }

        /// The field every Stripe object names its type with.
        private struct Named: Decodable {
            let object: String
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let name = try container.decode(Named.self, forKey: .object).object
            let model = try Stripe.Ref.named(name).flatMap {
                try Stripe.decodeModel(of: $0, from: container.superDecoder(forKey: .object))
            }
            self.object = try model ?? container.decode(UnknownObject.self, forKey: .object)
            self.previousAttributes = try container.decodeIfPresent([String: Stripe.JSONValue].self, forKey: .previousAttributes)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(object, forKey: .object)
            try container.encodeIfPresent(previousAttributes, forKey: .previousAttributes)
        }

        public static func == (lhs: Self, rhs: Self) -> Bool {
            AnyHashable(lhs.object) == AnyHashable(rhs.object) && lhs.previousAttributes == rhs.previousAttributes
        }

        public func hash(into hasher: inout Hasher) {
            hasher.combine(AnyHashable(object))
            hasher.combine(previousAttributes)
        }
    }

    /// An object no module in the program models, kept as Stripe sent it.
    ///
    /// Either it is newer than this package, or its module was not imported.
    public struct UnknownObject: Codable, Hashable, Sendable {
        /// The object's type, from its `object` field.
        public var type: String
        /// The object as Stripe sent it, keyed by wire name.
        public var json: [String: Stripe.JSONValue]

        public init(type: String, json: [String: Stripe.JSONValue] = [:]) {
            self.type = type
            self.json = json
        }

        public init(from decoder: any Decoder) throws {
            self.json = try decoder.singleValueContainer().decode([String: Stripe.JSONValue].self)
            self.type = json["object"]?.stringValue ?? ""
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(json)
        }
    }

    public struct Request: Codable, Hashable, Sendable {
        /// The request that caused the event, if any; `nil` for events Stripe originates.
        public var id: String?
        /// The idempotency key of that request, if it carried one.
        public var idempotencyKey: String?

        public init(id: String? = nil, idempotencyKey: String? = nil) {
            self.id = id
            self.idempotencyKey = idempotencyKey
        }
    }
}
