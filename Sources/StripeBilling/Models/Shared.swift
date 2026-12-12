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

// invoice_payment_method_options_acss_debit
extension Stripe.Shared {
    public struct AcssDebit: Codable, Hashable, Sendable {
        public var mandateOptions: Stripe.Shared.InvoicePaymentMethodOptionsAcssDebitMandateOptions?
        /// Bank account verification method.
        public var verificationMethod: VerificationMethod?

        public init(
            mandateOptions: Stripe.Shared.InvoicePaymentMethodOptionsAcssDebitMandateOptions? = nil,
            verificationMethod: VerificationMethod? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }

        /// Bank account verification method.
        public enum VerificationMethod: String, Codable, Hashable, Sendable {
            case automatic
            case instant
            case microdeposits
        }
    }
}

// invoice_payment_method_options_bancontact
extension Stripe.Shared {
    public struct Bancontact: Codable, Hashable, Sendable {
        /// Preferred language of the Bancontact authorization page that the customer is redirected to.
        public var preferredLanguage: PreferredLanguage?

        public init(
            preferredLanguage: PreferredLanguage? = nil
        ) {
            self.preferredLanguage = preferredLanguage
        }

        /// Preferred language of the Bancontact authorization page that the customer is redirected to.
        public enum PreferredLanguage: String, Codable, Hashable, Sendable {
            case de
            case en
            case fr
            case nl
        }
    }
}

// invoice_payment_method_options_customer_balance_bank_transfer
extension Stripe.Shared {
    public struct BankTransfer: Codable, Hashable, Sendable {
        public var euBankTransfer: Stripe.Shared.InvoicePaymentMethodOptionsCustomerBalanceBankTransferEuBankTransfer?
        /// The bank transfer type that can be used for funding.
        public var `type`: String?

        public init(
            euBankTransfer: Stripe.Shared.InvoicePaymentMethodOptionsCustomerBalanceBankTransferEuBankTransfer? = nil,
            `type`: String? = nil
        ) {
            self.euBankTransfer = euBankTransfer
            self.`type` = `type`
        }
    }
}

// billing_bill_resource_invoicing_taxes_tax
extension Stripe.Shared {
    public struct BillingBillResourceInvoicingTaxesTax: Codable, Hashable, Sendable {
        /// The amount of the tax, in cents (or local equivalent).
        public var amount: Int?
        /// Whether this tax is inclusive or exclusive.
        public var taxBehavior: TaxBehavior?
        /// Additional details about the tax rate.
        public var taxRateDetails: Stripe.Shared.TaxRateDetails?
        /// The reasoning behind this tax, for example, if the product is tax exempt.
        public var taxabilityReason: TaxabilityReason?
        /// The amount on which tax is calculated, in cents (or local equivalent).
        public var taxableAmount: Int?
        /// The type of tax information.
        public var `type`: String?

        public init(
            amount: Int? = nil,
            taxBehavior: TaxBehavior? = nil,
            taxRateDetails: Stripe.Shared.TaxRateDetails? = nil,
            taxabilityReason: TaxabilityReason? = nil,
            taxableAmount: Int? = nil,
            `type`: String? = nil
        ) {
            self.amount = amount
            self.taxBehavior = taxBehavior
            self.taxRateDetails = taxRateDetails
            self.taxabilityReason = taxabilityReason
            self.taxableAmount = taxableAmount
            self.`type` = `type`
        }

        /// Whether this tax is inclusive or exclusive.
        public enum TaxBehavior: String, Codable, Hashable, Sendable {
            case exclusive
            case inclusive
        }

        /// The reasoning behind this tax, for example, if the product is tax exempt.
        public enum TaxabilityReason: String, Codable, Hashable, Sendable {
            case customerExempt = "customer_exempt"
            case notAvailable = "not_available"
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

// billing_credit_grants_resource_amount
extension Stripe.Shared {
    public struct BillingCreditGrantsResourceAmount: Codable, Hashable, Sendable {
        /// The monetary amount.
        public var monetary: Stripe.Shared.Monetary?
        /// The type of this amount.
        public var `type`: String?

