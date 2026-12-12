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

/// As a card issuer, you can dispute transactions that the cardholder does not recognize, suspects to be fraudulent, or.
public struct IssuingDispute: Codable, Hashable, Sendable, Identifiable {
    public typealias ID = String
    public let id: ID
    /// String representing the object's type.
    public let object: String
    /// Disputed amount in the card's currency and in the smallest currency unit.
    public var amount: Int?
    /// List of balance transactions associated with the dispute.
    public var balanceTransactions: [Stripe.Resource<Stripe.Ref.BalanceTransaction>]?
    /// Time at which the object was created.
    public var created: Date?
    /// The currency the `transaction` was made in.
    public var currency: Stripe.Currency?
    public var evidence: Evidence?
    /// If the object exists in live mode, the value is `true`.
    public var livemode: Bool?
    /// The enum that describes the dispute loss outcome.
    public var lossReason: LossReason?
    /// Set of key-value pairs that you can attach to an object.
    public var metadata: [String: String]?
    /// Current status of the dispute.
    public var status: Status?
    /// The transaction being disputed.
    @Expandable<Stripe.Ref.IssuingTransaction> public var transaction: String?
    /// Treasury details related to this dispute if it was created on a FinancialAccount.
    public var treasury: Treasury?

    public init(
        id: ID,
        object: String,
        amount: Int? = nil,
        balanceTransactions: [Stripe.Resource<Stripe.Ref.BalanceTransaction>]? = nil,
        created: Date? = nil,
        currency: Stripe.Currency? = nil,
        evidence: Evidence? = nil,
        livemode: Bool? = nil,
        lossReason: LossReason? = nil,
        metadata: [String: String]? = nil,
        status: Status? = nil,
        transaction: String? = nil,
        treasury: Treasury? = nil
    ) {
        self.id = id
        self.object = object
        self.amount = amount
        self.balanceTransactions = balanceTransactions
        self.created = created
        self.currency = currency
        self.evidence = evidence
        self.livemode = livemode
        self.lossReason = lossReason
        self.metadata = metadata
        self.status = status
        self._transaction = Expandable(id: transaction)
        self.treasury = treasury
    }

    /// The enum that describes the dispute loss outcome.
    public enum LossReason: String, Codable, Hashable, Sendable {
        case cardholderAuthenticationIssuerLiability = "cardholder_authentication_issuer_liability"
        case eci5TokenTransactionWithTavv = "eci5_token_transaction_with_tavv"
        case excessDisputesInTimeframe = "excess_disputes_in_timeframe"
        case hasNotMetTheMinimumDisputeAmountRequirements = "has_not_met_the_minimum_dispute_amount_requirements"
        case invalidDuplicateDispute = "invalid_duplicate_dispute"
        case invalidIncorrectAmountDispute = "invalid_incorrect_amount_dispute"
        case invalidNoAuthorization = "invalid_no_authorization"
        case invalidUseOfDisputes = "invalid_use_of_disputes"
        case merchandiseDeliveredOrShipped = "merchandise_delivered_or_shipped"
        case merchandiseOrServiceAsDescribed = "merchandise_or_service_as_described"
        case notCancelled = "not_cancelled"
        case other
        case refundIssued = "refund_issued"
        case submittedBeyondAllowableTimeLimit = "submitted_beyond_allowable_time_limit"
        case transaction3dsRequired = "transaction_3ds_required"
        case transactionApprovedAfterPriorFraudDispute = "transaction_approved_after_prior_fraud_dispute"
        case transactionAuthorized = "transaction_authorized"
        case transactionElectronicallyRead = "transaction_electronically_read"
        case transactionQualifiesForVisaEasyPaymentService = "transaction_qualifies_for_visa_easy_payment_service"
        case transactionUnattended = "transaction_unattended"
    }

    /// Current status of the dispute.
    public enum Status: String, Codable, Hashable, Sendable {
        case expired
        case lost
        case submitted
        case unsubmitted
        case won
    }

    public struct Evidence: Codable, Hashable, Sendable {
        public var canceled: Canceled?
        public var duplicate: Duplicate?
        public var fraudulent: Fraudulent?
        public var merchandiseNotAsDescribed: MerchandiseNotAsDescribed?
        public var noValidAuthorization: NoValidAuthorization?
        public var notReceived: NotReceived?
        public var other: Other?
        /// The reason for filing the dispute.
        public var reason: Reason?
        public var serviceNotAsDescribed: ServiceNotAsDescribed?

        public init(
            canceled: Canceled? = nil,
            duplicate: Duplicate? = nil,
            fraudulent: Fraudulent? = nil,
            merchandiseNotAsDescribed: MerchandiseNotAsDescribed? = nil,
            noValidAuthorization: NoValidAuthorization? = nil,
            notReceived: NotReceived? = nil,
            other: Other? = nil,
            reason: Reason? = nil,
            serviceNotAsDescribed: ServiceNotAsDescribed? = nil
        ) {
            self.canceled = canceled
            self.duplicate = duplicate
            self.fraudulent = fraudulent
            self.merchandiseNotAsDescribed = merchandiseNotAsDescribed
            self.noValidAuthorization = noValidAuthorization
            self.notReceived = notReceived
            self.other = other
            self.reason = reason
            self.serviceNotAsDescribed = serviceNotAsDescribed
        }

