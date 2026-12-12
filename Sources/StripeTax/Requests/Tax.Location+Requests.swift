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
import StripeIssuing
import StripeModels

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Tax.Location {
    public enum Create {}
    public enum List {}
    public enum Retrieve {}
}

// POST /v1/tax/locations
extension Stripe.Tax.Location.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// The physical address of the tax location.
        public var address: Address
        /// Details to identify the tax location by its venue, types of events held, or available services, such as.
        public var description: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The type of tax location.
        public var `type`: String

        public init(
            address: Address,
            description: String? = nil,
            expand: [String]? = nil,
            `type`: String
        ) {
            self.address = address
            self.description = description
            self.expand = expand
            self.`type` = `type`
        }

        /// The physical address of the tax location.
        public struct Address: Codable, Hashable, Sendable {
            /// City, district, suburb, town, or village.
            public var city: String?
            /// Two-letter country code (ISO 3166-1 alpha-2).
            public var country: String
            /// Address line 1, such as the street, PO Box, or company name.
            public var line1: String?
            /// Address line 2, such as the apartment, suite, unit, or building.
            public var line2: String?
            /// ZIP or postal code.
            public var postalCode: String?
            /// State/province as an ISO 3166-2 subdivision code, without country prefix, such as "NY" or "TX".
            public var state: String?

            public init(
                city: String? = nil,
                country: String,
                line1: String? = nil,
                line2: String? = nil,
                postalCode: String? = nil,
                state: String? = nil
            ) {
                self.city = city
                self.country = country
                self.line1 = line1
                self.line2 = line2
                self.postalCode = postalCode
                self.state = state
            }
        }
    }

    public typealias Response = Stripe.Tax.Location
}

// GET /v1/tax/locations
extension Stripe.Tax.Location.List {
    public struct Request: Codable, Hashable, Sendable {
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?
        /// Type of the tax location.
        public var `type`: String

        public init(
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil,
            `type`: String
        ) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.`type` = `type`
        }
    }

    public typealias Response = Stripe.Page<Stripe.Tax.Location>
}

// GET /v1/tax/locations/{location}
extension Stripe.Tax.Location.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Tax.Location
}
