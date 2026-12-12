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

extension Stripe.Reserve {
    /// ReserveReleases represent the release of funds from a ReserveHold.
    public struct Release: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Amount released.
        public var amount: Int?
        /// Time at which the object was created.
        public var created: Date?
        /// Indicates which party created this ReserveRelease.
        public var createdBy: CreatedBy?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// The balance destination to which the released funds are sent.
        public var destination: Destination?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The reason for the ReserveRelease, indicating why the funds were released.
        public var reason: Reason?
        /// The release timestamp of the funds.
        public var releasedAt: Date?
        /// The ReserveHold this ReserveRelease is associated with.
        @Expandable<Stripe.Ref.ReserveHold> public var reserveHold: String?
        /// The ReservePlan ID this ReserveRelease is associated with.
        @Expandable<Stripe.Ref.ReservePlan> public var reservePlan: String?
        public var sourceTransaction: SourceTransaction?

        public init(
            id: ID,
            object: String,
            amount: Int? = nil,
            created: Date? = nil,
            createdBy: CreatedBy? = nil,
            currency: Stripe.Currency? = nil,
            destination: Destination? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            reason: Reason? = nil,
            releasedAt: Date? = nil,
            reserveHold: String? = nil,
            reservePlan: String? = nil,
            sourceTransaction: SourceTransaction? = nil
        ) {
            self.id = id
            self.object = object
            self.amount = amount
            self.created = created
            self.createdBy = createdBy
            self.currency = currency
            self.destination = destination
            self.livemode = livemode
            self.metadata = metadata
            self.reason = reason
            self.releasedAt = releasedAt
            self._reserveHold = Expandable(id: reserveHold)
            self._reservePlan = Expandable(id: reservePlan)
            self.sourceTransaction = sourceTransaction
        }

        /// Indicates which party created this ReserveRelease.
        public enum CreatedBy: String, Codable, Hashable, Sendable {
            case application
            case stripe
        }

        /// The balance destination to which the released funds are sent.
        public enum Destination: String, Codable, Hashable, Sendable {
            case other
            case payments
        }

        /// The reason for the ReserveRelease, indicating why the funds were released.
        public enum Reason: String, Codable, Hashable, Sendable {
            case holdExpired = "hold_expired"
            case holdReleasedEarly = "hold_released_early"
            case holdReversed = "hold_reversed"
            case planDisabled = "plan_disabled"
        }

        public struct SourceTransaction: Codable, Hashable, Sendable {
            /// The ID of the dispute.
            @Expandable<Stripe.Ref.Dispute> public var dispute: String?
            /// The ID of the refund.
            @Expandable<Stripe.Ref.Refund> public var refund: String?
            /// The type of source transaction.
            public var `type`: Type?

            public init(
                dispute: String? = nil,
                refund: String? = nil,
                `type`: Type? = nil
            ) {
                self._dispute = Expandable(id: dispute)
                self._refund = Expandable(id: refund)
                self.`type` = `type`
            }

            /// The type of source transaction.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case dispute
                case refund
            }
        }
    }
}

extension Stripe.Ref.ReserveRelease: Stripe.ResourceReference {
    public typealias Model = Stripe.Reserve.Release
}
