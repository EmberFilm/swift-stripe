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

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension FinancialConnections {
    /// A Transaction represents a real transaction that affects a Financial Connections Account balance.
    public struct Transaction: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The ID of the Financial Connections Account this transaction belongs to.
        public var account: String?
        /// The amount of this transaction, in cents (or local equivalent).
        public var amount: Int?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: String?
        /// The description of this transaction.
        public var description: String?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The status of the transaction.
        public var status: Status?
        public var statusTransitions: StatusTransitions?
        /// Time at which the transaction was transacted.
        public var transactedAt: Date?
        /// The token of the transaction refresh that last updated or created this transaction.
        public var transactionRefresh: String?
        /// Time at which the object was last updated.
        public var updated: Date?

        public init(
            id: ID,
            object: String,
            account: String? = nil,
            amount: Int? = nil,
            currency: String? = nil,
            description: String? = nil,
            livemode: Bool? = nil,
            status: Status? = nil,
            statusTransitions: StatusTransitions? = nil,
            transactedAt: Date? = nil,
            transactionRefresh: String? = nil,
            updated: Date? = nil
        ) {
            self.id = id
            self.object = object
            self.account = account
            self.amount = amount
            self.currency = currency
            self.description = description
            self.livemode = livemode
            self.status = status
            self.statusTransitions = statusTransitions
            self.transactedAt = transactedAt
            self.transactionRefresh = transactionRefresh
            self.updated = updated
        }

        /// The status of the transaction.
        public enum Status: String, Codable, Hashable, Sendable {
            case pending
            case posted
            case void
        }

        public struct StatusTransitions: Codable, Hashable, Sendable {
            /// Time at which this transaction posted.
            public var postedAt: Date?
            /// Time at which this transaction was voided.
            public var voidAt: Date?

            public init(
                postedAt: Date? = nil,
                voidAt: Date? = nil
            ) {
                self.postedAt = postedAt
                self.voidAt = voidAt
            }
        }
    }
}

extension Stripe.Ref.FinancialConnectionsTransaction: Stripe.ResourceReference {
    public typealias Model = FinancialConnections.Transaction
}
