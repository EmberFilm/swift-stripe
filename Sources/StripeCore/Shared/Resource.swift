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

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe {
    /// Any resource this package models, as its own type behind an existential.
    public typealias AnyResource = any Codable & Hashable & Sendable

    /// Names the model a placeholder in ``Stripe/Ref`` stands for.
    ///
    /// Stripe's resources refer to each other in circles — a charge has a customer, a customer has
    /// a default source, a source has a customer — and modules cannot. So a property refers to a
    /// placeholder declared in `StripeCore`, and the module that owns the resource conforms the
    /// placeholder to this protocol.
    public protocol ResourceReference {
        associatedtype Model: Codable & Hashable & Sendable
    }

    /// A resource that another module models.
    ///
    /// With that module imported, its properties read as though this were the model itself, and
    /// ``value`` is the model:
    ///
    /// ```swift
    /// import StripeCustomers
    ///
    /// charge.$customer?.email
    /// let customer: Stripe.Customers.Customer? = charge.$customer?.value
    /// ```
    ///
    /// The model is decoded with the rest of the response, so one that is malformed throws there. In
    /// a program without the module the JSON is kept as it was sent, and encodes back the same.
    @dynamicMemberLookup
    public struct Resource<Reference>: Codable, Hashable, Sendable {
        private enum Storage: Sendable {
            case model(AnyResource)
            case unmodelled(JSONValue)
        }

        private let storage: Storage

        public init(_ value: Reference.Model) where Reference: ResourceReference {
            self.storage = .model(value)
        }

        public init(from decoder: any Decoder) throws {
            if let model = try Stripe.decodeModel(of: Reference.self, from: decoder) {
                self.storage = .model(model)
            } else {
                self.storage = .unmodelled(try JSONValue(from: decoder))
            }
        }

        public func encode(to encoder: any Encoder) throws {
            switch storage {
            case .model(let model): try model.encode(to: encoder)
            case .unmodelled(let json): try json.encode(to: encoder)
            }
        }

        private var identity: AnyHashable {
            switch storage {
            case .model(let model): AnyHashable(model)
            case .unmodelled(let json): AnyHashable(json)
            }
        }

        public static func == (lhs: Self, rhs: Self) -> Bool { lhs.identity == rhs.identity }
        public func hash(into hasher: inout Hasher) { hasher.combine(identity) }
    }

    /// Decodes the model `reference` stands for, or returns `nil` when no module in the program
    /// models it.
    package static func decodeModel(of reference: Any.Type, from decoder: any Decoder) throws -> AnyResource? {
        func decode<R: ResourceReference>(_: R.Type) throws -> AnyResource { try R.Model(from: decoder) }
        guard let reference = reference as? any ResourceReference.Type else { return nil }
        return try decode(reference)
    }
}

extension Stripe.Resource where Reference: Stripe.ResourceReference {
    /// The model itself.
    public var value: Reference.Model {
        // This is only callable where the conformance is linked, and then decoding found it too.
        guard case .model(let model) = storage, let value = model as? Reference.Model else {
            preconditionFailure("\(Reference.self) was decoded before the module that models it was loaded")
        }
        return value
    }

    public subscript<Value>(dynamicMember keyPath: KeyPath<Reference.Model, Value>) -> Value {
        value[keyPath: keyPath]
    }
}