        public init(
            monetary: Stripe.Shared.Monetary? = nil,
            `type`: String? = nil
        ) {
            self.monetary = monetary
            self.`type` = `type`
        }
    }
}

// subscriptions_resource_billing_mode
extension Stripe.Shared {
    /// The billing mode of the subscription.
    public struct BillingMode: Codable, Hashable, Sendable {
        /// Configure behavior for flexible billing mode.
        public var flexible: Stripe.Shared.Flexible?
        /// Controls how prorations and invoices for subscriptions are calculated and orchestrated.
        public var `type`: Type?
        /// Details on when the current billing_mode was adopted.
        public var updatedAt: Date?

        public init(
            flexible: Stripe.Shared.Flexible? = nil,
            `type`: Type? = nil,
            updatedAt: Date? = nil
        ) {
            self.flexible = flexible
            self.`type` = `type`
            self.updatedAt = updatedAt
        }

        /// Controls how prorations and invoices for subscriptions are calculated and orchestrated.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case classic
            case flexible
        }
    }
}

// subscription_billing_thresholds
extension Stripe.Shared {
    public struct BillingThresholds: Codable, Hashable, Sendable {
        /// Monetary threshold that triggers the subscription to create an invoice.
        public var amountGte: Int?
        /// Indicates if the `billing_cycle_anchor` should be reset when a threshold is reached.
        public var resetBillingCycleAnchor: Bool?

        public init(
            amountGte: Int? = nil,
            resetBillingCycleAnchor: Bool? = nil
        ) {
            self.amountGte = amountGte
            self.resetBillingCycleAnchor = resetBillingCycleAnchor
        }
    }
}

// invoice_payment_method_options_customer_balance
extension Stripe.Shared {
    public struct CustomerBalance: Codable, Hashable, Sendable {
        public var bankTransfer: Stripe.Shared.BankTransfer?
        /// The funding method type to be used when there are not enough funds in the customer balance.
        public var fundingType: String?

        public init(
            bankTransfer: Stripe.Shared.BankTransfer? = nil,
            fundingType: String? = nil
        ) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
        }
    }
}

// discounts_resource_discount_amount
extension Stripe.Shared {
    public struct DiscountsResourceDiscountAmount: Codable, Hashable, Sendable {
        /// The amount, in cents (or local equivalent), of the discount.
        public var amount: Int?
        /// The discount that was applied to get this discount amount.
        @Expandable<Stripe.Ref.Discount> public var discount: String?

        public init(
            amount: Int? = nil,
            discount: String? = nil
        ) {
            self.amount = amount
            self._discount = Expandable(id: discount)
        }
    }
}

// invoice_payment_method_options_us_bank_account_linked_account_options_filters
extension Stripe.Shared {
    public struct Filters: Codable, Hashable, Sendable {
        /// The account subcategories to use to filter for possible accounts to link.
        public var accountSubcategories: [AccountSubcategories]?

        public init(
            accountSubcategories: [AccountSubcategories]? = nil
        ) {
            self.accountSubcategories = accountSubcategories
        }

        public enum AccountSubcategories: String, Codable, Hashable, Sendable {
            case checking
            case savings
        }
    }
}

// invoice_payment_method_options_us_bank_account_linked_account_options
extension Stripe.Shared {
    public struct FinancialConnections: Codable, Hashable, Sendable {
        public var filters: Stripe.Shared.Filters?
        /// The list of permissions to request.
        public var permissions: [Permissions]?
        /// Data features requested to be retrieved upon account creation.
        public var prefetch: [Prefetch]?

        public init(
            filters: Stripe.Shared.Filters? = nil,
            permissions: [Permissions]? = nil,
            prefetch: [Prefetch]? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
        }

