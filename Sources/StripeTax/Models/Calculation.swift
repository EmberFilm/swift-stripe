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
    /// A Tax Calculation allows you to calculate the tax to collect from your customer.
    public struct Calculation: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Total amount after taxes in the smallest currency unit.
        public var amountTotal: Int?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: String?
        /// The ID of an existing Customer used for the resource.
        public var customer: String?
        public var customerDetails: Stripe.Shared.CustomerDetails?
        /// Timestamp of date at which the tax calculation will expire.
        public var expiresAt: Date?
        /// The list of items the customer is purchasing.
        public var lineItems: LineItems?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The details of the ship from location, such as the address.
        public var shipFromDetails: Stripe.Shared.ShipFromDetails?
        /// The shipping cost details for the calculation.
        public var shippingCost: ShippingCost?
        /// The amount of tax to be collected on top of the line item prices.
        public var taxAmountExclusive: Int?
        /// The amount of tax already included in the line item prices.
        public var taxAmountInclusive: Int?
        /// Breakdown of individual tax amounts that add up to the total.
        public var taxBreakdown: [TaxBreakdown]?
        /// The calculation uses the tax rules and rates that are in effect at this timestamp.
        public var taxDate: Date?

        public init(
            id: ID,
            object: String,
            amountTotal: Int? = nil,
            currency: String? = nil,
            customer: String? = nil,
            customerDetails: Stripe.Shared.CustomerDetails? = nil,
            expiresAt: Date? = nil,
            lineItems: LineItems? = nil,
            livemode: Bool? = nil,
            shipFromDetails: Stripe.Shared.ShipFromDetails? = nil,
            shippingCost: ShippingCost? = nil,
            taxAmountExclusive: Int? = nil,
            taxAmountInclusive: Int? = nil,
            taxBreakdown: [TaxBreakdown]? = nil,
            taxDate: Date? = nil
        ) {
            self.id = id
            self.object = object
            self.amountTotal = amountTotal
            self.currency = currency
            self.customer = customer
            self.customerDetails = customerDetails
            self.expiresAt = expiresAt
            self.lineItems = lineItems
            self.livemode = livemode
            self.shipFromDetails = shipFromDetails
            self.shippingCost = shippingCost
            self.taxAmountExclusive = taxAmountExclusive
            self.taxAmountInclusive = taxAmountInclusive
            self.taxBreakdown = taxBreakdown
            self.taxDate = taxDate
        }

        /// The list of items the customer is purchasing.
        public struct LineItems: Codable, Hashable, Sendable {
            /// String representing the object's type.
            public let object: String
            /// Details about each object.
            public var data: [Stripe.Tax.CalculationLineItem]?
            /// True if this list has another page of items after this one that can be fetched.
            public var hasMore: Bool?
            /// The URL where this list can be accessed.
            public var url: String?

            public init(
                object: String,
                data: [Stripe.Tax.CalculationLineItem]? = nil,
                hasMore: Bool? = nil,
                url: String? = nil
            ) {
                self.object = object
                self.data = data
                self.hasMore = hasMore
                self.url = url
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

        public struct TaxBreakdown: Codable, Hashable, Sendable {
            /// The amount of tax, in the smallest currency unit.
            public var amount: Int?
            /// Specifies whether the tax amount is included in the line item amount.
            public var inclusive: Bool?
            public var taxRateDetails: TaxRateDetails?
            /// The reasoning behind this tax, for example, if the product is tax exempt.
            public var taxabilityReason: TaxabilityReason?
            /// The amount on which tax is calculated, in the smallest currency unit.
            public var taxableAmount: Int?

            public init(
                amount: Int? = nil,
                inclusive: Bool? = nil,
                taxRateDetails: TaxRateDetails? = nil,
                taxabilityReason: TaxabilityReason? = nil,
                taxableAmount: Int? = nil
            ) {
                self.amount = amount
                self.inclusive = inclusive
                self.taxRateDetails = taxRateDetails
                self.taxabilityReason = taxabilityReason
                self.taxableAmount = taxableAmount
            }

            /// The reasoning behind this tax, for example, if the product is tax exempt.
            public enum TaxabilityReason: String, Codable, Hashable, Sendable {
                case customerExempt = "customer_exempt"
                case notCollecting = "not_collecting"
                case notSubjectToTax = "not_subject_to_tax"
                case notSupported = "not_supported"
                case portionProductExempt = "portion_product_exempt"
                case portionReducedRated = "portion_reduced_rated"
                case portionStandardRated = "portion_standard_rated"
                case productExempt = "product_exempt"
                case productExemptHoliday = "product_exempt_holiday"
                case proportionallyRated = "proportionally_rated"
                case reducedRated = "reduced_rated"
                case reverseCharge = "reverse_charge"
                case standardRated = "standard_rated"
                case taxableBasisReduced = "taxable_basis_reduced"
                case zeroRated = "zero_rated"
            }

            public struct TaxRateDetails: Codable, Hashable, Sendable {
                /// Two-letter country code (ISO 3166-1 alpha-2).
                public var country: String?
                /// The amount of the tax rate when the `rate_type` is `flat_amount`.
                public var flatAmount: Stripe.Shared.FlatAmount?
                /// The tax rate percentage as a string.
                public var percentageDecimal: String?
                /// Indicates the type of tax rate applied to the taxable amount.
                public var rateType: RateType?
                /// State, county, province, or region (ISO 3166-2).
                public var state: String?
                /// The tax type, such as `vat` or `sales_tax`.
                public var taxType: TaxType?

                public init(
                    country: String? = nil,
                    flatAmount: Stripe.Shared.FlatAmount? = nil,
                    percentageDecimal: String? = nil,
                    rateType: RateType? = nil,
                    state: String? = nil,
                    taxType: TaxType? = nil
                ) {
                    self.country = country
                    self.flatAmount = flatAmount
                    self.percentageDecimal = percentageDecimal
                    self.rateType = rateType
                    self.state = state
                    self.taxType = taxType
                }

                /// Indicates the type of tax rate applied to the taxable amount.
                public enum RateType: String, Codable, Hashable, Sendable {
                    case flatAmount = "flat_amount"
                    case percentage
                }

                /// The tax type, such as `vat` or `sales_tax`.
                public enum TaxType: String, Codable, Hashable, Sendable {
                    case admissionsTax = "admissions_tax"
                    case amusementTax = "amusement_tax"
                    case attendanceTax = "attendance_tax"
                    case communicationsTax = "communications_tax"
                    case digitalExciseTax = "digital_excise_tax"
                    case entertainmentTax = "entertainment_tax"
                    case getFund = "get_fund"
                    case grossReceiptsTax = "gross_receipts_tax"
                    case gst
                    case hospitalityTax = "hospitality_tax"
                    case hst
                    case igst
                    case jct
                    case leaseTax = "lease_tax"
                    case luxuryTax = "luxury_tax"
                    case massTransitParkingTax = "mass_transit_parking_tax"
                    case nhil
                    case parkingTax = "parking_tax"
                    case pst
                    case qst
                    case recyclingFee = "recycling_fee"
                    case resortTax = "resort_tax"
                    case retailDeliveryFee = "retail_delivery_fee"
                    case rst
                    case salesTax = "sales_tax"
                    case serviceTax = "service_tax"
                    case tourismTax = "tourism_tax"
                    case utilityUsersTax = "utility_users_tax"
                    case vat
                }
            }
        }
    }
}

extension Stripe.Ref.TaxCalculation: Stripe.ResourceReference {
    public typealias Model = Stripe.Tax.Calculation
}
