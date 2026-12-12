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

extension Stripe.Connect.TopUp {
    public enum Cancel {}
    public enum Create {}
    public enum List {}
    public enum Retrieve {}
    public enum Update {}
}

// POST /v1/topups/{topup}/cancel
extension Stripe.Connect.TopUp.Cancel {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Connect.TopUp
}

// POST /v1/topups
extension Stripe.Connect.TopUp.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// A positive integer representing how much to transfer.
        public var amount: Int
        /// Three-letter ISO currency code, in lowercase.
        public var currency: String
        /// An arbitrary string attached to the object.
        public var description: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// The ID of a PaymentMethod representing the payment method to be used for the top-up.
        public var paymentMethod: String?
        /// Payment method-specific configuration for this top-up.
        public var paymentMethodOptions: PaymentMethodOptions?
        /// The ID of a source to transfer funds from.
        public var source: String?
        /// Extra information about a top-up for the source's bank statement.
        public var statementDescriptor: String?
        /// A string that identifies this top-up as part of a group.
        public var transferGroup: String?

        public init(
            amount: Int,
            currency: String,
            description: String? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            paymentMethod: String? = nil,
            paymentMethodOptions: PaymentMethodOptions? = nil,
            source: String? = nil,
            statementDescriptor: String? = nil,
            transferGroup: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.description = description
            self.expand = expand
            self.metadata = metadata
            self.paymentMethod = paymentMethod
            self.paymentMethodOptions = paymentMethodOptions
            self.source = source
            self.statementDescriptor = statementDescriptor
            self.transferGroup = transferGroup
        }

        /// Payment method-specific configuration for this top-up.
        public struct PaymentMethodOptions: Codable, Hashable, Sendable {
            public var usBankAccount: UsBankAccount?

            public init(
                usBankAccount: UsBankAccount? = nil
            ) {
                self.usBankAccount = usBankAccount
            }

            public struct UsBankAccount: Codable, Hashable, Sendable {
                public var network: String

                public init(
                    network: String
                ) {
                    self.network = network
                }
            }
        }
    }

    public typealias Response = Stripe.Connect.TopUp
}

// GET /v1/topups
extension Stripe.Connect.TopUp.List {
    public struct Request: Codable, Hashable, Sendable {
        /// A positive integer representing how much to transfer.
        public var amount: Stripe.RangeQuery?
        /// A filter on the list, based on the object `created` field.
        public var created: Stripe.RangeQuery?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?
        /// Only return top-ups that have the given status.
        public var status: Status?

        public init(
            amount: Stripe.RangeQuery? = nil,
            created: Stripe.RangeQuery? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil,
            status: Status? = nil
        ) {
            self.amount = amount
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }

        public enum Status: String, Codable, Hashable, Sendable {
            case canceled
            case failed
            case pending
            case succeeded
        }
    }

    public typealias Response = Stripe.Page<Stripe.Connect.TopUp>
}

// GET /v1/topups/{topup}
extension Stripe.Connect.TopUp.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Connect.TopUp
}

// POST /v1/topups/{topup}
extension Stripe.Connect.TopUp.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// An arbitrary string attached to the object.
        public var description: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?

        public init(
            description: String? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil
        ) {
            self.description = description
            self.expand = expand
            self.metadata = metadata
        }
    }

    public typealias Response = Stripe.Connect.TopUp
}
