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

extension Stripe.Connect {
    /// To top up your Stripe balance, you create a top-up object.
    public struct TopUp: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Amount transferred.
        public var amount: Int?
        /// ID of the balance transaction that describes the impact of this top-up on your account balance.
        @Expandable<Stripe.Ref.BalanceTransaction> public var balanceTransaction: String?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: String?
        /// An arbitrary string attached to the object.
        public var description: String?
        /// Date the funds are expected to arrive in your Stripe account for payouts.
        public var expectedAvailabilityDate: Int?
        /// Error code explaining reason for top-up failure if available (see the errors section for a list of codes).
        public var failureCode: String?
        /// Message to user further explaining reason for top-up failure if available.
        public var failureMessage: String?
        /// Indicates whether the top-up was initiated by Stripe or by the user.
        public var initiatedBy: InitiatedBy?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The ID of a PaymentMethod representing the payment method used for the top-up.
        @Expandable<Stripe.Ref.PaymentMethod> public var paymentMethod: String?
        /// Payment-method-specific configuration for this top-up.
        public var paymentMethodOptions: PaymentMethodOptions?
        /// The source field is deprecated.
        @Boxed public var source: Source?
        /// Extra information about a top-up.
        public var statementDescriptor: String?
        /// The status of the top-up is either `canceled`, `failed`, `pending`, `reversed`, or `succeeded`.
        public var status: Status?
        /// A string that identifies this top-up as part of a group.
        public var transferGroup: String?

        public init(
            id: ID,
            object: String,
            amount: Int? = nil,
            balanceTransaction: String? = nil,
            created: Date? = nil,
            currency: String? = nil,
            description: String? = nil,
            expectedAvailabilityDate: Int? = nil,
            failureCode: String? = nil,
            failureMessage: String? = nil,
            initiatedBy: InitiatedBy? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            paymentMethod: String? = nil,
            paymentMethodOptions: PaymentMethodOptions? = nil,
            source: Source? = nil,
            statementDescriptor: String? = nil,
            status: Status? = nil,
            transferGroup: String? = nil
        ) {
            self.id = id
            self.object = object
            self.amount = amount
            self._balanceTransaction = Expandable(id: balanceTransaction)
            self.created = created
            self.currency = currency
            self.description = description
            self.expectedAvailabilityDate = expectedAvailabilityDate
            self.failureCode = failureCode
            self.failureMessage = failureMessage
            self.initiatedBy = initiatedBy
            self.livemode = livemode
            self.metadata = metadata
            self._paymentMethod = Expandable(id: paymentMethod)
            self.paymentMethodOptions = paymentMethodOptions
            self._source = Boxed(wrappedValue: source)
            self.statementDescriptor = statementDescriptor
            self.status = status
            self.transferGroup = transferGroup
        }

        /// Indicates whether the top-up was initiated by Stripe or by the user.
        public enum InitiatedBy: String, Codable, Hashable, Sendable {
            case stripe
            case user
        }

        /// The status of the top-up is either `canceled`, `failed`, `pending`, `reversed`, or `succeeded`.
        public enum Status: String, Codable, Hashable, Sendable {
            case canceled
            case failed
            case pending
            case reversed
            case succeeded
        }

        public struct PaymentMethodOptions: Codable, Hashable, Sendable {
            /// If this top-up is to be used with a `us_bank_account` payment method, this sub-hash contains configuration for it.
            public var usBankAccount: UsBankAccount?

            public init(
                usBankAccount: UsBankAccount? = nil
            ) {
                self.usBankAccount = usBankAccount
            }

            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// The US bank transfer network used for this top-up.
                public var network: String?

                public init(
                    network: String? = nil
                ) {
                    self.network = network
                }
            }
        }
    }
}

extension Stripe.Ref.Topup: Stripe.ResourceReference {
    public typealias Model = Stripe.Connect.TopUp
}
