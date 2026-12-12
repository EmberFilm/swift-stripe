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
import StripeIssuing
import StripeModels
import StripeProducts

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Billing.Invoice.LineItem {
    public enum List {}
    public enum Update {}
}

// GET /v1/invoices/{invoice}/lines
extension Stripe.Billing.Invoice.LineItem.List {
    public struct Request: Codable, Hashable, Sendable {
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil
        ) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }

    public typealias Response = Stripe.Page<Stripe.Billing.Invoice.LineItem>
}

// POST /v1/invoices/{invoice}/lines/{line_item_id}
extension Stripe.Billing.Invoice.LineItem.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// The integer amount in cents (or local equivalent) of the charge to be applied to the upcoming invoice.
        public var amount: Int?
        /// An arbitrary string which you can attach to the invoice item.
        public var description: String?
        /// Controls whether discounts apply to this line item.
        public var discountable: Bool?
        /// The coupons, promotion codes & existing discounts which apply to the line item.
        public var discounts: Stripe.Clearable<[Discounts]>?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// The period associated with this invoice item.
        public var period: Period?
        /// Data used to generate a new Price object inline.
        public var priceData: PriceData?
        /// The pricing information for the invoice item.
        public var pricing: Pricing?
        /// Non-negative integer.
        public var quantity: Int?
        /// Non-negative decimal with at most 12 decimal places.
        public var quantityDecimal: String?
        /// A list of up to 20 tax amounts for this line item.
        public var taxAmounts: Stripe.Clearable<[TaxAmounts]>?
        /// The tax rates which apply to the line item.
        public var taxRates: Stripe.Clearable<[String]>?

        public init(
            amount: Int? = nil,
            description: String? = nil,
            discountable: Bool? = nil,
            discounts: Stripe.Clearable<[Discounts]>? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            period: Period? = nil,
            priceData: PriceData? = nil,
            pricing: Pricing? = nil,
            quantity: Int? = nil,
            quantityDecimal: String? = nil,
            taxAmounts: Stripe.Clearable<[TaxAmounts]>? = nil,
            taxRates: Stripe.Clearable<[String]>? = nil
        ) {
            self.amount = amount
            self.description = description
            self.discountable = discountable
            self.discounts = discounts
            self.expand = expand
            self.metadata = metadata
            self.period = period
            self.priceData = priceData
            self.pricing = pricing
            self.quantity = quantity
            self.quantityDecimal = quantityDecimal
            self.taxAmounts = taxAmounts
            self.taxRates = taxRates
        }

        public struct Discounts: Codable, Hashable, Sendable {
            /// ID of the coupon to create a new discount for.
            public var coupon: String?
            /// ID of an existing discount on the object (or one of its ancestors) to reuse.
            public var discount: String?
            /// ID of the promotion code to create a new discount for.
            public var promotionCode: String?

            public init(
                coupon: String? = nil,
                discount: String? = nil,
                promotionCode: String? = nil
            ) {
                self.coupon = coupon
                self.discount = discount
                self.promotionCode = promotionCode
            }
        }

        /// The period associated with this invoice item.
        public struct Period: Codable, Hashable, Sendable {
            /// The end of the period, which must be greater than or equal to the start.
            public var end: Date
            /// The start of the period.
            public var start: Date

            public init(
                end: Date,
                start: Date
            ) {
                self.end = end
                self.start = start
            }
        }

        /// Data used to generate a new Price object inline.
        public struct PriceData: Codable, Hashable, Sendable {
            /// Three-letter ISO currency code, in lowercase.
            public var currency: Stripe.Currency
            /// The ID of the Product that this Price will belong to.
            public var product: String?
            /// Data used to generate a new Product object inline.
            public var productData: ProductData?
            /// Only required if a default tax behavior) was not provided in the Stripe Tax settings.
            public var taxBehavior: TaxBehavior?
            /// A non-negative integer in cents (or local equivalent) representing how much to charge.
            public var unitAmount: Int?
            /// Same as `unit_amount`, but accepts a decimal value in cents (or local equivalent) with at most 12 decimal places.
            public var unitAmountDecimal: String?

            public init(
                currency: Stripe.Currency,
                product: String? = nil,
                productData: ProductData? = nil,
                taxBehavior: TaxBehavior? = nil,
                unitAmount: Int? = nil,
                unitAmountDecimal: String? = nil
            ) {
                self.currency = currency
                self.product = product
                self.productData = productData
                self.taxBehavior = taxBehavior
                self.unitAmount = unitAmount
                self.unitAmountDecimal = unitAmountDecimal
            }

            public enum TaxBehavior: String, Codable, Hashable, Sendable {
                case exclusive
                case inclusive
                case unspecified
            }

            /// Data used to generate a new Product object inline.
            public struct ProductData: Codable, Hashable, Sendable {
                /// The product's description, meant to be displayable to the customer.
                public var description: String?
                /// A list of up to 8 URLs of images for this product, meant to be displayable to the customer.
                public var images: [String]?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: [String: String]?
                /// The product's name, meant to be displayable to the customer.
                public var name: String
                /// A tax code ID.
                public var taxCode: String?
                /// Tax details for this product, including the tax code and an optional performance location.
                public var taxDetails: TaxDetails?
                /// A label that represents units of this product.
                public var unitLabel: String?

                public init(
                    description: String? = nil,
                    images: [String]? = nil,
                    metadata: [String: String]? = nil,
                    name: String,
                    taxCode: String? = nil,
                    taxDetails: TaxDetails? = nil,
                    unitLabel: String? = nil
                ) {
                    self.description = description
                    self.images = images
                    self.metadata = metadata
                    self.name = name
                    self.taxCode = taxCode
                    self.taxDetails = taxDetails
                    self.unitLabel = unitLabel
                }

                /// Tax details for this product, including the tax code and an optional performance location.
                public struct TaxDetails: Codable, Hashable, Sendable {
                    /// A tax location ID.
                    public var performanceLocation: String?
                    /// A tax code ID.
                    public var taxCode: String?

                    public init(
                        performanceLocation: String? = nil,
                        taxCode: String? = nil
                    ) {
                        self.performanceLocation = performanceLocation
                        self.taxCode = taxCode
                    }
                }
            }
        }

        /// The pricing information for the invoice item.
        public struct Pricing: Codable, Hashable, Sendable {
            /// The ID of the price object.
            public var price: String?

            public init(
                price: String? = nil
            ) {
                self.price = price
            }
        }

        public struct TaxAmounts: Codable, Hashable, Sendable {
            /// The amount, in cents (or local equivalent), of the tax.
            public var amount: Int
            /// Data to find or create a TaxRate object.
            public var taxRateData: TaxRateData
            /// The reasoning behind this tax, for example, if the product is tax exempt.
            public var taxabilityReason: TaxabilityReason?
            /// The amount on which tax is calculated, in cents (or local equivalent).
            public var taxableAmount: Int

            public init(
                amount: Int,
                taxRateData: TaxRateData,
                taxabilityReason: TaxabilityReason? = nil,
                taxableAmount: Int
            ) {
                self.amount = amount
                self.taxRateData = taxRateData
                self.taxabilityReason = taxabilityReason
                self.taxableAmount = taxableAmount
            }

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

            /// Data to find or create a TaxRate object.
            public struct TaxRateData: Codable, Hashable, Sendable {
                /// Two-letter country code (ISO 3166-1 alpha-2).
                public var country: String?
                /// An arbitrary string attached to the tax rate for your internal use only.
                public var description: String?
                /// The display name of the tax rate, which will be shown to users.
                public var displayName: String
                /// This specifies if the tax rate is inclusive or exclusive.
                public var inclusive: Bool
                /// The jurisdiction for the tax rate.
                public var jurisdiction: String?
                /// The level of the jurisdiction that imposes this tax rate.
                public var jurisdictionLevel: JurisdictionLevel?
                /// The statutory tax rate percent.
                public var percentage: Decimal
                /// ISO 3166-2 subdivision code, without country prefix.
                public var state: String?
                /// The high-level tax type, such as `vat` or `sales_tax`.
                public var taxType: TaxType?

                public init(
                    country: String? = nil,
                    description: String? = nil,
                    displayName: String,
                    inclusive: Bool,
                    jurisdiction: String? = nil,
                    jurisdictionLevel: JurisdictionLevel? = nil,
                    percentage: Decimal,
                    state: String? = nil,
                    taxType: TaxType? = nil
                ) {
                    self.country = country
                    self.description = description
                    self.displayName = displayName
                    self.inclusive = inclusive
                    self.jurisdiction = jurisdiction
                    self.jurisdictionLevel = jurisdictionLevel
                    self.percentage = percentage
                    self.state = state
                    self.taxType = taxType
                }

                public enum JurisdictionLevel: String, Codable, Hashable, Sendable {
                    case city
                    case country
                    case county
                    case district
                    case multiple
                    case state
                }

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

    public typealias Response = Stripe.Billing.Invoice.LineItem
}
