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
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Checkout.Session {
    /// A line item.
    public struct LineItem: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        public var adjustableQuantity: AdjustableQuantity?
        /// Total discount amount applied.
        public var amountDiscount: Int?
        /// Total before any discounts or taxes are applied.
        public var amountSubtotal: Int?
        /// Total tax amount applied.
        public var amountTax: Int?
        /// Total after discounts and taxes.
        public var amountTotal: Int?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// An arbitrary string attached to the object.
        public var description: String?
        /// The discounts applied to the line item.
        public var discounts: [Stripe.Shared.Discounts]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The price used to generate the line item.
        @Boxed public var price: Stripe.Products.Price?
        /// The quantity of products being purchased.
        public var quantity: Int?
        /// The taxes applied to the line item.
        public var taxes: [Stripe.Shared.Taxes]?

        public init(
            id: ID,
            object: String,
            adjustableQuantity: AdjustableQuantity? = nil,
            amountDiscount: Int? = nil,
            amountSubtotal: Int? = nil,
            amountTax: Int? = nil,
            amountTotal: Int? = nil,
            currency: Stripe.Currency? = nil,
            description: String? = nil,
            discounts: [Stripe.Shared.Discounts]? = nil,
            metadata: [String: String]? = nil,
            price: Stripe.Products.Price? = nil,
            quantity: Int? = nil,
            taxes: [Stripe.Shared.Taxes]? = nil
        ) {
            self.id = id
            self.object = object
            self.adjustableQuantity = adjustableQuantity
            self.amountDiscount = amountDiscount
            self.amountSubtotal = amountSubtotal
            self.amountTax = amountTax
            self.amountTotal = amountTotal
            self.currency = currency
            self.description = description
            self.discounts = discounts
            self.metadata = metadata
            self._price = Boxed(wrappedValue: price)
            self.quantity = quantity
            self.taxes = taxes
        }

        public struct AdjustableQuantity: Codable, Hashable, Sendable {
            public var enabled: Bool?
            public var maximum: Int?
            public var minimum: Int?

            public init(
                enabled: Bool? = nil,
                maximum: Int? = nil,
                minimum: Int? = nil
            ) {
                self.enabled = enabled
                self.maximum = maximum
                self.minimum = minimum
            }
        }
    }
}

extension Stripe.Ref.Item: Stripe.ResourceReference {
    public typealias Model = Stripe.Checkout.Session.LineItem
}