        /// The reason for filing the dispute.
        public enum Reason: String, Codable, Hashable, Sendable {
            case canceled
            case duplicate
            case fraudulent
            case merchandiseNotAsDescribed = "merchandise_not_as_described"
            case noValidAuthorization = "no_valid_authorization"
            case notReceived = "not_received"
            case other
            case serviceNotAsDescribed = "service_not_as_described"
        }

        public struct Canceled: Codable, Hashable, Sendable {
            /// Additional documentation supporting the dispute.
            @Expandable<Stripe.Ref.File> public var additionalDocumentation: String?
            /// Date when order was canceled.
            public var canceledAt: Date?
            /// Whether the cardholder was provided with a cancellation policy.
            public var cancellationPolicyProvided: Bool?
            /// Reason for canceling the order.
            public var cancellationReason: String?
            /// Date when the cardholder expected to receive the product.
            public var expectedAt: Date?
            /// Explanation of why the cardholder is disputing this transaction.
            public var explanation: String?
            /// Description of the merchandise or service that was purchased.
            public var productDescription: String?
            /// Whether the product was a merchandise or service.
            public var productType: ProductType?
            /// Result of cardholder's attempt to return the product.
            public var returnStatus: ReturnStatus?
            /// Date when the product was returned or attempted to be returned.
            public var returnedAt: Date?

            public init(
                additionalDocumentation: String? = nil,
                canceledAt: Date? = nil,
                cancellationPolicyProvided: Bool? = nil,
                cancellationReason: String? = nil,
                expectedAt: Date? = nil,
                explanation: String? = nil,
                productDescription: String? = nil,
                productType: ProductType? = nil,
                returnStatus: ReturnStatus? = nil,
                returnedAt: Date? = nil
            ) {
                self._additionalDocumentation = Expandable(id: additionalDocumentation)
                self.canceledAt = canceledAt
                self.cancellationPolicyProvided = cancellationPolicyProvided
                self.cancellationReason = cancellationReason
                self.expectedAt = expectedAt
                self.explanation = explanation
                self.productDescription = productDescription
                self.productType = productType
                self.returnStatus = returnStatus
                self.returnedAt = returnedAt
            }

            /// Whether the product was a merchandise or service.
            public enum ProductType: String, Codable, Hashable, Sendable {
                case merchandise
                case service
            }

            /// Result of cardholder's attempt to return the product.
            public enum ReturnStatus: String, Codable, Hashable, Sendable {
                case merchantRejected = "merchant_rejected"
                case successful
            }
        }

        public struct Duplicate: Codable, Hashable, Sendable {
            /// Additional documentation supporting the dispute.
            @Expandable<Stripe.Ref.File> public var additionalDocumentation: String?
            /// Copy of the card statement showing that the product had already been paid for.
            @Expandable<Stripe.Ref.File> public var cardStatement: String?
            /// Copy of the receipt showing that the product had been paid for in cash.
            @Expandable<Stripe.Ref.File> public var cashReceipt: String?
            /// Image of the front and back of the check that was used to pay for the product.
            @Expandable<Stripe.Ref.File> public var checkImage: String?
            /// Explanation of why the cardholder is disputing this transaction.
            public var explanation: String?
            /// Transaction (e.g., ipi_...
            public var originalTransaction: String?

            public init(
                additionalDocumentation: String? = nil,
                cardStatement: String? = nil,
                cashReceipt: String? = nil,
                checkImage: String? = nil,
                explanation: String? = nil,
                originalTransaction: String? = nil
            ) {
                self._additionalDocumentation = Expandable(id: additionalDocumentation)
                self._cardStatement = Expandable(id: cardStatement)
                self._cashReceipt = Expandable(id: cashReceipt)
                self._checkImage = Expandable(id: checkImage)
                self.explanation = explanation
                self.originalTransaction = originalTransaction
            }
        }

        public struct Fraudulent: Codable, Hashable, Sendable {
            /// Additional documentation supporting the dispute.
            @Expandable<Stripe.Ref.File> public var additionalDocumentation: String?
            /// Explanation of why the cardholder is disputing this transaction.
            public var explanation: String?

            public init(
                additionalDocumentation: String? = nil,
                explanation: String? = nil
            ) {
                self._additionalDocumentation = Expandable(id: additionalDocumentation)
                self.explanation = explanation
            }
        }

        public struct MerchandiseNotAsDescribed: Codable, Hashable, Sendable {
            /// Additional documentation supporting the dispute.
            @Expandable<Stripe.Ref.File> public var additionalDocumentation: String?
            /// Explanation of why the cardholder is disputing this transaction.
            public var explanation: String?
            /// Date when the product was received.
            public var receivedAt: Date?
            /// Description of the cardholder's attempt to return the product.
            public var returnDescription: String?
            /// Result of cardholder's attempt to return the product.
            public var returnStatus: ReturnStatus?
            /// Date when the product was returned or attempted to be returned.
            public var returnedAt: Date?

