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
import StripeIssuing
import StripeModels

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Tax.Rate {
    public enum Create {}
    public enum List {}
    public enum Retrieve {}
    public enum Update {}
}

// POST /v1/tax_rates
extension Stripe.Tax.Rate.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// Flag determining whether the tax rate is active or inactive (archived).
        public var active: Bool?
        /// Two-letter country code (ISO 3166-1 alpha-2).
        public var country: String?
        /// An arbitrary string attached to the tax rate for your internal use only.
        public var description: String?
        /// The display name of the tax rate, which will be shown to users.
        public var displayName: String
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// This specifies if the tax rate is inclusive or exclusive.
        public var inclusive: Bool
        /// The jurisdiction for the tax rate.
        public var jurisdiction: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// This represents the tax rate percent out of 100.
        public var percentage: Decimal
        /// ISO 3166-2 subdivision code, without country prefix.
        public var state: String?
        /// The high-level tax type, such as `vat` or `sales_tax`.
        public var taxType: TaxType?

        public init(
            active: Bool? = nil,
            country: String? = nil,
            description: String? = nil,
            displayName: String,
            expand: [String]? = nil,
            inclusive: Bool,
            jurisdiction: String? = nil,
            metadata: [String: String]? = nil,
            percentage: Decimal,
            state: String? = nil,
            taxType: TaxType? = nil
        ) {
            self.active = active
            self.country = country
            self.description = description
            self.displayName = displayName
            self.expand = expand
            self.inclusive = inclusive
            self.jurisdiction = jurisdiction
            self.metadata = metadata
            self.percentage = percentage
            self.state = state
            self.taxType = taxType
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

    public typealias Response = Stripe.Tax.Rate
}

// GET /v1/tax_rates
extension Stripe.Tax.Rate.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Optional flag to filter by tax rates that are either active or inactive (archived).
        public var active: Bool?
        /// Optional range for filtering created date.
        public var created: Stripe.RangeQuery?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Optional flag to filter by tax rates that are inclusive (or those that are not inclusive).
        public var inclusive: Bool?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            active: Bool? = nil,
            created: Stripe.RangeQuery? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            inclusive: Bool? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil
        ) {
            self.active = active
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.inclusive = inclusive
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }

    public typealias Response = Stripe.Page<Stripe.Tax.Rate>
}

// GET /v1/tax_rates/{tax_rate}
extension Stripe.Tax.Rate.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Tax.Rate
}

// POST /v1/tax_rates/{tax_rate}
extension Stripe.Tax.Rate.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// Flag determining whether the tax rate is active or inactive (archived).
        public var active: Bool?
        /// Two-letter country code (ISO 3166-1 alpha-2).
        public var country: String?
        /// An arbitrary string attached to the tax rate for your internal use only.
        public var description: String?
        /// The display name of the tax rate, which will be shown to users.
        public var displayName: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The jurisdiction for the tax rate.
        public var jurisdiction: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// ISO 3166-2 subdivision code, without country prefix.
        public var state: String?
        /// The high-level tax type, such as `vat` or `sales_tax`.
        public var taxType: TaxType?

        public init(
            active: Bool? = nil,
            country: String? = nil,
            description: String? = nil,
            displayName: String? = nil,
            expand: [String]? = nil,
            jurisdiction: String? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            state: String? = nil,
            taxType: TaxType? = nil
        ) {
            self.active = active
            self.country = country
            self.description = description
            self.displayName = displayName
            self.expand = expand
            self.jurisdiction = jurisdiction
            self.metadata = metadata
            self.state = state
            self.taxType = taxType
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

    public typealias Response = Stripe.Tax.Rate
}
