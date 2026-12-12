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

extension Stripe {
    /// Some payment methods have no required amount that a customer must send.
    public struct SourceTransaction: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        public var achCreditTransfer: AchCreditTransfer?
        /// A positive integer in the smallest currency unit (that is, 100 cents for $1.00, or 1 for ¥1, Japanese Yen being a.
        public var amount: Int?
        public var chfCreditTransfer: ChfCreditTransfer?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        public var gbpCreditTransfer: GbpCreditTransfer?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        public var paperCheck: PaperCheck?
        public var sepaCreditTransfer: SepaCreditTransfer?
        /// The ID of the source this transaction is attached to.
        public var source: String?
        /// The status of the transaction, one of `succeeded`, `pending`, or `failed`.
        public var status: String?
        /// The type of source this transaction is attached to.
        public var `type`: Type?

        public init(
            id: ID,
            object: String,
            achCreditTransfer: AchCreditTransfer? = nil,
            amount: Int? = nil,
            chfCreditTransfer: ChfCreditTransfer? = nil,
            created: Date? = nil,
            currency: Stripe.Currency? = nil,
            gbpCreditTransfer: GbpCreditTransfer? = nil,
            livemode: Bool? = nil,
            paperCheck: PaperCheck? = nil,
            sepaCreditTransfer: SepaCreditTransfer? = nil,
            source: String? = nil,
            status: String? = nil,
            `type`: Type? = nil
        ) {
            self.id = id
            self.object = object
            self.achCreditTransfer = achCreditTransfer
            self.amount = amount
            self.chfCreditTransfer = chfCreditTransfer
            self.created = created
            self.currency = currency
            self.gbpCreditTransfer = gbpCreditTransfer
            self.livemode = livemode
            self.paperCheck = paperCheck
            self.sepaCreditTransfer = sepaCreditTransfer
            self.source = source
            self.status = status
            self.`type` = `type`
        }

        /// The type of source this transaction is attached to.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case achCreditTransfer = "ach_credit_transfer"
            case achDebit = "ach_debit"
            case alipay
            case bancontact
            case card
            case cardPresent = "card_present"
            case eps
            case giropay
            case ideal
            case klarna
            case multibanco
            case p24
            case sepaDebit = "sepa_debit"
            case sofort
            case threeDSecure = "three_d_secure"
            case wechat
        }

        public struct AchCreditTransfer: Codable, Hashable, Sendable {
            /// Customer data associated with the transfer.
            public var customerData: String?
            /// Bank account fingerprint associated with the transfer.
            public var fingerprint: String?
            /// Last 4 digits of the account number associated with the transfer.
            public var last4: String?
            /// Routing number associated with the transfer.
            public var routingNumber: String?

            public init(
                customerData: String? = nil,
                fingerprint: String? = nil,
                last4: String? = nil,
                routingNumber: String? = nil
            ) {
                self.customerData = customerData
                self.fingerprint = fingerprint
                self.last4 = last4
                self.routingNumber = routingNumber
            }
        }

        public struct ChfCreditTransfer: Codable, Hashable, Sendable {
            /// Reference associated with the transfer.
            public var reference: String?
            /// Sender's country address.
            public var senderAddressCountry: String?
            /// Sender's line 1 address.
            public var senderAddressLine1: String?
            /// Sender's bank account IBAN.
            public var senderIban: String?
            /// Sender's name.
            public var senderName: String?

            public init(
                reference: String? = nil,
                senderAddressCountry: String? = nil,
                senderAddressLine1: String? = nil,
                senderIban: String? = nil,
                senderName: String? = nil
            ) {
                self.reference = reference
                self.senderAddressCountry = senderAddressCountry
                self.senderAddressLine1 = senderAddressLine1
                self.senderIban = senderIban
                self.senderName = senderName
            }
        }

        public struct GbpCreditTransfer: Codable, Hashable, Sendable {
            /// Bank account fingerprint associated with the Stripe owned bank account receiving the transfer.
            public var fingerprint: String?
            /// The credit transfer rails the sender used to push this transfer.
            public var fundingMethod: String?
            /// Last 4 digits of sender account number associated with the transfer.
            public var last4: String?
            /// Sender entered arbitrary information about the transfer.
            public var reference: String?
            /// Sender account number associated with the transfer.
            public var senderAccountNumber: String?
            /// Sender name associated with the transfer.
            public var senderName: String?
            /// Sender sort code associated with the transfer.
            public var senderSortCode: String?

            public init(
                fingerprint: String? = nil,
                fundingMethod: String? = nil,
                last4: String? = nil,
                reference: String? = nil,
                senderAccountNumber: String? = nil,
                senderName: String? = nil,
                senderSortCode: String? = nil
            ) {
                self.fingerprint = fingerprint
                self.fundingMethod = fundingMethod
                self.last4 = last4
                self.reference = reference
                self.senderAccountNumber = senderAccountNumber
                self.senderName = senderName
                self.senderSortCode = senderSortCode
            }
        }

        public struct PaperCheck: Codable, Hashable, Sendable {
            /// Time at which the deposited funds will be available for use.
            public var availableAt: String?
            /// Comma-separated list of invoice IDs associated with the paper check.
            public var invoices: String?

            public init(
                availableAt: String? = nil,
                invoices: String? = nil
            ) {
                self.availableAt = availableAt
                self.invoices = invoices
            }
        }

        public struct SepaCreditTransfer: Codable, Hashable, Sendable {
            /// Reference associated with the transfer.
            public var reference: String?
            /// Sender's bank account IBAN.
            public var senderIban: String?
            /// Sender's name.
            public var senderName: String?

            public init(
                reference: String? = nil,
                senderIban: String? = nil,
                senderName: String? = nil
            ) {
                self.reference = reference
                self.senderIban = senderIban
                self.senderName = senderName
            }
        }
    }
}

extension Stripe.Ref.SourceTransaction: Stripe.ResourceReference {
    public typealias Model = Stripe.SourceTransaction
}
