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
    /// An Authorization represents the set of credentials used to connect a group of Financial Connections Accounts.
    public struct Authorization: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The name of the institution that this authorization belongs to.
        public var institutionName: String?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The status of the connection to the Authorization.
        public var status: Status?
        public var statusDetails: StatusDetails?

        public init(
            id: ID,
            object: String,
            institutionName: String? = nil,
            livemode: Bool? = nil,
            status: Status? = nil,
            statusDetails: StatusDetails? = nil
        ) {
            self.id = id
            self.object = object
            self.institutionName = institutionName
            self.livemode = livemode
            self.status = status
            self.statusDetails = statusDetails
        }

        /// The status of the connection to the Authorization.
        public enum Status: String, Codable, Hashable, Sendable {
            case active
            case inactive
        }

        public struct StatusDetails: Codable, Hashable, Sendable {
            public var active: Active?
            public var inactive: Inactive?

            public init(
                active: Active? = nil,
                inactive: Inactive? = nil
            ) {
                self.active = active
                self.inactive = inactive
            }

            public struct Active: Codable, Hashable, Sendable {
                /// The action (if any) to proactively relink the Authorization.
                public var action: Action?
                /// When the Authorization is expected to become inactive, if applicable.
                public var expectedDeactivationDate: Date?

                public init(
                    action: Action? = nil,
                    expectedDeactivationDate: Date? = nil
                ) {
                    self.action = action
                    self.expectedDeactivationDate = expectedDeactivationDate
                }

                /// The action (if any) to proactively relink the Authorization.
                public enum Action: String, Codable, Hashable, Sendable {
                    case none
                    case relinkRequired = "relink_required"
                }
            }

            public struct Inactive: Codable, Hashable, Sendable {
                /// The action (if any) to relink the inactive Authorization.
                public var action: Action?

                public init(
                    action: Action? = nil
                ) {
                    self.action = action
                }

                /// The action (if any) to relink the inactive Authorization.
                public enum Action: String, Codable, Hashable, Sendable {
                    case none
                    case relinkRequired = "relink_required"
                }
            }
        }
    }
}

extension Stripe.Ref.FinancialConnectionsAuthorization: Stripe.ResourceReference {
    public typealias Model = FinancialConnections.Authorization
}
