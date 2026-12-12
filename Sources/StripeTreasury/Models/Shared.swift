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

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

// treasury_shared_resource_failure_details_ach
extension Stripe.Shared {
    public struct Ach: Codable, Hashable, Sendable {
        /// NACHA ACH return code.
        public var returnCode: String?
        /// NACHA ACH return reason.
        public var returnReason: String?

        public init(
            returnCode: String? = nil,
            returnReason: String? = nil
        ) {
            self.returnCode = returnCode
            self.returnReason = returnReason
        }
    }
}

// treasury_transactions_resource_balance_impact
extension Stripe.Shared {
    /// Change to a FinancialAccount's balance.
    public struct BalanceImpact: Codable, Hashable, Sendable {
        /// The change made to funds the user can spend right now.
        public var cash: Int?
        /// The change made to funds that are not spendable yet, but will become available at a later time.
        public var inboundPending: Int?
        /// The change made to funds in the account, but not spendable because they are being held for pending outbound flows.
        public var outboundPending: Int?

        public init(
            cash: Int? = nil,
            inboundPending: Int? = nil,
            outboundPending: Int? = nil
        ) {
            self.cash = cash
            self.inboundPending = inboundPending
            self.outboundPending = outboundPending
        }
    }
}

// received_payment_method_details_financial_account
extension Stripe.Shared {
    public struct FinancialAccount: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// The rails the ReceivedCredit was sent over.
        public var network: String?

        public init(
            id: ID,
            network: String? = nil
        ) {
            self.id = id
            self.network = network
        }
    }
}

// treasury_transactions_resource_flow_details
extension Stripe.Shared {
    public struct FlowDetails: Codable, Hashable, Sendable {
        /// Type of the flow that created the Transaction.
        public var `type`: Type?
        /// The payload `type` selects.
        public var details: Details

        fileprivate enum CodingKeys: String, CodingKey {
            case `type`
            case creditReversal
            case debitReversal
            case inboundTransfer
            case issuingAuthorization
            case outboundPayment
            case outboundTransfer
            case receivedCredit
            case receivedDebit
        }

        public init(
            `type`: Type? = nil,
            details: Details
        ) {
            self.`type` = `type`
            self.details = details
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
            self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeIfPresent(`type`, forKey: .`type`)
            try details.encode(into: &container)
        }

        /// Type of the flow that created the Transaction.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case creditReversal = "credit_reversal"
            case debitReversal = "debit_reversal"
            case inboundTransfer = "inbound_transfer"
            case issuingAuthorization = "issuing_authorization"
            case other
            case outboundPayment = "outbound_payment"
            case outboundTransfer = "outbound_transfer"
            case receivedCredit = "received_credit"
            case receivedDebit = "received_debit"
        }

