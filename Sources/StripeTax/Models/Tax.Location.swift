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

extension Stripe.Tax {
    /// Tax locations represent venues for services, tickets, or other product types.
    public struct Location: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        public var address: Address?
        /// A descriptive text providing additional context about the tax location.
        public var description: String?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The type of tax location to be defined.
        public var `type`: String?

        public init(
            id: ID,
            object: String,
            address: Address? = nil,
            description: String? = nil,
            livemode: Bool? = nil,
            `type`: String? = nil
        ) {
            self.id = id
            self.object = object
            self.address = address
            self.description = description
            self.livemode = livemode
            self.`type` = `type`
        }
    }
}

extension Stripe.Ref.TaxLocation: Stripe.ResourceReference {
    public typealias Model = Stripe.Tax.Location
}
