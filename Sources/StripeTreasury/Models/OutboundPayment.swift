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

extension Stripe.Treasury {
    /// Legacy OutboundPayments are part of the v1 version of Treasury for platforms and do not support many of the features.
    public struct OutboundPayment: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Amount (in cents) transferred.
        public var amount: Int?
        /// Returns `true` if the object can be canceled, and `false` otherwise.
        public var cancelable: Bool?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// ID of the customer to whom an OutboundPayment is sent.
        public var customer: String?
        /// An arbitrary string attached to the object.
        public var description: String?
        /// The PaymentMethod via which an OutboundPayment is sent.
        public var destinationPaymentMethod: String?
        /// Details about the PaymentMethod for an OutboundPayment.
        public var destinationPaymentMethodDetails: DestinationPaymentMethodDetails?
        /// Details about the end user.
        public var endUserDetails: EndUserDetails?
        /// The date when funds are expected to arrive in the destination account.
        public var expectedArrivalDate: Date?
        /// The FinancialAccount that funds were pulled from.
        public var financialAccount: String?
        /// A hosted transaction receipt URL that is provided when money movement is considered regulated under Stripe's money.
        public var hostedRegulatoryReceiptUrl: String?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Details about a returned OutboundPayment.
        public var returnedDetails: ReturnedDetails?
        /// The description that appears on the receiving end for an OutboundPayment (for example, bank statement for external.
        public var statementDescriptor: String?
        /// Current status of the OutboundPayment: `processing`, `failed`, `posted`, `returned`, `canceled`.
        public var status: Status?
        public var statusTransitions: StatusTransitions?
        /// Details about network-specific tracking information if available.
        public var trackingDetails: TrackingDetails?
        /// The Transaction associated with this object.
        @Expandable<Stripe.Ref.TreasuryTransaction> public var transaction: String?

        public init(
            id: ID,
            object: String,
            amount: Int? = nil,
            cancelable: Bool? = nil,
            created: Date? = nil,
            currency: Stripe.Currency? = nil,
            customer: String? = nil,
            description: String? = nil,
            destinationPaymentMethod: String? = nil,
            destinationPaymentMethodDetails: DestinationPaymentMethodDetails? = nil,
            endUserDetails: EndUserDetails? = nil,
            expectedArrivalDate: Date? = nil,
            financialAccount: String? = nil,
            hostedRegulatoryReceiptUrl: String? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            returnedDetails: ReturnedDetails? = nil,
            statementDescriptor: String? = nil,
            status: Status? = nil,
            statusTransitions: StatusTransitions? = nil,
            trackingDetails: TrackingDetails? = nil,
            transaction: String? = nil
        ) {
            self.id = id
            self.object = object
            self.amount = amount
            self.cancelable = cancelable
            self.created = created
            self.currency = currency
            self.customer = customer
            self.description = description
            self.destinationPaymentMethod = destinationPaymentMethod
            self.destinationPaymentMethodDetails = destinationPaymentMethodDetails
            self.endUserDetails = endUserDetails
            self.expectedArrivalDate = expectedArrivalDate
            self.financialAccount = financialAccount
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.livemode = livemode
            self.metadata = metadata
            self.returnedDetails = returnedDetails
            self.statementDescriptor = statementDescriptor
            self.status = status
            self.statusTransitions = statusTransitions
            self.trackingDetails = trackingDetails
            self._transaction = Expandable(id: transaction)
        }

        /// Current status of the OutboundPayment: `processing`, `failed`, `posted`, `returned`, `canceled`.
        public enum Status: String, Codable, Hashable, Sendable {
            case canceled
            case failed
            case posted
            case processing
            case returned
        }

        public struct DestinationPaymentMethodDetails: Codable, Hashable, Sendable {
            public var billingDetails: Stripe.Shared.TreasurySharedResourceBillingDetails?
            public var financialAccount: FinancialAccount?
            /// The type of the payment method used in the OutboundPayment.
            public var `type`: Type?
            public var usBankAccount: UsBankAccount?

            public init(
                billingDetails: Stripe.Shared.TreasurySharedResourceBillingDetails? = nil,
                financialAccount: FinancialAccount? = nil,
                `type`: Type? = nil,
                usBankAccount: UsBankAccount? = nil
            ) {
                self.billingDetails = billingDetails
                self.financialAccount = financialAccount
                self.`type` = `type`
                self.usBankAccount = usBankAccount
            }

            /// The type of the payment method used in the OutboundPayment.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case financialAccount = "financial_account"
                case usBankAccount = "us_bank_account"
            }

            public struct FinancialAccount: Codable, Hashable, Sendable, Identifiable {
                public typealias ID = String
                public let id: ID
                /// The rails used to send funds.
                public var network: String?