        public enum Permissions: String, Codable, Hashable, Sendable {
            case balances
            case ownership
            case paymentMethod = "payment_method"
            case transactions
        }

        public enum Prefetch: String, Codable, Hashable, Sendable {
            case balances
            case ownership
            case transactions
        }
    }
}

// subscriptions_resource_billing_mode_flexible
extension Stripe.Shared {
    public struct Flexible: Codable, Hashable, Sendable {
        /// Controls how invoices and invoice items display proration amounts and discount amounts.
        public var prorationDiscounts: ProrationDiscounts?

        public init(
            prorationDiscounts: ProrationDiscounts? = nil
        ) {
            self.prorationDiscounts = prorationDiscounts
        }

        /// Controls how invoices and invoice items display proration amounts and discount amounts.
        public enum ProrationDiscounts: String, Codable, Hashable, Sendable {
            case included
            case itemized
        }
    }
}

// invoice_mandate_options_payto
extension Stripe.Shared {
    public struct InvoiceMandateOptionsPayto: Codable, Hashable, Sendable {
        /// The maximum amount that can be collected in a single invoice.
        public var amount: Int?
        /// Only `maximum` is supported.
        public var amountType: AmountType?
        /// The purpose for which payments are made.
        public var purpose: Purpose?

        public init(
            amount: Int? = nil,
            amountType: AmountType? = nil,
            purpose: Purpose? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.purpose = purpose
        }

        /// Only `maximum` is supported.
        public enum AmountType: String, Codable, Hashable, Sendable {
            case fixed
            case maximum
        }

        /// The purpose for which payments are made.
        public enum Purpose: String, Codable, Hashable, Sendable {
            case dependantSupport = "dependant_support"
            case government
            case loan
            case mortgage
            case other
            case pension
            case personal
            case retail
            case salary
            case tax
            case utility
        }
    }
}

// invoice_payment_method_options_acss_debit_mandate_options
extension Stripe.Shared {
    public struct InvoicePaymentMethodOptionsAcssDebitMandateOptions: Codable, Hashable, Sendable {
        /// Transaction type of the mandate.
        public var transactionType: TransactionType?

        public init(
            transactionType: TransactionType? = nil
        ) {
            self.transactionType = transactionType
        }

        /// Transaction type of the mandate.
        public enum TransactionType: String, Codable, Hashable, Sendable {
            case business
            case personal
        }
    }
}

// invoice_payment_method_options_customer_balance_bank_transfer_eu_bank_transfer
extension Stripe.Shared {
    public struct InvoicePaymentMethodOptionsCustomerBalanceBankTransferEuBankTransfer: Codable, Hashable, Sendable {
        /// The desired country code of the bank account information.
        public var country: Country?

        public init(
            country: Country? = nil
        ) {
            self.country = country
        }

        /// The desired country code of the bank account information.
        public enum Country: String, Codable, Hashable, Sendable {
            case BE
            case DE
            case ES
            case FR
            case IE
            case NL
        }
    }
}

// invoice_payment_method_options_mandate_options_upi
extension Stripe.Shared {
    public struct InvoicePaymentMethodOptionsMandateOptionsUpi: Codable, Hashable, Sendable {
        /// Amount to be charged for future payments.
        public var amount: Int?
        /// One of `fixed` or `maximum`.
        public var amountType: AmountType?
        /// A description of the mandate or subscription that is meant to be displayed to the customer.
        public var description: String?
        /// End date of the mandate or subscription.
        public var endDate: Date?

        public init(
            amount: Int? = nil,
            amountType: AmountType? = nil,
            description: String? = nil,
            endDate: Date? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }

