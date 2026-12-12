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
    /// Legacy TransactionEntries are part of the v1 version of Treasury for platforms and do not support many of the.
    public struct TransactionEntry: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        public var balanceImpact: Stripe.Shared.BalanceImpact?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// When the TransactionEntry will impact the FinancialAccount's balance.
        public var effectiveAt: Date?
        /// The FinancialAccount associated with this object.
        public var financialAccount: String?
        /// Token of the flow associated with the TransactionEntry.
        public var flow: String?
        /// Details of the flow associated with the TransactionEntry.
        public var flowDetails: Stripe.Shared.FlowDetails?
        /// Type of the flow associated with the TransactionEntry.
        public var flowType: FlowType?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The Transaction associated with this object.
        @Expandable<Stripe.Ref.TreasuryTransaction> public var transaction: String?
        /// The specific money movement that generated the TransactionEntry.
        public var `type`: Type?

        public init(
            id: ID,
            object: String,
            balanceImpact: Stripe.Shared.BalanceImpact? = nil,
            created: Date? = nil,
            currency: Stripe.Currency? = nil,
            effectiveAt: Date? = nil,
            financialAccount: String? = nil,
            flow: String? = nil,
            flowDetails: Stripe.Shared.FlowDetails? = nil,
            flowType: FlowType? = nil,
            livemode: Bool? = nil,
            transaction: String? = nil,
            `type`: Type? = nil
        ) {
            self.id = id
            self.object = object
            self.balanceImpact = balanceImpact
            self.created = created
            self.currency = currency
            self.effectiveAt = effectiveAt
            self.financialAccount = financialAccount
            self.flow = flow
            self.flowDetails = flowDetails
            self.flowType = flowType
            self.livemode = livemode
            self._transaction = Expandable(id: transaction)
            self.`type` = `type`
        }

        /// Type of the flow associated with the TransactionEntry.
        public enum FlowType: String, Codable, Hashable, Sendable {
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

        /// The specific money movement that generated the TransactionEntry.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case creditReversal = "credit_reversal"
            case creditReversalPosting = "credit_reversal_posting"
            case debitReversal = "debit_reversal"
            case inboundTransfer = "inbound_transfer"
            case inboundTransferReturn = "inbound_transfer_return"
            case issuingAuthorizationHold = "issuing_authorization_hold"
            case issuingAuthorizationRelease = "issuing_authorization_release"
            case other
            case outboundPayment = "outbound_payment"
            case outboundPaymentCancellation = "outbound_payment_cancellation"
            case outboundPaymentFailure = "outbound_payment_failure"
            case outboundPaymentPosting = "outbound_payment_posting"
            case outboundPaymentReturn = "outbound_payment_return"
            case outboundTransfer = "outbound_transfer"
            case outboundTransferCancellation = "outbound_transfer_cancellation"
            case outboundTransferFailure = "outbound_transfer_failure"
            case outboundTransferPosting = "outbound_transfer_posting"
            case outboundTransferReturn = "outbound_transfer_return"
            case receivedCredit = "received_credit"
            case receivedDebit = "received_debit"
        }
    }
}

extension Stripe.Ref.TreasuryTransactionEntry: Stripe.ResourceReference {
    public typealias Model = Stripe.Treasury.TransactionEntry
}
