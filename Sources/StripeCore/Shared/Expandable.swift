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

/// A field Stripe sends as an ID, or as the whole object when the request expands it.
///
/// The property is the ID either way, and its projection is the object when it was expanded:
///
/// ```swift
/// charge.customer          // "cus_123"
/// charge.$customer?.email  // "ada@example.com" after expand: ["customer"], otherwise nil
/// ```
///
/// `Reference` is a placeholder for the object's type, so that the module declaring the property
/// need not depend on the one modelling the object. See ``Stripe/Resource``.
@propertyWrapper
public struct Expandable<Reference>: Codable, Hashable, Sendable {
    private enum State: Hashable, Sendable {
        case empty
        case id(String)
        case expanded(id: String?, Stripe.Resource<Reference>)
    }

    /// The one field every expandable object has.
    private struct Identified: Decodable {
        let id: String?
    }

    private let state: State

    public init() {
        self.state = .empty
    }

    public init(id: String?) {
        self.state = id.map(State.id) ?? .empty
    }

    /// The object's ID, whether or not it was expanded.
    public var wrappedValue: String? {
        switch state {
        case .empty: nil
        case .id(let id): id
        case .expanded(let id, _): id
        }
    }

    /// The object, when the request expanded it.
    public var projectedValue: Stripe.Resource<Reference>? {
        if case .expanded(_, let resource) = state { resource } else { nil }
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if container.decodeNil() {
            self.state = .empty
        } else if let id = try? container.decode(String.self) {
            self.state = .id(id)
        } else {
            let id = try container.decode(Identified.self).id
            self.state = .expanded(id: id, try container.decode(Stripe.Resource<Reference>.self))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch state {
        case .empty: try container.encodeNil()
        case .id(let id): try container.encode(id)
        case .expanded(_, let resource): try container.encode(resource)
        }
    }
}

/// An array Stripe sends as IDs, or as whole objects when the request expands it.
@propertyWrapper
public struct ExpandableCollection<Reference>: Codable, Hashable, Sendable {
    private let items: [Expandable<Reference>]?

    public init() {
        self.items = nil
    }

    public init(ids: [String]?) {
        self.items = ids?.map { Expandable(id: $0) }
    }

    /// The objects' IDs, whether or not they were expanded.
    public var wrappedValue: [String]? {
        items?.compactMap(\.wrappedValue)
    }

    /// The objects, when the request expanded them.
    public var projectedValue: [Stripe.Resource<Reference>]? {
        let resources = items?.compactMap(\.projectedValue) ?? []
        return resources.isEmpty ? nil : resources
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        self.items = container.decodeNil() ? nil : try container.decode([Expandable<Reference>].self)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        if let items { try container.encode(items) } else { try container.encodeNil() }
    }
}

// An absent key reads as an empty wrapper, the treatment a plain optional property gets.
extension KeyedDecodingContainer {
    public func decode<R>(_ type: Expandable<R>.Type, forKey key: Key) throws -> Expandable<R> {
        try decodeIfPresent(type, forKey: key) ?? Expandable()
    }

    public func decode<R>(_ type: ExpandableCollection<R>.Type, forKey key: Key) throws -> ExpandableCollection<R> {
        try decodeIfPresent(type, forKey: key) ?? ExpandableCollection()
    }
}
