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

import StripeCheckout
import StripeCore
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Billing {
    /// Meters specify how to aggregate meter events over a billing period.
    public struct Meter: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Time at which the object was created.
        public var created: Date?
        public var customerMapping: CustomerMapping?
        public var defaultAggregation: DefaultAggregation?
        /// The meter's name.
        public var displayName: String?
        /// The name of the meter event to record usage for.
        public var eventName: String?
        /// The time window which meter events have been pre-aggregated for, if any.
        public var eventTimeWindow: EventTimeWindow?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The meter's status.
        public var status: Status?
        public var statusTransitions: StatusTransitions?
        /// Time at which the object was last updated.
        public var updated: Date?
        public var valueSettings: ValueSettings?

        public init(
            id: ID,
            object: String,
            created: Date? = nil,
            customerMapping: CustomerMapping? = nil,
            defaultAggregation: DefaultAggregation? = nil,
            displayName: String? = nil,
            eventName: String? = nil,
            eventTimeWindow: EventTimeWindow? = nil,
            livemode: Bool? = nil,
            status: Status? = nil,
            statusTransitions: StatusTransitions? = nil,
            updated: Date? = nil,
            valueSettings: ValueSettings? = nil
        ) {
            self.id = id
            self.object = object
            self.created = created
            self.customerMapping = customerMapping
            self.defaultAggregation = defaultAggregation
            self.displayName = displayName
            self.eventName = eventName
            self.eventTimeWindow = eventTimeWindow
            self.livemode = livemode
            self.status = status
            self.statusTransitions = statusTransitions
            self.updated = updated
            self.valueSettings = valueSettings
        }

        /// The time window which meter events have been pre-aggregated for, if any.
        public enum EventTimeWindow: String, Codable, Hashable, Sendable {
            case day
            case hour
        }

        /// The meter's status.
        public enum Status: String, Codable, Hashable, Sendable {
            case active
            case inactive
        }

        public struct CustomerMapping: Codable, Hashable, Sendable {
            /// The key in the meter event payload to use for mapping the event to a customer.
            public var eventPayloadKey: String?
            /// The method for mapping a meter event to a customer.
            public var `type`: String?

            public init(
                eventPayloadKey: String? = nil,
                `type`: String? = nil
            ) {
                self.eventPayloadKey = eventPayloadKey
                self.`type` = `type`
            }
        }

        public struct DefaultAggregation: Codable, Hashable, Sendable {
            /// Specifies how events are aggregated.
            public var formula: Formula?

            public init(
                formula: Formula? = nil
            ) {
                self.formula = formula
            }

            /// Specifies how events are aggregated.
            public enum Formula: String, Codable, Hashable, Sendable {
                case count
                case last
                case sum
            }
        }

        public struct StatusTransitions: Codable, Hashable, Sendable {
            /// The time the meter was deactivated, if any.
            public var deactivatedAt: Date?

            public init(
                deactivatedAt: Date? = nil
            ) {
                self.deactivatedAt = deactivatedAt
            }
        }

        public struct ValueSettings: Codable, Hashable, Sendable {
            /// The key in the meter event payload to use as the value for this meter.
            public var eventPayloadKey: String?

            public init(
                eventPayloadKey: String? = nil
            ) {
                self.eventPayloadKey = eventPayloadKey
            }
        }
    }
}

extension Stripe.Ref.BillingMeter: Stripe.ResourceReference {
    public typealias Model = Stripe.Billing.Meter
}