            public init(
                additionalDocumentation: String? = nil,
                explanation: String? = nil,
                receivedAt: Date? = nil,
                returnDescription: String? = nil,
                returnStatus: ReturnStatus? = nil,
                returnedAt: Date? = nil
            ) {
                self._additionalDocumentation = Expandable(id: additionalDocumentation)
                self.explanation = explanation
                self.receivedAt = receivedAt
                self.returnDescription = returnDescription
                self.returnStatus = returnStatus
                self.returnedAt = returnedAt
            }

            /// Result of cardholder's attempt to return the product.
            public enum ReturnStatus: String, Codable, Hashable, Sendable {
                case merchantRejected = "merchant_rejected"
                case successful
            }
        }

        public struct NoValidAuthorization: Codable, Hashable, Sendable {
            /// Additional documentation supporting the dispute.
            @Expandable<Stripe.Ref.File> public var additionalDocumentation: String?
            /// Explanation of why the cardholder is disputing this transaction.
            public var explanation: String?

            public init(
                additionalDocumentation: String? = nil,
                explanation: String? = nil
            ) {
                self._additionalDocumentation = Expandable(id: additionalDocumentation)
                self.explanation = explanation
            }
        }

        public struct NotReceived: Codable, Hashable, Sendable {
            /// Additional documentation supporting the dispute.
            @Expandable<Stripe.Ref.File> public var additionalDocumentation: String?
            /// Date when the cardholder expected to receive the product.
            public var expectedAt: Date?
            /// Explanation of why the cardholder is disputing this transaction.
            public var explanation: String?
            /// Description of the merchandise or service that was purchased.
            public var productDescription: String?
            /// Whether the product was a merchandise or service.
            public var productType: ProductType?

            public init(
                additionalDocumentation: String? = nil,
                expectedAt: Date? = nil,
                explanation: String? = nil,
                productDescription: String? = nil,
                productType: ProductType? = nil
            ) {
                self._additionalDocumentation = Expandable(id: additionalDocumentation)
                self.expectedAt = expectedAt
                self.explanation = explanation
                self.productDescription = productDescription
                self.productType = productType
            }

            /// Whether the product was a merchandise or service.
            public enum ProductType: String, Codable, Hashable, Sendable {
                case merchandise
                case service
            }
        }

        public struct Other: Codable, Hashable, Sendable {
            /// Additional documentation supporting the dispute.
            @Expandable<Stripe.Ref.File> public var additionalDocumentation: String?
            /// Explanation of why the cardholder is disputing this transaction.
            public var explanation: String?
            /// Description of the merchandise or service that was purchased.
            public var productDescription: String?
            /// Whether the product was a merchandise or service.
            public var productType: ProductType?

            public init(
                additionalDocumentation: String? = nil,
                explanation: String? = nil,
                productDescription: String? = nil,
                productType: ProductType? = nil
            ) {
                self._additionalDocumentation = Expandable(id: additionalDocumentation)
                self.explanation = explanation
                self.productDescription = productDescription
                self.productType = productType
            }

            /// Whether the product was a merchandise or service.
            public enum ProductType: String, Codable, Hashable, Sendable {
                case merchandise
                case service
            }
        }

        public struct ServiceNotAsDescribed: Codable, Hashable, Sendable {
            /// Additional documentation supporting the dispute.
            @Expandable<Stripe.Ref.File> public var additionalDocumentation: String?
            /// Date when order was canceled.
            public var canceledAt: Date?
            /// Reason for canceling the order.
            public var cancellationReason: String?
            /// Explanation of why the cardholder is disputing this transaction.
            public var explanation: String?
            /// Date when the product was received.
            public var receivedAt: Date?

            public init(
                additionalDocumentation: String? = nil,
                canceledAt: Date? = nil,
                cancellationReason: String? = nil,
                explanation: String? = nil,
                receivedAt: Date? = nil
            ) {
                self._additionalDocumentation = Expandable(id: additionalDocumentation)
                self.canceledAt = canceledAt
                self.cancellationReason = cancellationReason
                self.explanation = explanation
                self.receivedAt = receivedAt
            }
        }
    }

    public struct Treasury: Codable, Hashable, Sendable {
        /// The Treasury DebitReversal representing this Issuing dispute.
        public var debitReversal: String?
        /// The Treasury ReceivedDebit that is being disputed.
        public var receivedDebit: String?

        public init(
            debitReversal: String? = nil,
            receivedDebit: String? = nil
        ) {
            self.debitReversal = debitReversal
            self.receivedDebit = receivedDebit
        }
    }
}

extension Stripe.Ref.IssuingDispute: Stripe.ResourceReference {
    public typealias Model = StripeIssuing.IssuingDispute
}
