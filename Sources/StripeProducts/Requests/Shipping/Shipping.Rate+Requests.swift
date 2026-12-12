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

extension Stripe.Products.Shipping.Rate {
    public enum Create {}
    public enum List {}
    public enum Retrieve {}
    public enum Update {}
}

// POST /v1/shipping_rates
extension Stripe.Products.Shipping.Rate.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// The estimated range for how long shipping will take, meant to be displayable to the customer.
        public var deliveryEstimate: DeliveryEstimate?
        /// The name of the shipping rate, meant to be displayable to the customer.
        public var displayName: String
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Describes a fixed amount to charge for shipping.
        public var fixedAmount: FixedAmount?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Specifies whether the rate is considered inclusive of taxes or exclusive of taxes.
        public var taxBehavior: TaxBehavior?
        /// A tax code ID.
        public var taxCode: String?
        /// The type of calculation to use on the shipping rate.
        public var `type`: String?

        public init(
            deliveryEstimate: DeliveryEstimate? = nil,
            displayName: String,
            expand: [String]? = nil,
            fixedAmount: FixedAmount? = nil,
            metadata: [String: String]? = nil,
            taxBehavior: TaxBehavior? = nil,
            taxCode: String? = nil,
            `type`: String? = nil
        ) {
            self.deliveryEstimate = deliveryEstimate
            self.displayName = displayName
            self.expand = expand
            self.fixedAmount = fixedAmount
            self.metadata = metadata
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.`type` = `type`
        }

        public enum TaxBehavior: String, Codable, Hashable, Sendable {
            case exclusive
            case inclusive
            case unspecified
        }

        /// The estimated range for how long shipping will take, meant to be displayable to the customer.
        public struct DeliveryEstimate: Codable, Hashable, Sendable {
            /// The upper bound of the estimated range.
            public var maximum: Maximum?
            /// The lower bound of the estimated range.
            public var minimum: Minimum?

            public init(
                maximum: Maximum? = nil,
                minimum: Minimum? = nil
            ) {
                self.maximum = maximum
                self.minimum = minimum
            }

            /// The upper bound of the estimated range.
            public struct Maximum: Codable, Hashable, Sendable {
                /// A unit of time.
                public var unit: Unit
                /// Must be greater than 0.
                public var value: Int

                public init(
                    unit: Unit,
                    value: Int
                ) {
                    self.unit = unit
                    self.value = value
                }

                public enum Unit: String, Codable, Hashable, Sendable {
                    case businessDay = "business_day"
                    case day
                    case hour
                    case month
                    case week
                }
            }

            /// The lower bound of the estimated range.
            public struct Minimum: Codable, Hashable, Sendable {
                /// A unit of time.
                public var unit: Unit
                /// Must be greater than 0.
                public var value: Int

                public init(
                    unit: Unit,
                    value: Int
                ) {
                    self.unit = unit
                    self.value = value
                }

                public enum Unit: String, Codable, Hashable, Sendable {
                    case businessDay = "business_day"
                    case day
                    case hour
                    case month
                    case week
                }
            }
        }

        /// Describes a fixed amount to charge for shipping.
        public struct FixedAmount: Codable, Hashable, Sendable {
            /// A non-negative integer in cents representing how much to charge.
            public var amount: Int
            /// Three-letter ISO currency code, in lowercase.
            public var currency: Stripe.Currency
            /// Shipping rates defined in each available currency option.
            public var currencyOptions: [String: CurrencyOptions]?

            public init(
                amount: Int,
                currency: Stripe.Currency,
                currencyOptions: [String: CurrencyOptions]? = nil
            ) {
                self.amount = amount
                self.currency = currency
                self.currencyOptions = currencyOptions
            }

            public struct CurrencyOptions: Codable, Hashable, Sendable {
                /// A non-negative integer in cents representing how much to charge.
                public var amount: Int
                /// Specifies whether the rate is considered inclusive of taxes or exclusive of taxes.
                public var taxBehavior: TaxBehavior?

                public init(
                    amount: Int,
                    taxBehavior: TaxBehavior? = nil
                ) {
                    self.amount = amount
                    self.taxBehavior = taxBehavior
                }

                public enum TaxBehavior: String, Codable, Hashable, Sendable {
                    case exclusive
                    case inclusive
                    case unspecified
                }
            }
        }
    }

    public typealias Response = Stripe.Products.Shipping.Rate
}

// GET /v1/shipping_rates
extension Stripe.Products.Shipping.Rate.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Only return shipping rates that are active or inactive.
        public var active: Bool?
        /// A filter on the list, based on the object `created` field.
        public var created: Stripe.RangeQuery?
        /// Only return shipping rates for the given currency.
        public var currency: Stripe.Currency?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            active: Bool? = nil,
            created: Stripe.RangeQuery? = nil,
            currency: Stripe.Currency? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil
        ) {
            self.active = active
            self.created = created
            self.currency = currency
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }

    public typealias Response = Stripe.Page<Stripe.Products.Shipping.Rate>
}

// GET /v1/shipping_rates/{shipping_rate_token}
extension Stripe.Products.Shipping.Rate.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Products.Shipping.Rate
}

// POST /v1/shipping_rates/{shipping_rate_token}
extension Stripe.Products.Shipping.Rate.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// Whether the shipping rate can be used for new purchases.
        public var active: Bool?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Describes a fixed amount to charge for shipping.
        public var fixedAmount: FixedAmount?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// Specifies whether the rate is considered inclusive of taxes or exclusive of taxes.
        public var taxBehavior: TaxBehavior?

        public init(
            active: Bool? = nil,
            expand: [String]? = nil,
            fixedAmount: FixedAmount? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            taxBehavior: TaxBehavior? = nil
        ) {
            self.active = active
            self.expand = expand
            self.fixedAmount = fixedAmount
            self.metadata = metadata
            self.taxBehavior = taxBehavior
        }

        public enum TaxBehavior: String, Codable, Hashable, Sendable {
            case exclusive
            case inclusive
            case unspecified
        }

        /// Describes a fixed amount to charge for shipping.
        public struct FixedAmount: Codable, Hashable, Sendable {
            /// Shipping rates defined in each available currency option.
            public var currencyOptions: [String: CurrencyOptions]?

            public init(
                currencyOptions: [String: CurrencyOptions]? = nil
            ) {
                self.currencyOptions = currencyOptions
            }

            public struct CurrencyOptions: Codable, Hashable, Sendable {
                /// A non-negative integer in cents representing how much to charge.
                public var amount: Int?
                /// Specifies whether the rate is considered inclusive of taxes or exclusive of taxes.
                public var taxBehavior: TaxBehavior?

                public init(
                    amount: Int? = nil,
                    taxBehavior: TaxBehavior? = nil
                ) {
                    self.amount = amount
                    self.taxBehavior = taxBehavior
                }

                public enum TaxBehavior: String, Codable, Hashable, Sendable {
                    case exclusive
                    case inclusive
                    case unspecified
                }
            }
        }
    }

    public typealias Response = Stripe.Products.Shipping.Rate
}
