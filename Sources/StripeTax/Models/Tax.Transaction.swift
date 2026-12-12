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
    /// A Tax Transaction records the tax collected from or refunded to your customer.
    public struct Transaction: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: String?
        /// The ID of an existing Customer used for the resource.
        public var customer: String?
        public var customerDetails: Stripe.Shared.CustomerDetails?
        /// The tax collected or refunded, by line item.
        public var lineItems: LineItems?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The Unix timestamp representing when the tax liability is assumed or reduced.
        public var postedAt: Date?
        /// A custom unique identifier, such as 'myOrder_123'.
        public var reference: String?
        /// If `type=reversal`, contains information about what was reversed.
        public var reversal: Reversal?
        /// The details of the ship from location, such as the address.
        public var shipFromDetails: Stripe.Shared.ShipFromDetails?
        /// The shipping cost details for the transaction.
        public var shippingCost: ShippingCost?
        /// The calculation uses the tax rules and rates that are in effect at this timestamp.
        public var taxDate: Date?
        /// If `reversal`, this transaction reverses an earlier transaction.
        public var `type`: Type?

        public init(
            id: ID,
            object: String,
            created: Date? = nil,
            currency: String? = nil,
            customer: String? = nil,
            customerDetails: Stripe.Shared.CustomerDetails? = nil,
            lineItems: LineItems? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            postedAt: Date? = nil,
            reference: String? = nil,
            reversal: Reversal? = nil,
            shipFromDetails: Stripe.Shared.ShipFromDetails? = nil,
            shippingCost: ShippingCost? = nil,
            taxDate: Date? = nil,
            `type`: Type? = nil
        ) {
            self.id = id
            self.object = object
            self.created = created
            self.currency = currency
            self.customer = customer
            self.customerDetails = customerDetails
            self.lineItems = lineItems
            self.livemode = livemode
            self.metadata = metadata
            self.postedAt = postedAt
            self.reference = reference
            self.reversal = reversal
            self.shipFromDetails = shipFromDetails
            self.shippingCost = shippingCost
            self.taxDate = taxDate
            self.`type` = `type`
        }

        /// If `reversal`, this transaction reverses an earlier transaction.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case reversal
            case transaction
        }

        /// The tax collected or refunded, by line item.
        public struct LineItems: Codable, Hashable, Sendable {
            /// String representing the object's type.
            public let object: String
            /// Details about each object.
            public var data: [Stripe.Tax.TransactionLineItem]?
            /// True if this list has another page of items after this one that can be fetched.
            public var hasMore: Bool?
            /// The URL where this list can be accessed.
            public var url: String?

            public init(
                object: String,
                data: [Stripe.Tax.TransactionLineItem]? = nil,
                hasMore: Bool? = nil,
                url: String? = nil
            ) {
                self.object = object
                self.data = data
                self.hasMore = hasMore
                self.url = url
            }
        }

        public struct Reversal: Codable, Hashable, Sendable {
            /// The `id` of the reversed `Transaction` object.
            public var originalTransaction: String?

            public init(
                originalTransaction: String? = nil
            ) {
                self.originalTransaction = originalTransaction
            }
        }

        public struct ShippingCost: Codable, Hashable, Sendable {
            /// The shipping amount in the smallest currency unit.
            public var amount: Int?
            /// The amount of tax calculated for shipping, in the smallest currency unit.
            public var amountTax: Int?
            /// The ID of an existing ShippingRate.
            public var shippingRate: String?
            /// Specifies whether the `amount` includes taxes.
            public var taxBehavior: TaxBehavior?
            /// Detailed account of taxes relevant to shipping cost.
            public var taxBreakdown: [Stripe.Shared.TaxBreakdown]?
            /// The tax code ID used for shipping.
            public var taxCode: String?

            public init(
                amount: Int? = nil,
                amountTax: Int? = nil,
                shippingRate: String? = nil,
                taxBehavior: TaxBehavior? = nil,
                taxBreakdown: [Stripe.Shared.TaxBreakdown]? = nil,
                taxCode: String? = nil
            ) {
                self.amount = amount
                self.amountTax = amountTax
                self.shippingRate = shippingRate
                self.taxBehavior = taxBehavior
                self.taxBreakdown = taxBreakdown
                self.taxCode = taxCode
            }

            /// Specifies whether the `amount` includes taxes.
            public enum TaxBehavior: String, Codable, Hashable, Sendable {
                case exclusive
                case inclusive
            }
        }
    }
}

extension Stripe.Ref.TaxTransaction: Stripe.ResourceReference {
    public typealias Model = Stripe.Tax.Transaction
}
