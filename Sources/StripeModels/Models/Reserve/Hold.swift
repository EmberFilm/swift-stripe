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

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Reserve {
    /// A ReserveHold holds a portion of an account's funds until it's released.
    public struct Hold: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Amount reserved.
        public var amount: Int?
        /// Amount in cents that can be released from this ReserveHold.
        public var amountReleasable: Int?
        /// Time at which the object was created.
        public var created: Date?
        /// Indicates which party created this ReserveHold.
        public var createdBy: CreatedBy?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// The balance destination to which the reserved funds are sent.
        public var destination: Destination?
        /// Whether there are any funds available to release on this ReserveHold.
        public var isReleasable: Bool?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The reason for the ReserveHold.
        public var reason: Reason?
        /// List of ReserveReleases and the amounts released from this ReserveHold.
        public var releaseDetails: [Stripe.Shared.ReleaseDetails]?
        public var releaseSchedule: Stripe.Shared.ReleaseSchedule?
        /// The ReservePlan which produced this ReserveHold (i.e., resplan_123).
        @Expandable<Stripe.Shared.ReservePlan, String> public var reservePlan: String?
        /// The Charge which funded this ReserveHold (e.g., ch_123).
        @Expandable<Stripe.Charges.Charge, String> public var sourceCharge: String?
        /// Which source balance type this ReserveHold reserves funds from.
        public var sourceType: SourceType?

        public init(
            id: ID,
            object: String,
            amount: Int? = nil,
            amountReleasable: Int? = nil,
            created: Date? = nil,
            createdBy: CreatedBy? = nil,
            currency: Stripe.Currency? = nil,
            destination: Destination? = nil,
            isReleasable: Bool? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            reason: Reason? = nil,
            releaseDetails: [Stripe.Shared.ReleaseDetails]? = nil,
            releaseSchedule: Stripe.Shared.ReleaseSchedule? = nil,
            reservePlan: String? = nil,
            sourceCharge: String? = nil,
            sourceType: SourceType? = nil
        ) {
            self.id = id
            self.object = object
            self.amount = amount
            self.amountReleasable = amountReleasable
            self.created = created
            self.createdBy = createdBy
            self.currency = currency
            self.destination = destination
            self.isReleasable = isReleasable
            self.livemode = livemode
            self.metadata = metadata
            self.reason = reason
            self.releaseDetails = releaseDetails
            self.releaseSchedule = releaseSchedule
            self._reservePlan = Expandable(id: reservePlan)
            self._sourceCharge = Expandable(id: sourceCharge)
            self.sourceType = sourceType
        }

        /// Indicates which party created this ReserveHold.
        public enum CreatedBy: String, Codable, Hashable, Sendable {
            case application
            case stripe
        }

        /// The balance destination to which the reserved funds are sent.
        public enum Destination: String, Codable, Hashable, Sendable {
            case other
            case riskReserved = "risk_reserved"
            case settlementReserved = "settlement_reserved"
        }

        /// The reason for the ReserveHold.
        public enum Reason: String, Codable, Hashable, Sendable {
            case charge
            case standalone
        }

        /// Which source balance type this ReserveHold reserves funds from.
        public enum SourceType: String, Codable, Hashable, Sendable {
            case bankAccount = "bank_account"
            case card
            case fpx
        }
    }
}
