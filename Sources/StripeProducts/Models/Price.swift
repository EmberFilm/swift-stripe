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
    /// Prices define the unit cost, currency, and (optional) billing cycle for both recurring and one-time purchases of.
    public struct Price: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Whether the price can be used for new purchases.
        public var active: Bool?
        /// Describes how to compute the price per period.
        public var billingScheme: BillingScheme?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// Prices defined in each available currency option.
        public var currencyOptions: [String: CurrencyOptions]?
        /// When set, provides configuration for the amount to be adjusted by the customer during Checkout Sessions and Payment.
        public var customUnitAmount: CustomUnitAmount?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// A lookup key used to retrieve prices dynamically from a static string.
        public var lookupKey: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// A brief description of the price, hidden from customers.
        public var nickname: String?
        /// The ID of the product this price is associated with.
        @Expandable<Stripe.Ref.Product> public var product: String?
        /// The recurring components of a price such as `interval` and `usage_type`.
        public var recurring: Recurring?
        /// Only required if a default tax behavior) was not provided in the Stripe Tax settings.
        public var taxBehavior: TaxBehavior?
        /// Each element represents a pricing tier.
        public var tiers: [Tiers]?
        /// Defines if the tiering price should be `graduated` or `volume` based.
        public var tiersMode: TiersMode?
        /// Apply a transformation to the reported usage or set quantity before computing the amount billed.
        public var transformQuantity: TransformQuantity?
        /// One of `one_time` or `recurring` depending on whether the price is for a one-time purchase or a recurring.
        public var `type`: Type?
        /// The unit amount in cents (or local equivalent) to be charged, represented as a whole integer if possible.
        public var unitAmount: Int?
        /// The unit amount in cents (or local equivalent) to be charged, represented as a decimal string with at most 12 decimal.
        public var unitAmountDecimal: String?

        public init(
            id: ID,
            object: String,
            active: Bool? = nil,
            billingScheme: BillingScheme? = nil,
            created: Date? = nil,
            currency: Stripe.Currency? = nil,
            currencyOptions: [String: CurrencyOptions]? = nil,
            customUnitAmount: CustomUnitAmount? = nil,
            livemode: Bool? = nil,
            lookupKey: String? = nil,
            metadata: [String: String]? = nil,
            nickname: String? = nil,
            product: String? = nil,
            recurring: Recurring? = nil,
            taxBehavior: TaxBehavior? = nil,
            tiers: [Tiers]? = nil,
            tiersMode: TiersMode? = nil,
            transformQuantity: TransformQuantity? = nil,
            `type`: Type? = nil,
            unitAmount: Int? = nil,
            unitAmountDecimal: String? = nil
        ) {
            self.id = id
            self.object = object
            self.active = active
            self.billingScheme = billingScheme
            self.created = created
            self.currency = currency
            self.currencyOptions = currencyOptions
            self.customUnitAmount = customUnitAmount
            self.livemode = livemode
            self.lookupKey = lookupKey
            self.metadata = metadata
            self.nickname = nickname
            self._product = Expandable(id: product)
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.tiers = tiers
            self.tiersMode = tiersMode
            self.transformQuantity = transformQuantity
            self.`type` = `type`
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }

        /// Describes how to compute the price per period.
        public enum BillingScheme: String, Codable, Hashable, Sendable {
            case perUnit = "per_unit"
            case tiered
        }

        /// Only required if a default tax behavior) was not provided in the Stripe Tax settings.
        public enum TaxBehavior: String, Codable, Hashable, Sendable {
            case exclusive
            case inclusive
            case unspecified
        }

        /// Defines if the tiering price should be `graduated` or `volume` based.
        public enum TiersMode: String, Codable, Hashable, Sendable {
            case graduated
            case volume
        }

        /// One of `one_time` or `recurring` depending on whether the price is for a one-time purchase or a recurring.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case oneTime = "one_time"
            case recurring
        }

        public struct CurrencyOptions: Codable, Hashable, Sendable {
            /// When set, provides configuration for the amount to be adjusted by the customer during Checkout Sessions and Payment.
            public var customUnitAmount: CustomUnitAmount?
            /// Only required if a default tax behavior) was not provided in the Stripe Tax settings.
            public var taxBehavior: TaxBehavior?
            /// Each element represents a pricing tier.
            public var tiers: [Tiers]?
            /// The unit amount in cents (or local equivalent) to be charged, represented as a whole integer if possible.
            public var unitAmount: Int?
            /// The unit amount in cents (or local equivalent) to be charged, represented as a decimal string with at most 12 decimal.
            public var unitAmountDecimal: String?

            public init(
                customUnitAmount: CustomUnitAmount? = nil,
                taxBehavior: TaxBehavior? = nil,
                tiers: [Tiers]? = nil,
                unitAmount: Int? = nil,
                unitAmountDecimal: String? = nil
            ) {
                self.customUnitAmount = customUnitAmount
                self.taxBehavior = taxBehavior
                self.tiers = tiers
                self.unitAmount = unitAmount
                self.unitAmountDecimal = unitAmountDecimal
            }

            /// Only required if a default tax behavior) was not provided in the Stripe Tax settings.
            public enum TaxBehavior: String, Codable, Hashable, Sendable {
                case exclusive
                case inclusive
                case unspecified
            }

            public struct CustomUnitAmount: Codable, Hashable, Sendable {
                /// The maximum unit amount the customer can specify for this item.
                public var maximum: Int?
                /// The minimum unit amount the customer can specify for this item.
                public var minimum: Int?
                /// The starting unit amount which can be updated by the customer.
                public var preset: Int?

                public init(
                    maximum: Int? = nil,
                    minimum: Int? = nil,
                    preset: Int? = nil
                ) {
                    self.maximum = maximum
                    self.minimum = minimum
                    self.preset = preset
                }
            }

            public struct Tiers: Codable, Hashable, Sendable {
                /// Price for the entire tier.
                public var flatAmount: Int?
                /// Same as `flat_amount`, but contains a decimal value with at most 12 decimal places.
                public var flatAmountDecimal: String?
                /// Per unit price for units relevant to the tier.
                public var unitAmount: Int?
                /// Same as `unit_amount`, but contains a decimal value with at most 12 decimal places.
                public var unitAmountDecimal: String?
                /// Up to and including to this quantity will be contained in the tier.
                public var upTo: Int?

                public init(
                    flatAmount: Int? = nil,
                    flatAmountDecimal: String? = nil,
                    unitAmount: Int? = nil,
                    unitAmountDecimal: String? = nil,
                    upTo: Int? = nil
                ) {
                    self.flatAmount = flatAmount
                    self.flatAmountDecimal = flatAmountDecimal
                    self.unitAmount = unitAmount
                    self.unitAmountDecimal = unitAmountDecimal
                    self.upTo = upTo
                }
            }
        }

        public struct CustomUnitAmount: Codable, Hashable, Sendable {
            /// The maximum unit amount the customer can specify for this item.
            public var maximum: Int?
            /// The minimum unit amount the customer can specify for this item.
            public var minimum: Int?
            /// The starting unit amount which can be updated by the customer.
            public var preset: Int?

            public init(
                maximum: Int? = nil,
                minimum: Int? = nil,
                preset: Int? = nil
            ) {
                self.maximum = maximum
                self.minimum = minimum
                self.preset = preset
            }
        }

        public struct Recurring: Codable, Hashable, Sendable {
            /// The frequency at which a subscription is billed.
            public var interval: Interval?
            /// The number of intervals (specified in the `interval` attribute) between subscription billings.
            public var intervalCount: Int?
            /// The meter tracking the usage of a metered price.
            public var meter: String?
            /// Default number of trial days when subscribing a customer to this price using `trial_from_plan=true`.
            public var trialPeriodDays: Int?
            /// Configures how the quantity per period should be determined.
            public var usageType: UsageType?

            public init(
                interval: Interval? = nil,
                intervalCount: Int? = nil,
                meter: String? = nil,
                trialPeriodDays: Int? = nil,
                usageType: UsageType? = nil
            ) {
                self.interval = interval
                self.intervalCount = intervalCount
                self.meter = meter
                self.trialPeriodDays = trialPeriodDays
                self.usageType = usageType
            }

            /// The frequency at which a subscription is billed.
            public enum Interval: String, Codable, Hashable, Sendable {
                case day
                case month
                case week
                case year
            }

            /// Configures how the quantity per period should be determined.
            public enum UsageType: String, Codable, Hashable, Sendable {
                case licensed
                case metered
            }
        }

        public struct Tiers: Codable, Hashable, Sendable {
            /// Price for the entire tier.
            public var flatAmount: Int?
            /// Same as `flat_amount`, but contains a decimal value with at most 12 decimal places.
            public var flatAmountDecimal: String?
            /// Per unit price for units relevant to the tier.
            public var unitAmount: Int?
            /// Same as `unit_amount`, but contains a decimal value with at most 12 decimal places.
            public var unitAmountDecimal: String?
            /// Up to and including to this quantity will be contained in the tier.
            public var upTo: Int?

            public init(
                flatAmount: Int? = nil,
                flatAmountDecimal: String? = nil,
                unitAmount: Int? = nil,
                unitAmountDecimal: String? = nil,
                upTo: Int? = nil
            ) {
                self.flatAmount = flatAmount
                self.flatAmountDecimal = flatAmountDecimal
                self.unitAmount = unitAmount
                self.unitAmountDecimal = unitAmountDecimal
                self.upTo = upTo
            }
        }

        public struct TransformQuantity: Codable, Hashable, Sendable {
            /// Divide usage by this number.
            public var divideBy: Int?
            /// After division, either round the result `up` or `down`.
            public var round: Round?

            public init(
                divideBy: Int? = nil,
                round: Round? = nil
            ) {
                self.divideBy = divideBy
                self.round = round
            }

            /// After division, either round the result `up` or `down`.
            public enum Round: String, Codable, Hashable, Sendable {
                case down
                case up
            }
        }
    }
}

extension Stripe.Ref.Price: Stripe.ResourceReference {
    public typealias Model = Stripe.Products.Price
}