        /// One of `fixed` or `maximum`.
        public enum AmountType: String, Codable, Hashable, Sendable {
            case fixed
            case maximum
        }
    }
}

// invoices_resource_pretax_credit_amount
extension Stripe.Shared {
    public struct InvoicesResourcePretaxCreditAmount: Codable, Hashable, Sendable {
        /// The amount, in cents (or local equivalent), of the pretax credit amount.
        public var amount: Int?
        /// The credit balance transaction that was applied to get this pretax credit amount.
        @Expandable<Stripe.Ref.BillingCreditBalanceTransaction> public var creditBalanceTransaction: String?
        /// The discount that was applied to get this pretax credit amount.
        @Expandable<Stripe.Ref.Discount> public var discount: String?
        /// Type of the pretax credit amount referenced.
        public var `type`: Type?

        public init(
            amount: Int? = nil,
            creditBalanceTransaction: String? = nil,
            discount: String? = nil,
            `type`: Type? = nil
        ) {
            self.amount = amount
            self._creditBalanceTransaction = Expandable(id: creditBalanceTransaction)
            self._discount = Expandable(id: discount)
            self.`type` = `type`
        }

        /// Type of the pretax credit amount referenced.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case creditBalanceTransaction = "credit_balance_transaction"
            case discount
        }
    }
}

// invoice_payment_method_options_konbini
extension Stripe.Shared {
    public struct Konbini: Codable, Hashable, Sendable {
        public init() {}
    }
}

// billing_credit_grants_resource_monetary_amount
extension Stripe.Shared {
    public struct Monetary: Codable, Hashable, Sendable {
        /// Three-letter ISO currency code, in lowercase.
        public var currency: String?
        /// A positive integer representing the amount.
        public var value: Int?

        public init(
            currency: String? = nil,
            value: Int? = nil
        ) {
            self.currency = currency
            self.value = value
        }
    }
}

// invoice_payment_method_options_payto
extension Stripe.Shared {
    public struct Payto: Codable, Hashable, Sendable {
        public var mandateOptions: Stripe.Shared.InvoiceMandateOptionsPayto?

        public init(
            mandateOptions: Stripe.Shared.InvoiceMandateOptionsPayto? = nil
        ) {
            self.mandateOptions = mandateOptions
        }
    }
}

// invoice_line_item_period
extension Stripe.Shared {
    public struct Period: Codable, Hashable, Sendable {
        /// The end of the period, which must be greater than or equal to the start.
        public var end: Date?
        /// The start of the period.
        public var start: Date?

        public init(
            end: Date? = nil,
            start: Date? = nil
        ) {
            self.end = end
            self.start = start
        }
    }
}

// credit_notes_pretax_credit_amount
extension Stripe.Shared {
    public struct PretaxCreditAmounts: Codable, Hashable, Sendable {
        /// The amount, in cents (or local equivalent), of the pretax credit amount.
        public var amount: Int?
        /// The credit balance transaction that was applied to get this pretax credit amount.
        @Expandable<Stripe.Ref.BillingCreditBalanceTransaction> public var creditBalanceTransaction: String?
        /// The discount that was applied to get this pretax credit amount.
        @Expandable<Stripe.Ref.Discount> public var discount: String?
        /// Type of the pretax credit amount referenced.
        public var `type`: Type?

        public init(
            amount: Int? = nil,
            creditBalanceTransaction: String? = nil,
            discount: String? = nil,
            `type`: Type? = nil
        ) {
            self.amount = amount
            self._creditBalanceTransaction = Expandable(id: creditBalanceTransaction)
            self._discount = Expandable(id: discount)
            self.`type` = `type`
        }

        /// Type of the pretax credit amount referenced.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case creditBalanceTransaction = "credit_balance_transaction"
            case discount
        }
    }
}

// billing_bill_resource_invoicing_pricing_pricing_price_details
extension Stripe.Shared {
    public struct PriceDetails: Codable, Hashable, Sendable {
        /// The ID of the price this item is associated with.
        @Expandable<Stripe.Ref.Price> public var price: String?
        /// The ID of the product this item is associated with.
        public var product: String?

