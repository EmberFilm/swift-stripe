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

extension Stripe.Products.TrialOffer {
    public enum Create {}
    public enum List {}
    public enum Retrieve {}
    public enum Update {}
}

// POST /v1/product_catalog/trial_offers
extension Stripe.Products.TrialOffer.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// Whether the trial offer can be used for new subscriptions.
        public var active: Bool?
        /// Duration of one service period of the trial.
        public var duration: Duration
        /// Define behavior that occurs at the end of the trial.
        public var endBehavior: EndBehavior
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A brief description of the trial offer, hidden from customers.
        public var nickname: String?
        /// Price configuration during the trial period (amount, billing scheme, etc).
        public var price: String

        public init(
            active: Bool? = nil,
            duration: Duration,
            endBehavior: EndBehavior,
            expand: [String]? = nil,
            nickname: String? = nil,
            price: String
        ) {
            self.active = active
            self.duration = duration
            self.endBehavior = endBehavior
            self.expand = expand
            self.nickname = nickname
            self.price = price
        }

        /// Duration of one service period of the trial.
        public struct Duration: Codable, Hashable, Sendable {
            /// The relative duration of the trial period computed as the number of recurring price intervals.
            public var relative: Relative?
            /// Specifies how the trial offer duration is determined.
            public var `type`: String

            public init(
                relative: Relative? = nil,
                `type`: String
            ) {
                self.relative = relative
                self.`type` = `type`
            }

            /// The relative duration of the trial period computed as the number of recurring price intervals.
            public struct Relative: Codable, Hashable, Sendable {
                /// The number of recurring price's interval to apply for the trial period.
                public var iterations: Int

                public init(
                    iterations: Int
                ) {
                    self.iterations = iterations
                }
            }
        }

        /// Define behavior that occurs at the end of the trial.
        public struct EndBehavior: Codable, Hashable, Sendable {
            /// The transition to apply when the trial offer ends.
            public var transition: Transition

            public init(
                transition: Transition
            ) {
                self.transition = transition
            }

            /// The transition to apply when the trial offer ends.
            public struct Transition: Codable, Hashable, Sendable {
                /// The price to transition the recurring item to when the trial offer ends.
                public var price: String

                public init(
                    price: String
                ) {
                    self.price = price
                }
            }
        }
    }

    public typealias Response = Stripe.Products.TrialOffer
}

// GET /v1/product_catalog/trial_offers
extension Stripe.Products.TrialOffer.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Only return trial offers that are active (`true`) or archived (`false`).
        public var active: Bool?
        /// Only return trial offers that were created during the given date interval.
        public var created: Stripe.RangeQuery?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// Only return trial offers that reference these prices (during the trial period).
        public var prices: [String]?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            active: Bool? = nil,
            created: Stripe.RangeQuery? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            prices: [String]? = nil,
            startingAfter: String? = nil
        ) {
            self.active = active
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.prices = prices
            self.startingAfter = startingAfter
        }
    }

    public typealias Response = Stripe.Page<Stripe.Products.TrialOffer>
}

// GET /v1/product_catalog/trial_offers/{id}
extension Stripe.Products.TrialOffer.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Products.TrialOffer
}

// POST /v1/product_catalog/trial_offers/{id}
extension Stripe.Products.TrialOffer.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// Whether the trial offer can be used for new purchases.
        public var active: Bool?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            active: Bool? = nil,
            expand: [String]? = nil
        ) {
            self.active = active
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Products.TrialOffer
}
