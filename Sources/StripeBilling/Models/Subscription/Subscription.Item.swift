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

import StripeCheckout
import StripeCore
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Billing.Subscription {
    /// Subscription items allow you to create customer subscriptions with more than one plan, making it easy to represent.
    public struct Item: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The time period the subscription item has been billed for.
        public var billedUntil: Date?
        /// Define thresholds at which an invoice will be sent, and the related subscription advanced to a new billing period.
        public var billingThresholds: Stripe.Shared.SubscriptionItemBillingThresholds?
        /// Time at which the object was created.
        public var created: Int?
        /// The end time of this subscription item's current billing period.
        public var currentPeriodEnd: Date?
        /// The start time of this subscription item's current billing period.
        public var currentPeriodStart: Date?
        /// The current trial that is applied to this subscription item.
        public var currentTrial: CurrentTrial?
        /// The discounts applied to the subscription item.
        @ExpandableCollection<Stripe.Ref.Discount> public var discounts: [String]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        @Boxed public var plan: Stripe.Billing.Plan?
        @Boxed public var price: Stripe.Products.Price?
        /// The quantity of the plan to which the customer should be subscribed.
        public var quantity: Int?
        /// The `subscription` this `subscription_item` belongs to.
        public var subscription: String?
        /// The tax rates which apply to this `subscription_item`.
        public var taxRates: [Stripe.Tax.Rate]?

        public init(
            id: ID,
            object: String,
            billedUntil: Date? = nil,
            billingThresholds: Stripe.Shared.SubscriptionItemBillingThresholds? = nil,
            created: Int? = nil,
            currentPeriodEnd: Date? = nil,
            currentPeriodStart: Date? = nil,
            currentTrial: CurrentTrial? = nil,
            discounts: [String]? = nil,
            metadata: [String: String]? = nil,
            plan: Stripe.Billing.Plan? = nil,
            price: Stripe.Products.Price? = nil,
            quantity: Int? = nil,
            subscription: String? = nil,
            taxRates: [Stripe.Tax.Rate]? = nil
        ) {
            self.id = id
            self.object = object
            self.billedUntil = billedUntil
            self.billingThresholds = billingThresholds
            self.created = created
            self.currentPeriodEnd = currentPeriodEnd
            self.currentPeriodStart = currentPeriodStart
            self.currentTrial = currentTrial
            self._discounts = ExpandableCollection(ids: discounts)
            self.metadata = metadata
            self._plan = Boxed(wrappedValue: plan)
            self._price = Boxed(wrappedValue: price)
            self.quantity = quantity
            self.subscription = subscription
            self.taxRates = taxRates
        }

        /// The current trial attached to the subscription item.
        public struct CurrentTrial: Codable, Hashable, Sendable {
            /// The time the current trial ends.
            public var endDate: Date?
            /// The time the current trial started.
            public var startDate: Date?
            /// The Trial Offer ID applied to the subscription item.
            public var trialOffer: String?

            public init(
                endDate: Date? = nil,
                startDate: Date? = nil,
                trialOffer: String? = nil
            ) {
                self.endDate = endDate
                self.startDate = startDate
                self.trialOffer = trialOffer
            }
        }
    }
}

extension Stripe.Ref.SubscriptionItem: Stripe.ResourceReference {
    public typealias Model = Stripe.Billing.Subscription.Item
}
