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
    /// Trial offers let you define free or paid introductory pricing for a subscription item.
    public struct TrialOffer: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Whether the trial offer is active.
        public var active: Bool?
        public var duration: Duration?
        public var endBehavior: EndBehavior?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// A brief description of the trial offer, hidden from customers.
        public var nickname: String?
        /// The price during the trial offer.
        @Expandable<Stripe.Ref.Price> public var price: String?

        public init(
            id: ID,
            object: String,
            active: Bool? = nil,
            duration: Duration? = nil,
            endBehavior: EndBehavior? = nil,
            livemode: Bool? = nil,
            nickname: String? = nil,
            price: String? = nil
        ) {
            self.id = id
            self.object = object
            self.active = active
            self.duration = duration
            self.endBehavior = endBehavior
            self.livemode = livemode
            self.nickname = nickname
            self._price = Expandable(id: price)
        }

        public struct Duration: Codable, Hashable, Sendable {
            public var relative: Relative?
            /// The type of trial offer duration.
            public var `type`: String?

            public init(
                relative: Relative? = nil,
                `type`: String? = nil
            ) {
                self.relative = relative
                self.`type` = `type`
            }

            public struct Relative: Codable, Hashable, Sendable {
                /// The number of iterations of the price's interval for this trial offer.
                public var iterations: Int?

                public init(
                    iterations: Int? = nil
                ) {
                    self.iterations = iterations
                }
            }
        }

        public struct EndBehavior: Codable, Hashable, Sendable {
            public var transition: Transition?
            /// The type of behavior when the trial offer ends.
            public var `type`: String?

            public init(
                transition: Transition? = nil,
                `type`: String? = nil
            ) {
                self.transition = transition
                self.`type` = `type`
            }

            public struct Transition: Codable, Hashable, Sendable {
                /// The new price to use at the end of the trial offer period.
                @Expandable<Stripe.Ref.Price> public var price: String?

                public init(
                    price: String? = nil
                ) {
                    self._price = Expandable(id: price)
                }
            }
        }
    }
}

extension Stripe.Ref.ProductCatalogTrialOffer: Stripe.ResourceReference {
    public typealias Model = Stripe.Products.TrialOffer
}
