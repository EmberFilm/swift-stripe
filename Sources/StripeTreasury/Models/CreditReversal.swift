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
    /// Legacy CreditReversals are part of the v1 version of Treasury for platforms and do not support many of the features.
    public struct CreditReversal: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Amount (in cents) transferred.
        public var amount: Int?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// The FinancialAccount to reverse funds from.
        public var financialAccount: String?
        /// A hosted transaction receipt URL that is provided when money movement is considered regulated under Stripe's money.
        public var hostedRegulatoryReceiptUrl: String?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The rails used to reverse the funds.
        public var network: Network?
        /// The ReceivedCredit being reversed.
        public var receivedCredit: String?
        /// Status of the CreditReversal.
        public var status: Status?
        public var statusTransitions: StatusTransitions?
        /// The Transaction associated with this object.
        @Expandable<Stripe.Ref.TreasuryTransaction> public var transaction: String?

        public init(
            id: ID,
            object: String,
            amount: Int? = nil,
            created: Date? = nil,
            currency: Stripe.Currency? = nil,
            financialAccount: String? = nil,
            hostedRegulatoryReceiptUrl: String? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            network: Network? = nil,
            receivedCredit: String? = nil,
            status: Status? = nil,
            statusTransitions: StatusTransitions? = nil,
            transaction: String? = nil
        ) {
            self.id = id
            self.object = object
            self.amount = amount
            self.created = created
            self.currency = currency
            self.financialAccount = financialAccount
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.livemode = livemode
            self.metadata = metadata
            self.network = network
            self.receivedCredit = receivedCredit
            self.status = status
            self.statusTransitions = statusTransitions
            self._transaction = Expandable(id: transaction)
        }

        /// The rails used to reverse the funds.
        public enum Network: String, Codable, Hashable, Sendable {
            case ach
            case stripe
        }

        /// Status of the CreditReversal.
        public enum Status: String, Codable, Hashable, Sendable {
            case canceled
            case posted
            case processing
        }

        public struct StatusTransitions: Codable, Hashable, Sendable {
            /// Timestamp describing when the CreditReversal changed status to `posted`.
            public var postedAt: Date?

            public init(
                postedAt: Date? = nil
            ) {
                self.postedAt = postedAt
            }
        }
    }
}

extension Stripe.Ref.TreasuryCreditReversal: Stripe.ResourceReference {
    public typealias Model = Stripe.Treasury.CreditReversal
}
