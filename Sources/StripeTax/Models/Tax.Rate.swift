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
    /// Tax rates can be applied to invoices, subscriptions and Checkout Sessions to collect tax.
    public struct Rate: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Defaults to `true`.
        public var active: Bool?
        /// Two-letter country code (ISO 3166-1 alpha-2).
        public var country: String?
        /// Time at which the object was created.
        public var created: Date?
        /// An arbitrary string attached to the tax rate for your internal use only.
        public var description: String?
        /// The display name of the tax rates as it will appear to your customer on their receipt email, PDF, and the hosted.
        public var displayName: String?
        /// Actual/effective tax rate percentage out of 100.
        public var effectivePercentage: Double?
        /// The amount of the tax rate when the `rate_type` is `flat_amount`.
        public var flatAmount: Stripe.Shared.FlatAmount?
        /// This specifies if the tax rate is inclusive or exclusive.
        public var inclusive: Bool?
        /// The jurisdiction for the tax rate.
        public var jurisdiction: String?
        /// The level of the jurisdiction that imposes this tax rate.
        public var jurisdictionLevel: JurisdictionLevel?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Tax rate percentage out of 100.
        public var percentage: Double?
        /// Indicates the type of tax rate applied to the taxable amount.
        public var rateType: RateType?
        /// ISO 3166-2 subdivision code, without country prefix.
        public var state: String?
        /// The high-level tax type, such as `vat` or `sales_tax`.
        public var taxType: TaxType?

        public init(
            id: ID,
            object: String,
            active: Bool? = nil,
            country: String? = nil,
            created: Date? = nil,
            description: String? = nil,
            displayName: String? = nil,
            effectivePercentage: Double? = nil,
            flatAmount: Stripe.Shared.FlatAmount? = nil,
            inclusive: Bool? = nil,
            jurisdiction: String? = nil,
            jurisdictionLevel: JurisdictionLevel? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            percentage: Double? = nil,
            rateType: RateType? = nil,
            state: String? = nil,
            taxType: TaxType? = nil
        ) {
            self.id = id
            self.object = object
            self.active = active
            self.country = country
            self.created = created
            self.description = description
            self.displayName = displayName
            self.effectivePercentage = effectivePercentage
            self.flatAmount = flatAmount
            self.inclusive = inclusive
            self.jurisdiction = jurisdiction
            self.jurisdictionLevel = jurisdictionLevel
            self.livemode = livemode
            self.metadata = metadata
            self.percentage = percentage
            self.rateType = rateType
            self.state = state
            self.taxType = taxType
        }

        /// The level of the jurisdiction that imposes this tax rate.
        public enum JurisdictionLevel: String, Codable, Hashable, Sendable {
            case city
            case country
            case county
            case district
            case multiple
            case state
        }

        /// Indicates the type of tax rate applied to the taxable amount.
        public enum RateType: String, Codable, Hashable, Sendable {
            case flatAmount = "flat_amount"
            case percentage
        }

        /// The high-level tax type, such as `vat` or `sales_tax`.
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

extension Stripe.Ref.TaxRate: Stripe.ResourceReference {
    public typealias Model = Stripe.Tax.Rate
}