        /// The payload `type` selects; `unknown` carries a type this package does not model.
        public indirect enum Details: Hashable, Sendable {
            case creditReversal(Stripe.Treasury.CreditReversal)
            case debitReversal(Stripe.Treasury.DebitReversal)
            case inboundTransfer(Stripe.Treasury.InboundTransfer)
            case issuingAuthorization(Authorization)
            case outboundPayment(Stripe.Treasury.OutboundPayment)
            case outboundTransfer(Stripe.Treasury.OutboundTransfer)
            case receivedCredit(Stripe.Treasury.ReceivedCredit)
            case receivedDebit(Stripe.Treasury.ReceivedDebit)
            case other
            case unknown(type: String)

            public var creditReversal: Stripe.Treasury.CreditReversal? {
                if case .creditReversal(let value) = self { return value }
                return nil
            }
            public var debitReversal: Stripe.Treasury.DebitReversal? {
                if case .debitReversal(let value) = self { return value }
                return nil
            }
            public var inboundTransfer: Stripe.Treasury.InboundTransfer? {
                if case .inboundTransfer(let value) = self { return value }
                return nil
            }
            public var issuingAuthorization: Authorization? {
                if case .issuingAuthorization(let value) = self { return value }
                return nil
            }
            public var outboundPayment: Stripe.Treasury.OutboundPayment? {
                if case .outboundPayment(let value) = self { return value }
                return nil
            }
            public var outboundTransfer: Stripe.Treasury.OutboundTransfer? {
                if case .outboundTransfer(let value) = self { return value }
                return nil
            }
            public var receivedCredit: Stripe.Treasury.ReceivedCredit? {
                if case .receivedCredit(let value) = self { return value }
                return nil
            }
            public var receivedDebit: Stripe.Treasury.ReceivedDebit? {
                if case .receivedDebit(let value) = self { return value }
                return nil
            }

            fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                switch type {
                case "credit_reversal":
                    if let value = try container.decodeIfPresent(Stripe.Treasury.CreditReversal.self, forKey: .creditReversal) {
                        self = .creditReversal(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "debit_reversal":
                    if let value = try container.decodeIfPresent(Stripe.Treasury.DebitReversal.self, forKey: .debitReversal) {
                        self = .debitReversal(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "inbound_transfer":
                    if let value = try container.decodeIfPresent(Stripe.Treasury.InboundTransfer.self, forKey: .inboundTransfer) {
                        self = .inboundTransfer(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "issuing_authorization":
                    if let value = try container.decodeIfPresent(Authorization.self, forKey: .issuingAuthorization) {
                        self = .issuingAuthorization(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "outbound_payment":
                    if let value = try container.decodeIfPresent(Stripe.Treasury.OutboundPayment.self, forKey: .outboundPayment) {
                        self = .outboundPayment(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "outbound_transfer":
                    if let value = try container.decodeIfPresent(Stripe.Treasury.OutboundTransfer.self, forKey: .outboundTransfer) {
                        self = .outboundTransfer(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "received_credit":
                    if let value = try container.decodeIfPresent(Stripe.Treasury.ReceivedCredit.self, forKey: .receivedCredit) {
                        self = .receivedCredit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "received_debit":
                    if let value = try container.decodeIfPresent(Stripe.Treasury.ReceivedDebit.self, forKey: .receivedDebit) {
                        self = .receivedDebit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "other": self = .other
                default: self = .unknown(type: type)
                }
            }

            fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                switch self {
                case .creditReversal(let value): try container.encode(value, forKey: .creditReversal)
                case .debitReversal(let value): try container.encode(value, forKey: .debitReversal)
                case .inboundTransfer(let value): try container.encode(value, forKey: .inboundTransfer)
                case .issuingAuthorization(let value): try container.encode(value, forKey: .issuingAuthorization)
                case .outboundPayment(let value): try container.encode(value, forKey: .outboundPayment)
                case .outboundTransfer(let value): try container.encode(value, forKey: .outboundTransfer)
                case .receivedCredit(let value): try container.encode(value, forKey: .receivedCredit)
                case .receivedDebit(let value): try container.encode(value, forKey: .receivedDebit)
                default: break
                }
            }
        }
    }
}

// treasury_shared_resource_initiating_payment_method_details_initiating_payment_method_details
extension Stripe.Shared {
    public struct InitiatingPaymentMethodDetails: Codable, Hashable, Sendable {
        /// Set when `type` is `balance`.
        public var balance: String?
        public var billingDetails: Stripe.Shared.TreasurySharedResourceBillingDetails?
        public var financialAccount: Stripe.Shared.FinancialAccount?
        /// Set when `type` is `issuing_card`.
        public var issuingCard: String?
        /// Polymorphic type matching the originating money movement's source.
        public var `type`: Type?
        public var usBankAccount: Stripe.Shared.TreasurySharedResourceInitiatingPaymentMethodDetailsUsBankAccount?

        public init(
            balance: String? = nil,
            billingDetails: Stripe.Shared.TreasurySharedResourceBillingDetails? = nil,
            financialAccount: Stripe.Shared.FinancialAccount? = nil,
            issuingCard: String? = nil,
            `type`: Type? = nil,
            usBankAccount: Stripe.Shared.TreasurySharedResourceInitiatingPaymentMethodDetailsUsBankAccount? = nil
        ) {
            self.balance = balance
            self.billingDetails = billingDetails
            self.financialAccount = financialAccount
            self.issuingCard = issuingCard
            self.`type` = `type`
            self.usBankAccount = usBankAccount
        }

        /// Polymorphic type matching the originating money movement's source.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case balance
            case financialAccount = "financial_account"
            case issuingCard = "issuing_card"
            case stripe
            case usBankAccount = "us_bank_account"
        }
    }
}

// treasury_shared_resource_failure_details_network_details
extension Stripe.Shared {
    public struct NetworkDetails: Codable, Hashable, Sendable {
        /// ACH return details.
        public var ach: Stripe.Shared.Ach?

        public init(
            ach: Stripe.Shared.Ach? = nil
        ) {
            self.ach = ach
        }
    }
}

// treasury_shared_resource_billing_details
extension Stripe.Shared {
    public struct TreasurySharedResourceBillingDetails: Codable, Hashable, Sendable {
        public var address: Address?
        /// Email address.
        public var email: String?
        /// Full name.
        public var name: String?

        public init(
            address: Address? = nil,
            email: String? = nil,
            name: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
        }
    }
}

// treasury_shared_resource_initiating_payment_method_details_us_bank_account
extension Stripe.Shared {
    public struct TreasurySharedResourceInitiatingPaymentMethodDetailsUsBankAccount: Codable, Hashable, Sendable {
        /// Bank name.
        public var bankName: String?
        /// The last four digits of the bank account number.
        public var last4: String?
        /// The routing number for the bank account.
        public var routingNumber: String?

        public init(
            bankName: String? = nil,
            last4: String? = nil,
            routingNumber: String? = nil
        ) {
            self.bankName = bankName
            self.last4 = last4
            self.routingNumber = routingNumber
        }
    }
}
