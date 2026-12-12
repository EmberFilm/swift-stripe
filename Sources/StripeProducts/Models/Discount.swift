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
    /// A discount represents the actual application of a coupon or promotion code.
    public struct Discount: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The Checkout session that this coupon is applied to, if it is applied to a particular session in payment mode.
        public var checkoutSession: String?
        /// The ID of the customer associated with this discount.
        @Expandable<Stripe.Ref.Customer> public var customer: String?
        /// The ID of the account representing the customer associated with this discount.
        public var customerAccount: String?
        /// If the coupon has a duration of `repeating`, the date that this discount will end.
        public var end: Date?
        /// The invoice that the discount's coupon was applied to, if it was applied directly to a particular invoice.
        public var invoice: String?
        /// The invoice item `id` (or invoice line item `id` for invoice line items of type='subscription') that the discount's.
        public var invoiceItem: String?
        /// The promotion code applied to create this discount.
        @Expandable<Stripe.Ref.PromotionCode> public var promotionCode: String?
        @Boxed public var source: Source?
        /// Date that the coupon was applied.
        public var start: Date?
        /// The subscription that this coupon is applied to, if it is applied to a particular subscription.
        public var subscription: String?
        /// The subscription item that this coupon is applied to, if it is applied to a particular subscription item.
        public var subscriptionItem: String?

        public init(
            id: ID,
            object: String,
            checkoutSession: String? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            end: Date? = nil,
            invoice: String? = nil,
            invoiceItem: String? = nil,
            promotionCode: String? = nil,
            source: Source? = nil,
            start: Date? = nil,
            subscription: String? = nil,
            subscriptionItem: String? = nil
        ) {
            self.id = id
            self.object = object
            self.checkoutSession = checkoutSession
            self._customer = Expandable(id: customer)
            self.customerAccount = customerAccount
            self.end = end
            self.invoice = invoice
            self.invoiceItem = invoiceItem
            self._promotionCode = Expandable(id: promotionCode)
            self._source = Boxed(wrappedValue: source)
            self.start = start
            self.subscription = subscription
            self.subscriptionItem = subscriptionItem
        }

        public struct Source: Codable, Hashable, Sendable {
            /// The coupon that was redeemed to create this discount.
            @Expandable<Stripe.Ref.Coupon> public var coupon: String?
            /// The source type of the discount.
            public var `type`: String?

            public init(
                coupon: String? = nil,
                `type`: String? = nil
            ) {
                self._coupon = Expandable(id: coupon)
                self.`type` = `type`
            }
        }
    }
}

extension Stripe.Ref.Discount: Stripe.ResourceReference {
    public typealias Model = Stripe.Products.Discount
}
