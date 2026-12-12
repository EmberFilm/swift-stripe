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

extension Stripe.Payouts.Payout {
    public enum Cancel {}
    public enum Create {}
    public enum List {}
    public enum Retrieve {}
    public enum Reverse {}
    public enum Update {}
}

// POST /v1/payouts/{payout}/cancel
extension Stripe.Payouts.Payout.Cancel {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Payouts.Payout
}

// POST /v1/payouts
extension Stripe.Payouts.Payout.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// A positive integer in cents representing how much to pay out.
        public var amount: Int
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency
        /// An arbitrary string attached to the object.
        public var description: String?
        /// The ID of a bank account or a card to send the payout to.
        public var destination: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The method used to send this payout, which is `standard` or `instant`.
        public var method: Method?
        /// The ID of a v2 FinancialAccount to send funds to.
        public var payoutMethod: String?
        /// The balance type of your Stripe balance to draw this payout from.
        public var sourceType: SourceType?
        /// A string that displays on the recipient's bank or card statement (up to 22 characters).
        public var statementDescriptor: String?

        public init(
            amount: Int,
            currency: Stripe.Currency,
            description: String? = nil,
            destination: String? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            method: Method? = nil,
            payoutMethod: String? = nil,
            sourceType: SourceType? = nil,
            statementDescriptor: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.description = description
            self.destination = destination
            self.expand = expand
            self.metadata = metadata
            self.method = method
            self.payoutMethod = payoutMethod
            self.sourceType = sourceType
            self.statementDescriptor = statementDescriptor
        }

        public enum Method: String, Codable, Hashable, Sendable {
            case instant
            case standard
        }

        public enum SourceType: String, Codable, Hashable, Sendable {
            case bankAccount = "bank_account"
            case card
            case fpx
        }
    }

    public typealias Response = Stripe.Payouts.Payout
}

// GET /v1/payouts
extension Stripe.Payouts.Payout.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Only return payouts that are expected to arrive during the given date interval.
        public var arrivalDate: Stripe.RangeQuery?
        /// Only return payouts that were created during the given date interval.
        public var created: Stripe.RangeQuery?
        /// The ID of an external account - only return payouts sent to this external account.
        public var destination: String?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?
        /// Only return payouts that have the given status: `pending`, `paid`, `failed`, or `canceled`.
        public var status: String?

        public init(
            arrivalDate: Stripe.RangeQuery? = nil,
            created: Stripe.RangeQuery? = nil,
            destination: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil,
            status: String? = nil
        ) {
            self.arrivalDate = arrivalDate
            self.created = created
            self.destination = destination
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }

    public typealias Response = Stripe.Page<Stripe.Payouts.Payout>
}

// GET /v1/payouts/{payout}
extension Stripe.Payouts.Payout.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Payouts.Payout
}

// POST /v1/payouts/{payout}/reverse
extension Stripe.Payouts.Payout.Reverse {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?

        public init(
            expand: [String]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.expand = expand
            self.metadata = metadata
        }
    }

    public typealias Response = Stripe.Payouts.Payout
}

// POST /v1/payouts/{payout}
extension Stripe.Payouts.Payout.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?

        public init(
            expand: [String]? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil
        ) {
            self.expand = expand
            self.metadata = metadata
        }
    }

    public typealias Response = Stripe.Payouts.Payout
}