        public init(
            price: String? = nil,
            product: String? = nil
        ) {
            self._price = Expandable(id: price)
            self.product = product
        }
    }
}

// billing_bill_resource_invoicing_pricing_pricing
extension Stripe.Shared {
    public struct Pricing: Codable, Hashable, Sendable {
        public var priceDetails: Stripe.Shared.PriceDetails?
        /// The type of the pricing details.
        public var `type`: String?
        /// The unit amount (in the `currency` specified) of the item which contains a decimal value with at most 12 decimal.
        public var unitAmountDecimal: String?

        public init(
            priceDetails: Stripe.Shared.PriceDetails? = nil,
            `type`: String? = nil,
            unitAmountDecimal: String? = nil
        ) {
            self.priceDetails = priceDetails
            self.`type` = `type`
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

// invoices_resource_shipping_cost
extension Stripe.Shared {
    public struct ShippingCost: Codable, Hashable, Sendable {
        /// Total shipping cost before any taxes are applied.
        public var amountSubtotal: Int?
        /// Total tax amount applied due to shipping costs.
        public var amountTax: Int?
        /// Total shipping cost after taxes are applied.
        public var amountTotal: Int?
        /// The ID of the ShippingRate for this invoice.
        @Expandable<Stripe.Ref.ShippingRate> public var shippingRate: String?
        /// The taxes applied to the shipping rate.
        public var taxes: [Stripe.Shared.Taxes]?

        public init(
            amountSubtotal: Int? = nil,
            amountTax: Int? = nil,
            amountTotal: Int? = nil,
            shippingRate: String? = nil,
            taxes: [Stripe.Shared.Taxes]? = nil
        ) {
            self.amountSubtotal = amountSubtotal
            self.amountTax = amountTax
            self.amountTotal = amountTotal
            self._shippingRate = Expandable(id: shippingRate)
            self.taxes = taxes
        }
    }
}

// subscription_item_billing_thresholds
extension Stripe.Shared {
    public struct SubscriptionItemBillingThresholds: Codable, Hashable, Sendable {
        /// Usage threshold that triggers the subscription to create an invoice.
        public var usageGte: Int?

        public init(
            usageGte: Int? = nil
        ) {
            self.usageGte = usageGte
        }
    }
}

// billing_bill_resource_invoicing_taxes_tax_rate_details
extension Stripe.Shared {
    public struct TaxRateDetails: Codable, Hashable, Sendable {
        /// ID of the tax rate.
        @Expandable<Stripe.Ref.TaxRate> public var taxRate: String?

        public init(
            taxRate: String? = nil
        ) {
            self._taxRate = Expandable(id: taxRate)
        }
    }
}

// subscription_transfer_data
extension Stripe.Shared {
    public struct TransferData: Codable, Hashable, Sendable {
        /// A non-negative decimal between 0 and 100, with at most two decimal places.
        public var amountPercent: Double?
        /// The account where funds from the payment will be transferred to upon payment success.
        @Expandable<Stripe.Ref.Account> public var destination: String?

        public init(
            amountPercent: Double? = nil,
            destination: String? = nil
        ) {
            self.amountPercent = amountPercent
            self._destination = Expandable(id: destination)
        }
    }
}

// invoice_payment_method_options_us_bank_account
extension Stripe.Shared {
    public struct UsBankAccount: Codable, Hashable, Sendable {
        public var financialConnections: Stripe.Shared.FinancialConnections?
        /// Bank account verification method.
        public var verificationMethod: VerificationMethod?

        public init(
            financialConnections: Stripe.Shared.FinancialConnections? = nil,
            verificationMethod: VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.verificationMethod = verificationMethod
        }

        /// Bank account verification method.
        public enum VerificationMethod: String, Codable, Hashable, Sendable {
            case automatic
            case instant
            case microdeposits
        }
    }
}
