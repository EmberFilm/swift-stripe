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

extension Stripe.Billing.Customer.Balance {
    /// Each customer has a Balance value, which denotes a debit or credit that's automatically applied to their next invoice.
    public struct Transaction: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The amount of the transaction.
        public var amount: Int?
        /// The ID of the checkout session (if any) that created the transaction.
        @Expandable<Stripe.Ref.CheckoutSession> public var checkoutSession: String?
        /// Time at which the object was created.
        public var created: Date?
        /// The ID of the credit note (if any) related to the transaction.
        @Expandable<Stripe.Ref.CreditNote> public var creditNote: String?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// The ID of the customer the transaction belongs to.
        @Expandable<Stripe.Ref.Customer> public var customer: String?
        /// The ID of an Account representing a customer that the transaction belongs to.
        public var customerAccount: String?
        /// An arbitrary string attached to the object.
        public var description: String?
        /// The customer's `balance` after the transaction was applied.
        public var endingBalance: Int?
        /// The ID of the invoice (if any) related to the transaction.
        @Expandable<Stripe.Ref.Invoice> public var invoice: String?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Transaction type: `adjustment`, `applied_to_invoice`, `credit_note`, `initial`, `invoice_overpaid`.
        public var `type`: Type?

        public init(
            id: ID,
            object: String,
            amount: Int? = nil,
            checkoutSession: String? = nil,
            created: Date? = nil,
            creditNote: String? = nil,
            currency: Stripe.Currency? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            endingBalance: Int? = nil,
            invoice: String? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            `type`: Type? = nil
        ) {
            self.id = id
            self.object = object
            self.amount = amount
            self._checkoutSession = Expandable(id: checkoutSession)
            self.created = created
            self._creditNote = Expandable(id: creditNote)
            self.currency = currency
            self._customer = Expandable(id: customer)
            self.customerAccount = customerAccount
            self.description = description
            self.endingBalance = endingBalance
            self._invoice = Expandable(id: invoice)
            self.livemode = livemode
            self.metadata = metadata
            self.`type` = `type`
        }

        /// Transaction type: `adjustment`, `applied_to_invoice`, `credit_note`, `initial`, `invoice_overpaid`.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case adjustment
            case appliedToInvoice = "applied_to_invoice"
            case checkoutSessionSubscriptionPayment = "checkout_session_subscription_payment"
            case checkoutSessionSubscriptionPaymentCanceled = "checkout_session_subscription_payment_canceled"
            case creditNote = "credit_note"
            case initial
            case invoiceOverpaid = "invoice_overpaid"
            case invoiceTooLarge = "invoice_too_large"
            case invoiceTooSmall = "invoice_too_small"
            case migration
            case unappliedFromInvoice = "unapplied_from_invoice"
            case unspentReceiverCredit = "unspent_receiver_credit"
        }
    }
}

extension Stripe.Ref.CustomerBalanceTransaction: Stripe.ResourceReference {
    public typealias Model = Stripe.Billing.Customer.Balance.Transaction
}
