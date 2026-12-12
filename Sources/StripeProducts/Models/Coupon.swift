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
    /// A coupon defines a fixed or custom discount.
    public struct Coupon: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Amount (in the `currency` specified) that will be taken off the subtotal of any invoices for this customer.
        public var amountOff: Int?
        public var appliesTo: AppliesTo?
        /// Time at which the object was created.
        public var created: Date?
        /// If `amount_off` has been set, the three-letter ISO code for the currency of the amount to take off.
        public var currency: Stripe.Currency?
        /// Coupons defined in each available currency option.
        public var currencyOptions: [String: CurrencyOptions]?
        /// One of `forever`, `once`, or `repeating`.
        public var duration: Duration?
        /// If `duration` is `repeating`, the number of months the coupon applies.
        public var durationInMonths: Int?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Maximum number of times this coupon can be redeemed, in total, across all customers, before it is no longer valid.
        public var maxRedemptions: Int?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Name of the coupon displayed to customers on for instance invoices or receipts.
        public var name: String?
        /// Percent that will be taken off the subtotal of any invoices for this customer for the duration of the coupon.
        public var percentOff: Double?
        /// Date after which the coupon can no longer be redeemed.
        public var redeemBy: Date?
        /// Number of times this coupon has been applied to a customer.
        public var timesRedeemed: Int?
        /// Taking account of the above properties, whether this coupon can still be applied to a customer.
        public var valid: Bool?

        public init(
            id: ID,
            object: String,
            amountOff: Int? = nil,
            appliesTo: AppliesTo? = nil,
            created: Date? = nil,
            currency: Stripe.Currency? = nil,
            currencyOptions: [String: CurrencyOptions]? = nil,
            duration: Duration? = nil,
            durationInMonths: Int? = nil,
            livemode: Bool? = nil,
            maxRedemptions: Int? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            percentOff: Double? = nil,
            redeemBy: Date? = nil,
            timesRedeemed: Int? = nil,
            valid: Bool? = nil
        ) {
            self.id = id
            self.object = object
            self.amountOff = amountOff
            self.appliesTo = appliesTo
            self.created = created
            self.currency = currency
            self.currencyOptions = currencyOptions
            self.duration = duration
            self.durationInMonths = durationInMonths
            self.livemode = livemode
            self.maxRedemptions = maxRedemptions
            self.metadata = metadata
            self.name = name
            self.percentOff = percentOff
            self.redeemBy = redeemBy
            self.timesRedeemed = timesRedeemed
            self.valid = valid
        }

        /// One of `forever`, `once`, or `repeating`.
        public enum Duration: String, Codable, Hashable, Sendable {
            case forever
            case once
            case repeating
        }

        public struct AppliesTo: Codable, Hashable, Sendable {
            /// A list of product IDs this coupon applies to.
            public var products: [String]?

            public init(
                products: [String]? = nil
            ) {
                self.products = products
            }
        }

        public struct CurrencyOptions: Codable, Hashable, Sendable {
            /// Amount (in the `currency` specified) that will be taken off the subtotal of any invoices for this customer.
            public var amountOff: Int?

            public init(
                amountOff: Int? = nil
            ) {
                self.amountOff = amountOff
            }
        }
    }
}

extension Stripe.Ref.Coupon: Stripe.ResourceReference {
    public typealias Model = Stripe.Products.Coupon
}
