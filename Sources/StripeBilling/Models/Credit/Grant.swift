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

extension Stripe.Billing.Credit {
    /// A credit grant is an API resource that documents the allocation of some billing credits to a customer.
    public struct Grant: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        public var amount: Stripe.Shared.BillingCreditGrantsResourceAmount?
        public var applicabilityConfig: ApplicabilityConfig?
        /// The category of this credit grant.
        public var category: Category?
        /// Time at which the object was created.
        public var created: Date?
        /// ID of the customer receiving the billing credits.
        @Expandable<Stripe.Ref.Customer> public var customer: String?
        /// ID of the account representing the customer receiving the billing credits.
        public var customerAccount: String?
        /// The time when the billing credits become effective-when they're eligible for use.
        public var effectiveAt: Date?
        /// The time when the billing credits expire.
        public var expiresAt: Date?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// A descriptive name shown in dashboard.
        public var name: String?
        /// The priority for applying this credit grant.
        public var priority: Int?
        /// ID of the test clock this credit grant belongs to.
        @Expandable<Stripe.Ref.TestHelpersTestClock> public var testClock: String?
        /// Time at which the object was last updated.
        public var updated: Date?
        /// The time when this credit grant was voided.
        public var voidedAt: Date?

        public init(
            id: ID,
            object: String,
            amount: Stripe.Shared.BillingCreditGrantsResourceAmount? = nil,
            applicabilityConfig: ApplicabilityConfig? = nil,
            category: Category? = nil,
            created: Date? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            effectiveAt: Date? = nil,
            expiresAt: Date? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            priority: Int? = nil,
            testClock: String? = nil,
            updated: Date? = nil,
            voidedAt: Date? = nil
        ) {
            self.id = id
            self.object = object
            self.amount = amount
            self.applicabilityConfig = applicabilityConfig
            self.category = category
            self.created = created
            self._customer = Expandable(id: customer)
            self.customerAccount = customerAccount
            self.effectiveAt = effectiveAt
            self.expiresAt = expiresAt
            self.livemode = livemode
            self.metadata = metadata
            self.name = name
            self.priority = priority
            self._testClock = Expandable(id: testClock)
            self.updated = updated
            self.voidedAt = voidedAt
        }

        /// The category of this credit grant.
        public enum Category: String, Codable, Hashable, Sendable {
            case paid
            case promotional
        }

        public struct ApplicabilityConfig: Codable, Hashable, Sendable {
            public var scope: Scope?

            public init(
                scope: Scope? = nil
            ) {
                self.scope = scope
            }

            public struct Scope: Codable, Hashable, Sendable {
                /// The price type that credit grants can apply to.
                public var priceType: String?
                /// The prices that credit grants can apply to.
                public var prices: [Prices]?

                public init(
                    priceType: String? = nil,
                    prices: [Prices]? = nil
                ) {
                    self.priceType = priceType
                    self.prices = prices
                }

                public struct Prices: Codable, Hashable, Sendable, Identifiable {
                    public typealias ID = String
                    public let id: ID

                    public init(
                        id: ID
                    ) {
                        self.id = id
                    }
                }
            }
        }
    }
}

extension Stripe.Ref.BillingCreditGrant: Stripe.ResourceReference {
    public typealias Model = Stripe.Billing.Credit.Grant
}
