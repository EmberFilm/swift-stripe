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
    /// ReservePlans are used to automatically place holds on a merchant's funds until the plan expires.
    public struct Plan: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Time at which the object was created.
        public var created: Date?
        /// Indicates which party created this ReservePlan.
        public var createdBy: CreatedBy?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// The balance destination to which the reserved funds are sent.
        public var destination: Destination?
        /// Time at which the ReservePlan was disabled.
        public var disabledAt: Date?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The percent of each Charge to reserve.
        public var percent: Int?
        /// The current status of the ReservePlan.
        public var status: Status?
        /// The type of the ReservePlan.
        public var `type`: Type?
        /// The payload `type` selects.
        public var details: Details

        fileprivate enum CodingKeys: String, CodingKey {
            case id
            case object
            case created
            case createdBy
            case currency
            case destination
            case disabledAt
            case livemode
            case metadata
            case percent
            case status
            case `type`
            case fixedRelease
            case manualRelease
            case rollingRelease
        }

        public init(
            id: ID,
            object: String,
            created: Date? = nil,
            createdBy: CreatedBy? = nil,
            currency: Stripe.Currency? = nil,
            destination: Destination? = nil,
            disabledAt: Date? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            percent: Int? = nil,
            status: Status? = nil,
            `type`: Type? = nil,
            details: Details
        ) {
            self.id = id
            self.object = object
            self.created = created
            self.createdBy = createdBy
            self.currency = currency
            self.destination = destination
            self.disabledAt = disabledAt
            self.livemode = livemode
            self.metadata = metadata
            self.percent = percent
            self.status = status
            self.`type` = `type`
            self.details = details
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.id = try container.decode(ID.self, forKey: .id)
            self.object = try container.decode(String.self, forKey: .object)
            self.created = try container.decodeIfPresent(Date.self, forKey: .created)
            self.createdBy = try container.decodeIfPresent(CreatedBy.self, forKey: .createdBy)
            self.currency = try container.decodeIfPresent(Stripe.Currency.self, forKey: .currency)
            self.destination = try container.decodeIfPresent(Destination.self, forKey: .destination)
            self.disabledAt = try container.decodeIfPresent(Date.self, forKey: .disabledAt)
            self.livemode = try container.decodeIfPresent(Bool.self, forKey: .livemode)
            self.metadata = try container.decodeIfPresent([String: String].self, forKey: .metadata)
            self.percent = try container.decodeIfPresent(Int.self, forKey: .percent)
            self.status = try container.decodeIfPresent(Status.self, forKey: .status)
            self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
            self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(id, forKey: .id)
            try container.encode(object, forKey: .object)
            try container.encodeIfPresent(created, forKey: .created)
            try container.encodeIfPresent(createdBy, forKey: .createdBy)
            try container.encodeIfPresent(currency, forKey: .currency)
            try container.encodeIfPresent(destination, forKey: .destination)
            try container.encodeIfPresent(disabledAt, forKey: .disabledAt)
            try container.encodeIfPresent(livemode, forKey: .livemode)
            try container.encodeIfPresent(metadata, forKey: .metadata)
            try container.encodeIfPresent(percent, forKey: .percent)
            try container.encodeIfPresent(status, forKey: .status)
            try container.encodeIfPresent(`type`, forKey: .`type`)
            try details.encode(into: &container)
        }

        /// Indicates which party created this ReservePlan.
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

        /// The current status of the ReservePlan.
        public enum Status: String, Codable, Hashable, Sendable {
            case active
            case disabled
            case expired
            case other
        }

        /// The type of the ReservePlan.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case fixedRelease = "fixed_release"
            case manualRelease = "manual_release"
            case other
            case rollingRelease = "rolling_release"
        }

        public struct FixedRelease: Codable, Hashable, Sendable {
            /// The time after which all reserved funds are requested for release.
            public var releaseAfter: Int?
            /// The time at which reserved funds are scheduled for release, automatically set to midnight UTC of the day after.
            public var scheduledRelease: Date?

            public init(
                releaseAfter: Int? = nil,
                scheduledRelease: Date? = nil
            ) {
                self.releaseAfter = releaseAfter
                self.scheduledRelease = scheduledRelease
            }
        }

        public struct ManualRelease: Codable, Hashable, Sendable {
            public init() {}
        }

        public struct RollingRelease: Codable, Hashable, Sendable {
            /// The number of days to reserve funds before releasing.
            public var daysAfterCharge: Int?
            /// The time at which the ReservePlan expires.
            public var expiresOn: Int?

            public init(
                daysAfterCharge: Int? = nil,
                expiresOn: Int? = nil
            ) {
                self.daysAfterCharge = daysAfterCharge
                self.expiresOn = expiresOn
            }
        }

        /// The payload `type` selects; `unknown` carries a type this package does not model.
        public indirect enum Details: Hashable, Sendable {
            case fixedRelease(FixedRelease)
            case manualRelease(ManualRelease)
            case rollingRelease(RollingRelease)
            case other
            case unknown(type: String)

            public var fixedRelease: FixedRelease? {
                if case .fixedRelease(let value) = self { return value }
                return nil
            }
            public var manualRelease: ManualRelease? {
                if case .manualRelease(let value) = self { return value }
                return nil
            }
            public var rollingRelease: RollingRelease? {
                if case .rollingRelease(let value) = self { return value }
                return nil
            }

            fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                switch type {
                case "fixed_release":
                    if let value = try container.decodeIfPresent(FixedRelease.self, forKey: .fixedRelease) {
                        self = .fixedRelease(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "manual_release":
                    if let value = try container.decodeIfPresent(ManualRelease.self, forKey: .manualRelease) {
                        self = .manualRelease(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "rolling_release":
                    if let value = try container.decodeIfPresent(RollingRelease.self, forKey: .rollingRelease) {
                        self = .rollingRelease(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "other": self = .other
                default: self = .unknown(type: type)
                }
            }

            fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                switch self {
                case .fixedRelease(let value): try container.encode(value, forKey: .fixedRelease)
                case .manualRelease(let value): try container.encode(value, forKey: .manualRelease)
                case .rollingRelease(let value): try container.encode(value, forKey: .rollingRelease)
                default: break
                }
            }
        }
    }
}

extension Stripe.Ref.ReservePlan: Stripe.ResourceReference {
    public typealias Model = Stripe.Reserve.Plan
}
