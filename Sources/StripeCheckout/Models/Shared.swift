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
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

// connect_account_reference
extension Stripe.Shared {
    public struct ConnectAccountReference: Codable, Hashable, Sendable {
        /// The connected account being referenced when `type` is `account`.
        @Expandable<Stripe.Ref.Account> public var account: String?
        /// Type of the account referenced.
        public var `type`: Type?

        public init(
            account: String? = nil,
            `type`: Type? = nil
        ) {
            self._account = Expandable(id: account)
            self.`type` = `type`
        }

        /// Type of the account referenced.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case account
            case `self`
        }
    }
}

// line_items_discount_amount
extension Stripe.Shared {
    public struct Discounts: Codable, Hashable, Sendable {
        /// The amount discounted.
        public var amount: Int?
        @Boxed public var discount: Stripe.Products.Discount?

        public init(
            amount: Int? = nil,
            discount: Stripe.Products.Discount? = nil
        ) {
            self.amount = amount
            self._discount = Boxed(wrappedValue: discount)
        }
    }
}

// payment_pages_checkout_session_managed_payments
extension Stripe.Shared {
    public struct ManagedPayments: Codable, Hashable, Sendable {
        /// Set to `true` to enable Managed Payments, Stripe's merchant of record solution, for this session.
        public var enabled: Bool?

        public init(
            enabled: Bool? = nil
        ) {
            self.enabled = enabled
        }
    }
}

// invoice_setting_checkout_rendering_options
extension Stripe.Shared {
    public struct RenderingOptions: Codable, Hashable, Sendable {
        /// How line-item prices and amounts will be displayed with respect to tax on invoice PDFs.
        public var amountTaxDisplay: String?
        /// ID of the invoice rendering template to be used for the generated invoice.
        public var template: String?

        public init(
            amountTaxDisplay: String? = nil,
            template: String? = nil
        ) {
            self.amountTaxDisplay = amountTaxDisplay
            self.template = template
        }
    }
}

// line_items_tax_amount
extension Stripe.Shared {
    public struct Taxes: Codable, Hashable, Sendable {
        /// Amount of tax applied for this rate.
        public var amount: Int?
        @Boxed public var rate: Stripe.Tax.Rate?
        /// The reasoning behind this tax, for example, if the product is tax exempt.
        public var taxabilityReason: TaxabilityReason?
        /// The amount on which tax is calculated, in cents (or local equivalent).
        public var taxableAmount: Int?

        public init(
            amount: Int? = nil,
            rate: Stripe.Tax.Rate? = nil,
            taxabilityReason: TaxabilityReason? = nil,
            taxableAmount: Int? = nil
        ) {
            self.amount = amount
            self._rate = Boxed(wrappedValue: rate)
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
    }
}
