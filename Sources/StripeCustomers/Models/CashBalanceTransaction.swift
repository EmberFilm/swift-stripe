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
import StripePaymentMethods
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Customers {
    /// Customers with certain payments enabled have a cash balance, representing funds that were paid by the customer to a.
    public struct CashBalanceTransaction: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: String?
        /// The customer whose available cash balance changed as a result of this transaction.
        @Expandable<Stripe.Ref.Customer> public var customer: String?
        /// The ID of an Account representing a customer whose available cash balance changed as a result of this transaction.
        public var customerAccount: String?
        /// The total available cash balance for the specified currency after this transaction was applied.
        public var endingBalance: Int?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The amount by which the cash balance changed, represented in the smallest currency unit.
        public var netAmount: Int?
        /// The type of the cash balance transaction.
        public var `type`: Type?
        /// The payload `type` selects.
        public var details: Details

        fileprivate enum CodingKeys: String, CodingKey {
            case id
            case object
            case created
            case currency
            case customer
            case customerAccount
            case endingBalance
            case livemode
            case netAmount
            case `type`
            case adjustedForOverdraft
            case appliedToPayment
            case funded
            case refundedFromPayment
            case transferredToBalance
            case unappliedFromPayment
        }

        public init(
            id: ID,
            object: String,
            created: Date? = nil,
            currency: String? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBalance: Int? = nil,
            livemode: Bool? = nil,
            netAmount: Int? = nil,
            `type`: Type? = nil,
            details: Details
        ) {
            self.id = id
            self.object = object
            self.created = created
            self.currency = currency
            self._customer = Expandable(id: customer)
            self.customerAccount = customerAccount
            self.endingBalance = endingBalance
            self.livemode = livemode
            self.netAmount = netAmount
            self.`type` = `type`
            self.details = details
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.id = try container.decode(ID.self, forKey: .id)
            self.object = try container.decode(String.self, forKey: .object)
            self.created = try container.decodeIfPresent(Date.self, forKey: .created)
            self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
            self._customer = try container.decode(Expandable<Stripe.Ref.Customer>.self, forKey: .customer)
            self.customerAccount = try container.decodeIfPresent(String.self, forKey: .customerAccount)
            self.endingBalance = try container.decodeIfPresent(Int.self, forKey: .endingBalance)
            self.livemode = try container.decodeIfPresent(Bool.self, forKey: .livemode)
            self.netAmount = try container.decodeIfPresent(Int.self, forKey: .netAmount)
            self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
            self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(id, forKey: .id)
            try container.encode(object, forKey: .object)
            try container.encodeIfPresent(created, forKey: .created)
            try container.encodeIfPresent(currency, forKey: .currency)
            try container.encode(_customer, forKey: .customer)
            try container.encodeIfPresent(customerAccount, forKey: .customerAccount)
            try container.encodeIfPresent(endingBalance, forKey: .endingBalance)
            try container.encodeIfPresent(livemode, forKey: .livemode)
            try container.encodeIfPresent(netAmount, forKey: .netAmount)
            try container.encodeIfPresent(`type`, forKey: .`type`)
            try details.encode(into: &container)
        }

        /// The type of the cash balance transaction.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case adjustedForOverdraft = "adjusted_for_overdraft"
            case appliedToPayment = "applied_to_payment"
            case funded
            case fundingReversed = "funding_reversed"
            case refundedFromPayment = "refunded_from_payment"
            case returnCanceled = "return_canceled"
            case returnInitiated = "return_initiated"
            case transferredToBalance = "transferred_to_balance"
            case unappliedFromPayment = "unapplied_from_payment"
        }

        public struct AdjustedForOverdraft: Codable, Hashable, Sendable {
            /// The Balance Transaction that corresponds to funds taken out of your Stripe balance.
            @Expandable<Stripe.Ref.BalanceTransaction> public var balanceTransaction: String?
            /// The Cash Balance Transaction that brought the customer balance negative, triggering the clawback of funds.
            @Expandable<Stripe.Ref.CustomerCashBalanceTransaction> public var linkedTransaction: String?

            public init(
                balanceTransaction: String? = nil,
                linkedTransaction: String? = nil
            ) {
                self._balanceTransaction = Expandable(id: balanceTransaction)
                self._linkedTransaction = Expandable(id: linkedTransaction)
            }
        }

        public struct AppliedToPayment: Codable, Hashable, Sendable {
            /// The Payment Intent that funds were applied to.
            @Expandable<Stripe.Ref.PaymentIntent> public var paymentIntent: String?

            public init(
                paymentIntent: String? = nil
            ) {
                self._paymentIntent = Expandable(id: paymentIntent)
            }
        }

        public struct Funded: Codable, Hashable, Sendable {
            public var bankTransfer: BankTransfer?

            public init(
                bankTransfer: BankTransfer? = nil
            ) {
                self.bankTransfer = bankTransfer
            }

            public struct BankTransfer: Codable, Hashable, Sendable {
                /// The user-supplied reference field on the bank transfer.
                public var reference: String?
                /// The funding method type used to fund the customer balance.
                public var `type`: Type?
                /// The payload `type` selects.
                public var details: Details

                fileprivate enum CodingKeys: String, CodingKey {
                    case reference
                    case `type`
                    case euBankTransfer
                    case gbBankTransfer
                    case jpBankTransfer
                    case usBankTransfer
                }

                public init(
                    reference: String? = nil,
                    `type`: Type? = nil,
                    details: Details
                ) {
                    self.reference = reference
                    self.`type` = `type`
                    self.details = details
                }

                public init(from decoder: any Decoder) throws {
                    let container = try decoder.container(keyedBy: CodingKeys.self)
                    self.reference = try container.decodeIfPresent(String.self, forKey: .reference)
                    self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
                    self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
                }

                public func encode(to encoder: any Encoder) throws {
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encodeIfPresent(reference, forKey: .reference)
                    try container.encodeIfPresent(`type`, forKey: .`type`)
                    try details.encode(into: &container)
                }

                /// The funding method type used to fund the customer balance.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case euBankTransfer = "eu_bank_transfer"
                    case gbBankTransfer = "gb_bank_transfer"
                    case jpBankTransfer = "jp_bank_transfer"
                    case mxBankTransfer = "mx_bank_transfer"
                    case usBankTransfer = "us_bank_transfer"
                }

                public struct EuBankTransfer: Codable, Hashable, Sendable {
                    /// The BIC of the bank of the sender of the funding.
                    public var bic: String?
                    /// The last 4 digits of the IBAN of the sender of the funding.
                    public var ibanLast4: String?
                    /// The full name of the sender, as supplied by the sending bank.
                    public var senderName: String?

                    public init(
                        bic: String? = nil,
                        ibanLast4: String? = nil,
                        senderName: String? = nil
                    ) {
                        self.bic = bic
                        self.ibanLast4 = ibanLast4
                        self.senderName = senderName
                    }
                }

                public struct GbBankTransfer: Codable, Hashable, Sendable {
                    /// The last 4 digits of the account number of the sender of the funding.
                    public var accountNumberLast4: String?
                    /// The full name of the sender, as supplied by the sending bank.
                    public var senderName: String?
                    /// The sort code of the bank of the sender of the funding.
                    public var sortCode: String?

                    public init(
                        accountNumberLast4: String? = nil,
                        senderName: String? = nil,
                        sortCode: String? = nil
                    ) {
                        self.accountNumberLast4 = accountNumberLast4
                        self.senderName = senderName
                        self.sortCode = sortCode
                    }
                }

                public struct JpBankTransfer: Codable, Hashable, Sendable {
                    /// The name of the bank of the sender of the funding.
                    public var senderBank: String?
                    /// The name of the bank branch of the sender of the funding.
                    public var senderBranch: String?
                    /// The full name of the sender, as supplied by the sending bank.
                    public var senderName: String?

                    public init(
                        senderBank: String? = nil,
                        senderBranch: String? = nil,
                        senderName: String? = nil
                    ) {
                        self.senderBank = senderBank
                        self.senderBranch = senderBranch
                        self.senderName = senderName
                    }
                }

                public struct UsBankTransfer: Codable, Hashable, Sendable {
                    /// The banking network used for this funding.
                    public var network: Network?
                    /// The full name of the sender, as supplied by the sending bank.
                    public var senderName: String?

                    public init(
                        network: Network? = nil,
                        senderName: String? = nil
                    ) {
                        self.network = network
                        self.senderName = senderName
                    }

                    /// The banking network used for this funding.
                    public enum Network: String, Codable, Hashable, Sendable {
                        case ach
                        case domesticWireUs = "domestic_wire_us"
                        case fednow
                        case rtp
                        case swift
                    }
                }

                /// The payload `type` selects; `unknown` carries a type this package does not model.
                public indirect enum Details: Hashable, Sendable {
                    case euBankTransfer(EuBankTransfer)
                    case gbBankTransfer(GbBankTransfer)
                    case jpBankTransfer(JpBankTransfer)
                    case usBankTransfer(UsBankTransfer)
                    case mxBankTransfer
                    case unknown(type: String)

                    public var euBankTransfer: EuBankTransfer? {
                        if case .euBankTransfer(let value) = self { return value }
                        return nil
                    }
                    public var gbBankTransfer: GbBankTransfer? {
                        if case .gbBankTransfer(let value) = self { return value }
                        return nil
                    }
                    public var jpBankTransfer: JpBankTransfer? {
                        if case .jpBankTransfer(let value) = self { return value }
                        return nil
                    }
                    public var usBankTransfer: UsBankTransfer? {
                        if case .usBankTransfer(let value) = self { return value }
                        return nil
                    }

                    fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                        switch type {
                        case "eu_bank_transfer":
                            if let value = try container.decodeIfPresent(EuBankTransfer.self, forKey: .euBankTransfer) {
                                self = .euBankTransfer(value)
                            } else {
                                self = .unknown(type: type)
                            }
                        case "gb_bank_transfer":
                            if let value = try container.decodeIfPresent(GbBankTransfer.self, forKey: .gbBankTransfer) {
                                self = .gbBankTransfer(value)
                            } else {
                                self = .unknown(type: type)
                            }
                        case "jp_bank_transfer":
                            if let value = try container.decodeIfPresent(JpBankTransfer.self, forKey: .jpBankTransfer) {
                                self = .jpBankTransfer(value)
                            } else {
                                self = .unknown(type: type)
                            }
                        case "us_bank_transfer":
                            if let value = try container.decodeIfPresent(UsBankTransfer.self, forKey: .usBankTransfer) {
                                self = .usBankTransfer(value)
                            } else {
                                self = .unknown(type: type)
                            }
                        case "mx_bank_transfer": self = .mxBankTransfer
                        default: self = .unknown(type: type)
                        }
                    }

                    fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                        switch self {
                        case .euBankTransfer(let value): try container.encode(value, forKey: .euBankTransfer)
                        case .gbBankTransfer(let value): try container.encode(value, forKey: .gbBankTransfer)
                        case .jpBankTransfer(let value): try container.encode(value, forKey: .jpBankTransfer)
                        case .usBankTransfer(let value): try container.encode(value, forKey: .usBankTransfer)
                        default: break
                        }
                    }
                }
            }
        }

        public struct RefundedFromPayment: Codable, Hashable, Sendable {
            /// The Refund that moved these funds into the customer's cash balance.
            @Expandable<Stripe.Ref.Refund> public var refund: String?

            public init(
                refund: String? = nil
            ) {
                self._refund = Expandable(id: refund)
            }
        }

        public struct TransferredToBalance: Codable, Hashable, Sendable {
            /// The Balance Transaction that corresponds to funds transferred to your Stripe balance.
            @Expandable<Stripe.Ref.BalanceTransaction> public var balanceTransaction: String?

            public init(
                balanceTransaction: String? = nil
            ) {
                self._balanceTransaction = Expandable(id: balanceTransaction)
            }
        }

        public struct UnappliedFromPayment: Codable, Hashable, Sendable {
            /// The Payment Intent that funds were unapplied from.
            @Expandable<Stripe.Ref.PaymentIntent> public var paymentIntent: String?

            public init(
                paymentIntent: String? = nil
            ) {
                self._paymentIntent = Expandable(id: paymentIntent)
            }
        }

        /// The payload `type` selects; `unknown` carries a type this package does not model.
        public indirect enum Details: Hashable, Sendable {
            case adjustedForOverdraft(AdjustedForOverdraft)
            case appliedToPayment(AppliedToPayment)
            case funded(Funded)
            case refundedFromPayment(RefundedFromPayment)
            case transferredToBalance(TransferredToBalance)
            case unappliedFromPayment(UnappliedFromPayment)
            case fundingReversed
            case returnCanceled
            case returnInitiated
            case unknown(type: String)

            public var adjustedForOverdraft: AdjustedForOverdraft? {
                if case .adjustedForOverdraft(let value) = self { return value }
                return nil
            }
            public var appliedToPayment: AppliedToPayment? {
                if case .appliedToPayment(let value) = self { return value }
                return nil
            }
            public var funded: Funded? {
                if case .funded(let value) = self { return value }
                return nil
            }
            public var refundedFromPayment: RefundedFromPayment? {
                if case .refundedFromPayment(let value) = self { return value }
                return nil
            }
            public var transferredToBalance: TransferredToBalance? {
                if case .transferredToBalance(let value) = self { return value }
                return nil
            }
            public var unappliedFromPayment: UnappliedFromPayment? {
                if case .unappliedFromPayment(let value) = self { return value }
                return nil
            }

            fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                switch type {
                case "adjusted_for_overdraft":
                    if let value = try container.decodeIfPresent(AdjustedForOverdraft.self, forKey: .adjustedForOverdraft) {
                        self = .adjustedForOverdraft(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "applied_to_payment":
                    if let value = try container.decodeIfPresent(AppliedToPayment.self, forKey: .appliedToPayment) {
                        self = .appliedToPayment(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "funded":
                    if let value = try container.decodeIfPresent(Funded.self, forKey: .funded) {
                        self = .funded(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "refunded_from_payment":
                    if let value = try container.decodeIfPresent(RefundedFromPayment.self, forKey: .refundedFromPayment) {
                        self = .refundedFromPayment(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "transferred_to_balance":
                    if let value = try container.decodeIfPresent(TransferredToBalance.self, forKey: .transferredToBalance) {
                        self = .transferredToBalance(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "unapplied_from_payment":
                    if let value = try container.decodeIfPresent(UnappliedFromPayment.self, forKey: .unappliedFromPayment) {
                        self = .unappliedFromPayment(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "funding_reversed": self = .fundingReversed
                case "return_canceled": self = .returnCanceled
                case "return_initiated": self = .returnInitiated
                default: self = .unknown(type: type)
                }
            }

            fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                switch self {
                case .adjustedForOverdraft(let value): try container.encode(value, forKey: .adjustedForOverdraft)
                case .appliedToPayment(let value): try container.encode(value, forKey: .appliedToPayment)
                case .funded(let value): try container.encode(value, forKey: .funded)
                case .refundedFromPayment(let value): try container.encode(value, forKey: .refundedFromPayment)
                case .transferredToBalance(let value): try container.encode(value, forKey: .transferredToBalance)
                case .unappliedFromPayment(let value): try container.encode(value, forKey: .unappliedFromPayment)
                default: break
                }
            }
        }
    }
}

extension Stripe.Ref.CustomerCashBalanceTransaction: Stripe.ResourceReference {
    public typealias Model = Stripe.Customers.CashBalanceTransaction
}
