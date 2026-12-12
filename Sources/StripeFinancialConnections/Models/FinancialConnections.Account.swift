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
    /// A Financial Connections Account represents an account that exists outside of Stripe, to which you have been granted.
    public struct Account: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The account holder that this account belongs to.
        public var accountHolder: Stripe.Shared.AccountHolder?
        /// Details about the account numbers.
        public var accountNumbers: [AccountNumbers]?
        /// The most recent information about the account's balance.
        public var balance: Balance?
        /// The state of the most recent attempt to refresh the account balance.
        public var balanceRefresh: BalanceRefresh?
        /// The type of the account.
        public var category: Category?
        /// Time at which the object was created.
        public var created: Date?
        /// A human-readable name that has been assigned to this account, either by the account holder or by the institution.
        public var displayName: String?
        /// The name of the institution that holds this account.
        public var institutionName: String?
        /// The last 4 digits of the account number.
        public var last4: String?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The ID of the Financial Connections Account Ownership object associated with this account.
        @Expandable<Ownership> public var ownership: String?
        /// The state of the most recent attempt to refresh the account owners.
        public var ownershipRefresh: OwnershipRefresh?
        /// The list of permissions granted by this account.
        public var permissions: [Permissions]?
        /// The status of the link to the account.
        public var status: Status?
        public var statusDetails: StatusDetails?
        /// If `category` is `cash`, one of: - `checking` - `savings` - `other` If `category` is `credit`, one of: - `mortgage` -.
        public var subcategory: Subcategory?
        /// The list of data refresh subscriptions requested on this account.
        public var subscriptions: [String]?
        /// The PaymentMethod type(s) that can be created from this account.
        public var supportedPaymentMethodTypes: [SupportedPaymentMethodTypes]?
        /// The state of the most recent attempt to refresh the account transactions.
        public var transactionRefresh: TransactionRefresh?

        public init(
            id: ID,
            object: String,
            accountHolder: Stripe.Shared.AccountHolder? = nil,
            accountNumbers: [AccountNumbers]? = nil,
            balance: Balance? = nil,
            balanceRefresh: BalanceRefresh? = nil,
            category: Category? = nil,
            created: Date? = nil,
            displayName: String? = nil,
            institutionName: String? = nil,
            last4: String? = nil,
            livemode: Bool? = nil,
            ownership: String? = nil,
            ownershipRefresh: OwnershipRefresh? = nil,
            permissions: [Permissions]? = nil,
            status: Status? = nil,
            statusDetails: StatusDetails? = nil,
            subcategory: Subcategory? = nil,
            subscriptions: [String]? = nil,
            supportedPaymentMethodTypes: [SupportedPaymentMethodTypes]? = nil,
            transactionRefresh: TransactionRefresh? = nil
        ) {
            self.id = id
            self.object = object
            self.accountHolder = accountHolder
            self.accountNumbers = accountNumbers
            self.balance = balance
            self.balanceRefresh = balanceRefresh
            self.category = category
            self.created = created
            self.displayName = displayName
            self.institutionName = institutionName
            self.last4 = last4
            self.livemode = livemode
            self._ownership = Expandable(id: ownership)
            self.ownershipRefresh = ownershipRefresh
            self.permissions = permissions
            self.status = status
            self.statusDetails = statusDetails
            self.subcategory = subcategory
            self.subscriptions = subscriptions
            self.supportedPaymentMethodTypes = supportedPaymentMethodTypes
            self.transactionRefresh = transactionRefresh
        }

        /// The type of the account.
        public enum Category: String, Codable, Hashable, Sendable {
            case cash
            case credit
            case investment
            case other
        }

        public enum Permissions: String, Codable, Hashable, Sendable {
            case balances
            case ownership
            case paymentMethod = "payment_method"
            case transactions
        }

        /// The status of the link to the account.
        public enum Status: String, Codable, Hashable, Sendable {
            case active
            case disconnected
            case inactive
        }

        /// If `category` is `cash`, one of: - `checking` - `savings` - `other` If `category` is `credit`, one of: - `mortgage` -.
        public enum Subcategory: String, Codable, Hashable, Sendable {
            case checking
            case creditCard = "credit_card"
            case lineOfCredit = "line_of_credit"
            case mortgage
            case other
            case savings
        }

        public enum SupportedPaymentMethodTypes: String, Codable, Hashable, Sendable {
            case link
            case usBankAccount = "us_bank_account"
        }

        public struct AccountNumbers: Codable, Hashable, Sendable {
            /// When the account number is expected to expire, if applicable.
            public var expectedExpiryDate: Date?
            /// The type of account number associated with the account.
            public var identifierType: IdentifierType?
            /// Whether the account number is currently active and usable for transactions.
            public var status: Status?
            /// The payment networks that the account number can be used for.
            public var supportedNetworks: [String]?

            public init(
                expectedExpiryDate: Date? = nil,
                identifierType: IdentifierType? = nil,
                status: Status? = nil,
                supportedNetworks: [String]? = nil
            ) {
                self.expectedExpiryDate = expectedExpiryDate
                self.identifierType = identifierType
                self.status = status
                self.supportedNetworks = supportedNetworks
            }

            /// The type of account number associated with the account.
            public enum IdentifierType: String, Codable, Hashable, Sendable {
                case accountNumber = "account_number"
                case tokenizedAccountNumber = "tokenized_account_number"
            }

            /// Whether the account number is currently active and usable for transactions.
            public enum Status: String, Codable, Hashable, Sendable {
                case deactivated
                case expired
                case pending
                case transactable
            }
        }

        public struct Balance: Codable, Hashable, Sendable {
            /// The time that the external institution calculated this balance.
            public var asOf: Date?
            public var cash: Cash?
            public var credit: Credit?
            /// The balances owed to (or by) the account holder, before subtracting any outbound pending transactions or adding any.
            public var current: [String: Int]?
            /// The `type` of the balance.
            public var `type`: Type?

            public init(
                asOf: Date? = nil,
                cash: Cash? = nil,
                credit: Credit? = nil,
                current: [String: Int]? = nil,
                `type`: Type? = nil
            ) {
                self.asOf = asOf
                self.cash = cash
                self.credit = credit
                self.current = current
                self.`type` = `type`
            }

            /// The `type` of the balance.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case cash
                case credit
            }

            public struct Cash: Codable, Hashable, Sendable {
                /// The funds available to the account holder.
                public var available: [String: Int]?

                public init(
                    available: [String: Int]? = nil
                ) {
                    self.available = available
                }
            }

            public struct Credit: Codable, Hashable, Sendable {
                /// The credit that has been used by the account holder.
                public var used: [String: Int]?

                public init(
                    used: [String: Int]? = nil
                ) {
                    self.used = used
                }
            }
        }

        public struct BalanceRefresh: Codable, Hashable, Sendable {
            /// The time at which the last refresh attempt was initiated.
            public var lastAttemptedAt: Date?
            /// Time at which the next balance refresh can be initiated.
            public var nextRefreshAvailableAt: Date?
            /// The status of the last refresh attempt.
            public var status: Status?

            public init(
                lastAttemptedAt: Date? = nil,
                nextRefreshAvailableAt: Date? = nil,
                status: Status? = nil
            ) {
                self.lastAttemptedAt = lastAttemptedAt
                self.nextRefreshAvailableAt = nextRefreshAvailableAt
                self.status = status
            }

            /// The status of the last refresh attempt.
            public enum Status: String, Codable, Hashable, Sendable {
                case failed
                case pending
                case succeeded
            }
        }

        /// Describes a snapshot of the owners of an account at a particular point in time.
        public struct Ownership: Codable, Hashable, Sendable, Identifiable, Stripe.ResourceReference {
            public typealias Model = Self
            public typealias ID = String
            public let id: ID
            /// String representing the object's type.
            public let object: String
            /// Time at which the object was created.
            public var created: Date?
            /// A paginated list of owners for this account.
            public var owners: Owners?

            public init(
                id: ID,
                object: String,
                created: Date? = nil,
                owners: Owners? = nil
            ) {
                self.id = id
                self.object = object
                self.created = created
                self.owners = owners
            }

            /// A paginated list of owners for this account.
            public struct Owners: Codable, Hashable, Sendable {
                /// String representing the object's type.
                public let object: String
                /// Details about each object.
                public var data: [FinancialConnections.AccountOwner]?
                /// True if this list has another page of items after this one that can be fetched.
                public var hasMore: Bool?
                /// The URL where this list can be accessed.
                public var url: String?

                public init(
                    object: String,
                    data: [FinancialConnections.AccountOwner]? = nil,
                    hasMore: Bool? = nil,
                    url: String? = nil
                ) {
                    self.object = object
                    self.data = data
                    self.hasMore = hasMore
                    self.url = url
                }
            }
        }

        public struct OwnershipRefresh: Codable, Hashable, Sendable {
            /// The time at which the last refresh attempt was initiated.
            public var lastAttemptedAt: Date?
            /// Time at which the next ownership refresh can be initiated.
            public var nextRefreshAvailableAt: Date?
            /// The status of the last refresh attempt.
            public var status: Status?

            public init(
                lastAttemptedAt: Date? = nil,
                nextRefreshAvailableAt: Date? = nil,
                status: Status? = nil
            ) {
                self.lastAttemptedAt = lastAttemptedAt
                self.nextRefreshAvailableAt = nextRefreshAvailableAt
                self.status = status
            }

            /// The status of the last refresh attempt.
            public enum Status: String, Codable, Hashable, Sendable {
                case failed
                case pending
                case succeeded
            }
        }

        public struct StatusDetails: Codable, Hashable, Sendable {
            public var active: Active?

            public init(
                active: Active? = nil
            ) {
                self.active = active
            }

            public struct Active: Codable, Hashable, Sendable {
                /// The action (if any) to proactively relink the Account.
                public var action: Action?
                /// The underlying cause of the Account becoming inactive.
                public var cause: Cause?
                /// When the Account is expected to become inactive, if applicable.
                public var expectedDeactivationDate: Date?

                public init(
                    action: Action? = nil,
                    cause: Cause? = nil,
                    expectedDeactivationDate: Date? = nil
                ) {
                    self.action = action
                    self.cause = cause
                    self.expectedDeactivationDate = expectedDeactivationDate
                }

                /// The action (if any) to proactively relink the Account.
                public enum Action: String, Codable, Hashable, Sendable {
                    case none
                    case relinkRequired = "relink_required"
                }

                /// The underlying cause of the Account becoming inactive.
                public enum Cause: String, Codable, Hashable, Sendable {
                    case accessExpired = "access_expired"
                    case institutionRequirement = "institution_requirement"
                    case unspecified
                }
            }
        }

        public struct TransactionRefresh: Codable, Hashable, Sendable, Identifiable {
            public typealias ID = String
            public let id: ID
            /// The time at which the last refresh attempt was initiated.
            public var lastAttemptedAt: Date?
            /// Time at which the next transaction refresh can be initiated.
            public var nextRefreshAvailableAt: Date?
            /// The status of the last refresh attempt.
            public var status: Status?

            public init(
                id: ID,
                lastAttemptedAt: Date? = nil,
                nextRefreshAvailableAt: Date? = nil,
                status: Status? = nil
            ) {
                self.id = id
                self.lastAttemptedAt = lastAttemptedAt
                self.nextRefreshAvailableAt = nextRefreshAvailableAt
                self.status = status
            }

            /// The status of the last refresh attempt.
            public enum Status: String, Codable, Hashable, Sendable {
                case failed
                case pending
                case succeeded
            }
        }
    }
}

extension Stripe.Ref.FinancialConnectionsAccount: Stripe.ResourceReference {
    public typealias Model = FinancialConnections.Account
}
