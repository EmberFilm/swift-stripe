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
import StripeEntitlements

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Products {
    /// Products describe the specific goods or services you offer to your customers.
    public struct Product: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Whether the product is currently available for purchase.
        public var active: Bool?
        /// Time at which the object was created.
        public var created: Date?
        /// The ID of the Price object that is the default price for this product.
        @Expandable<Stripe.Ref.Price> public var defaultPrice: String?
        /// The product's description, meant to be displayable to the customer.
        public var description: String?
        /// A list of up to 8 URLs of images for this product, meant to be displayable to the customer.
        public var images: [String]?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// A list of up to 15 marketing features for this product.
        public var marketingFeatures: [MarketingFeatures]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The product's name, meant to be displayable to the customer.
        public var name: String?
        /// The dimensions of this product for shipping purposes.
        public var packageDimensions: PackageDimensions?
        /// Whether this product is shipped (i.e., physical goods).
        public var shippable: Bool?
        /// Extra information about a product which will appear on your customer's credit card statement.
        public var statementDescriptor: String?
        /// A tax code ID.
        @Expandable<Stripe.Ref.TaxCode> public var taxCode: String?
        /// Tax details for this product, including the tax code and an optional performance location.
        public var taxDetails: TaxDetails?
        /// The type of the product.
        public var `type`: Type?
        /// A label that represents units of this product.
        public var unitLabel: String?
        /// Time at which the object was last updated.
        public var updated: Date?
        /// A URL of a publicly-accessible webpage for this product.
        public var url: String?

        public init(
            id: ID,
            object: String,
            active: Bool? = nil,
            created: Date? = nil,
            defaultPrice: String? = nil,
            description: String? = nil,
            images: [String]? = nil,
            livemode: Bool? = nil,
            marketingFeatures: [MarketingFeatures]? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            packageDimensions: PackageDimensions? = nil,
            shippable: Bool? = nil,
            statementDescriptor: String? = nil,
            taxCode: String? = nil,
            taxDetails: TaxDetails? = nil,
            `type`: Type? = nil,
            unitLabel: String? = nil,
            updated: Date? = nil,
            url: String? = nil
        ) {
            self.id = id
            self.object = object
            self.active = active
            self.created = created
            self._defaultPrice = Expandable(id: defaultPrice)
            self.description = description
            self.images = images
            self.livemode = livemode
            self.marketingFeatures = marketingFeatures
            self.metadata = metadata
            self.name = name
            self.packageDimensions = packageDimensions
            self.shippable = shippable
            self.statementDescriptor = statementDescriptor
            self._taxCode = Expandable(id: taxCode)
            self.taxDetails = taxDetails
            self.`type` = `type`
            self.unitLabel = unitLabel
            self.updated = updated
            self.url = url
        }

        /// The type of the product.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case good
            case service
        }

        public struct MarketingFeatures: Codable, Hashable, Sendable {
            /// Optional text that describes what a customer loses by canceling, shown for this marketing feature in the Customer.
            public var lossMessage: String?
            /// The marketing feature name.
            public var name: String?

            public init(
                lossMessage: String? = nil,
                name: String? = nil
            ) {
                self.lossMessage = lossMessage
                self.name = name
            }
        }

        public struct PackageDimensions: Codable, Hashable, Sendable {
            /// Height, in inches.
            public var height: Double?
            /// Length, in inches.
            public var length: Double?
            /// Weight, in ounces.
            public var weight: Double?
            /// Width, in inches.
            public var width: Double?

            public init(
                height: Double? = nil,
                length: Double? = nil,
                weight: Double? = nil,
                width: Double? = nil
            ) {
                self.height = height
                self.length = length
                self.weight = weight
                self.width = width
            }
        }

        /// Tax details contains information about the data that was used to calculate taxes.
        public struct TaxDetails: Codable, Hashable, Sendable {
            /// The ID of a tax location with type `performance`, representing where the performance takes place.
            public var performanceLocation: String?
            /// A tax code ID.
            public var taxCode: String?

            public init(
                performanceLocation: String? = nil,
                taxCode: String? = nil
            ) {
                self.performanceLocation = performanceLocation
                self.taxCode = taxCode
            }
        }
    }
}

extension Stripe.Ref.Product: Stripe.ResourceReference {
    public typealias Model = Stripe.Products.Product
}