                public init(
                    id: ID,
                    network: String? = nil
                ) {
                    self.id = id
                    self.network = network
                }
            }

            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Account holder type: individual or company.
                public var accountHolderType: AccountHolderType?
                /// Account type: checkings or savings.
                public var accountType: AccountType?
                /// Name of the bank associated with the bank account.
                public var bankName: String?
                /// Uniquely identifies this particular bank account.
                public var fingerprint: String?
                /// Last four digits of the bank account number.
                public var last4: String?
                /// ID of the mandate used to make this payment.
                @Expandable<Stripe.Ref.Mandate> public var mandate: String?
                /// The network rails used.
                public var network: Network?
                /// Routing number of the bank account.
                public var routingNumber: String?

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    accountType: AccountType? = nil,
                    bankName: String? = nil,
                    fingerprint: String? = nil,
                    last4: String? = nil,
                    mandate: String? = nil,
                    network: Network? = nil,
                    routingNumber: String? = nil
                ) {
                    self.accountHolderType = accountHolderType
                    self.accountType = accountType
                    self.bankName = bankName
                    self.fingerprint = fingerprint
                    self.last4 = last4
                    self._mandate = Expandable(id: mandate)
                    self.network = network
                    self.routingNumber = routingNumber
                }

                /// Account holder type: individual or company.
                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                /// Account type: checkings or savings.
                public enum AccountType: String, Codable, Hashable, Sendable {
                    case checking
                    case savings
                }

                /// The network rails used.
                public enum Network: String, Codable, Hashable, Sendable {
                    case ach
                    case usDomesticWire = "us_domestic_wire"
                }
            }
        }

        public struct EndUserDetails: Codable, Hashable, Sendable {
            /// IP address of the user initiating the OutboundPayment.
            public var ipAddress: String?
            /// `true` if the OutboundPayment creation request is being made on behalf of an end user by a platform.
            public var present: Bool?

            public init(
                ipAddress: String? = nil,
                present: Bool? = nil
            ) {
                self.ipAddress = ipAddress
                self.present = present
            }
        }

        public struct ReturnedDetails: Codable, Hashable, Sendable {
            /// Reason for the return.
            public var code: Code?
            /// Money movement network-specific details regarding the failure.
            public var networkDetails: Stripe.Shared.NetworkDetails?
            /// The Transaction associated with this object.
            @Expandable<Stripe.Ref.TreasuryTransaction> public var transaction: String?

            public init(
                code: Code? = nil,
                networkDetails: Stripe.Shared.NetworkDetails? = nil,
                transaction: String? = nil
            ) {
                self.code = code
                self.networkDetails = networkDetails
                self._transaction = Expandable(id: transaction)
            }

            /// Reason for the return.
            public enum Code: String, Codable, Hashable, Sendable {
                case accountClosed = "account_closed"
                case accountFrozen = "account_frozen"
                case bankAccountRestricted = "bank_account_restricted"
                case bankOwnershipChanged = "bank_ownership_changed"
                case declined
                case incorrectAccountHolderName = "incorrect_account_holder_name"
                case invalidAccountNumber = "invalid_account_number"
                case invalidCurrency = "invalid_currency"
                case noAccount = "no_account"
                case other
            }
        }

        public struct StatusTransitions: Codable, Hashable, Sendable {
            /// Timestamp describing when an OutboundPayment changed status to `canceled`.
            public var canceledAt: Date?
            /// Timestamp describing when an OutboundPayment changed status to `failed`.
            public var failedAt: Date?
            /// Timestamp describing when an OutboundPayment changed status to `posted`.
            public var postedAt: Date?
            /// Timestamp describing when an OutboundPayment changed status to `returned`.
            public var returnedAt: Date?

            public init(
                canceledAt: Date? = nil,
                failedAt: Date? = nil,
                postedAt: Date? = nil,
                returnedAt: Date? = nil
            ) {
                self.canceledAt = canceledAt
                self.failedAt = failedAt
                self.postedAt = postedAt
                self.returnedAt = returnedAt
            }
        }

        public struct TrackingDetails: Codable, Hashable, Sendable {
            public var ach: Ach?
            /// The US bank account network used to send funds.
            public var `type`: Type?
            public var usDomesticWire: UsDomesticWire?

            public init(
                ach: Ach? = nil,
                `type`: Type? = nil,
                usDomesticWire: UsDomesticWire? = nil
            ) {
                self.ach = ach
                self.`type` = `type`
                self.usDomesticWire = usDomesticWire
            }

            /// The US bank account network used to send funds.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case ach
                case usDomesticWire = "us_domestic_wire"
            }

            public struct Ach: Codable, Hashable, Sendable {
                /// ACH trace ID of the OutboundPayment for payments sent over the `ach` network.
                public var traceId: String?

                public init(
                    traceId: String? = nil
                ) {
                    self.traceId = traceId
                }
            }

            public struct UsDomesticWire: Codable, Hashable, Sendable {
                /// CHIPS System Sequence Number (SSN) of the OutboundPayment for payments sent over the `us_domestic_wire` network.
                public var chips: String?
                /// IMAD of the OutboundPayment for payments sent over the `us_domestic_wire` network.
                public var imad: String?
                /// OMAD of the OutboundPayment for payments sent over the `us_domestic_wire` network.
                public var omad: String?

                public init(
                    chips: String? = nil,
                    imad: String? = nil,
                    omad: String? = nil
                ) {
                    self.chips = chips
                    self.imad = imad
                    self.omad = omad
                }
            }
        }
    }
}

extension Stripe.Ref.TreasuryOutboundPayment: Stripe.ResourceReference {
    public typealias Model = Stripe.Treasury.OutboundPayment
}
