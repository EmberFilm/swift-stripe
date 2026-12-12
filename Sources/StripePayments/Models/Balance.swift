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

extension Stripe {
    /// This is an object representing your Stripe balance.
    public struct Balance: Codable, Hashable, Sendable {
        /// String representing the object's type.
        public let object: String
        /// Available funds that you can transfer or pay out automatically by Stripe or explicitly through the Transfers API or.
        public var available: [Available]?
        /// Funds held due to negative balances on connected accounts where account.controller.requirement_collection is.
        public var connectReserved: [ConnectReserved]?
        /// Funds that you can pay out using Instant Payouts.
        public var instantAvailable: [InstantAvailable]?
        public var issuing: Issuing?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Funds that aren't available in the balance yet.
        public var pending: [Pending]?
        public var refundAndDisputePrefunding: RefundAndDisputePrefunding?

        public init(
            object: String,
            available: [Available]? = nil,
            connectReserved: [ConnectReserved]? = nil,
            instantAvailable: [InstantAvailable]? = nil,
            issuing: Issuing? = nil,
            livemode: Bool? = nil,
            pending: [Pending]? = nil,
            refundAndDisputePrefunding: RefundAndDisputePrefunding? = nil
        ) {
            self.object = object
            self.available = available
            self.connectReserved = connectReserved
            self.instantAvailable = instantAvailable
            self.issuing = issuing
            self.livemode = livemode
            self.pending = pending
            self.refundAndDisputePrefunding = refundAndDisputePrefunding
        }

        public struct Available: Codable, Hashable, Sendable {
            /// Balance amount.
            public var amount: Int?
            /// Three-letter ISO currency code, in lowercase.
            public var currency: Stripe.Currency?
            public var sourceTypes: SourceTypes?

            public init(
                amount: Int? = nil,
                currency: Stripe.Currency? = nil,
                sourceTypes: SourceTypes? = nil
            ) {
                self.amount = amount
                self.currency = currency
                self.sourceTypes = sourceTypes
            }

            public struct SourceTypes: Codable, Hashable, Sendable {
                /// Amount coming from legacy US ACH payments.
                public var bankAccount: Int?
                /// Amount coming from most payment methods, including cards as well as non-legacy bank debits.
                public var card: Int?
                /// Amount coming from FPX, a Malaysian payment method.
                public var fpx: Int?

                public init(
                    bankAccount: Int? = nil,
                    card: Int? = nil,
                    fpx: Int? = nil
                ) {
                    self.bankAccount = bankAccount
                    self.card = card
                    self.fpx = fpx
                }
            }
        }

        public struct ConnectReserved: Codable, Hashable, Sendable {
            /// Balance amount.
            public var amount: Int?
            /// Three-letter ISO currency code, in lowercase.
            public var currency: Stripe.Currency?
            public var sourceTypes: SourceTypes?

            public init(
                amount: Int? = nil,
                currency: Stripe.Currency? = nil,
                sourceTypes: SourceTypes? = nil
            ) {
                self.amount = amount
                self.currency = currency
                self.sourceTypes = sourceTypes
            }

            public struct SourceTypes: Codable, Hashable, Sendable {
                /// Amount coming from legacy US ACH payments.
                public var bankAccount: Int?
                /// Amount coming from most payment methods, including cards as well as non-legacy bank debits.
                public var card: Int?
                /// Amount coming from FPX, a Malaysian payment method.
                public var fpx: Int?

                public init(
                    bankAccount: Int? = nil,
                    card: Int? = nil,
                    fpx: Int? = nil
                ) {
                    self.bankAccount = bankAccount
                    self.card = card
                    self.fpx = fpx
                }
            }
        }

        public struct InstantAvailable: Codable, Hashable, Sendable {
            /// Balance amount.
            public var amount: Int?
            /// Three-letter ISO currency code, in lowercase.
            public var currency: Stripe.Currency?
            /// Breakdown of balance by destination.
            public var netAvailable: [NetAvailable]?
            public var sourceTypes: SourceTypes?

            public init(
                amount: Int? = nil,
                currency: Stripe.Currency? = nil,
                netAvailable: [NetAvailable]? = nil,
                sourceTypes: SourceTypes? = nil
            ) {
                self.amount = amount
                self.currency = currency
                self.netAvailable = netAvailable
                self.sourceTypes = sourceTypes
            }

            public struct NetAvailable: Codable, Hashable, Sendable {
                /// Net balance amount, subtracting fees from platform-set pricing.
                public var amount: Int?
                /// ID of the external account for this net balance (not expandable).
                public var destination: String?
                public var sourceTypes: SourceTypes?

                public init(
                    amount: Int? = nil,
                    destination: String? = nil,
                    sourceTypes: SourceTypes? = nil
                ) {
                    self.amount = amount
                    self.destination = destination
                    self.sourceTypes = sourceTypes
                }

                public struct SourceTypes: Codable, Hashable, Sendable {
                    /// Amount coming from legacy US ACH payments.
                    public var bankAccount: Int?
                    /// Amount coming from most payment methods, including cards as well as non-legacy bank debits.
                    public var card: Int?
                    /// Amount coming from FPX, a Malaysian payment method.
                    public var fpx: Int?

                    public init(
                        bankAccount: Int? = nil,
                        card: Int? = nil,
                        fpx: Int? = nil
                    ) {
                        self.bankAccount = bankAccount
                        self.card = card
                        self.fpx = fpx
                    }
                }
            }

            public struct SourceTypes: Codable, Hashable, Sendable {
                /// Amount coming from legacy US ACH payments.
                public var bankAccount: Int?
                /// Amount coming from most payment methods, including cards as well as non-legacy bank debits.
                public var card: Int?
                /// Amount coming from FPX, a Malaysian payment method.
                public var fpx: Int?

                public init(
                    bankAccount: Int? = nil,
                    card: Int? = nil,
                    fpx: Int? = nil
                ) {
                    self.bankAccount = bankAccount
                    self.card = card
                    self.fpx = fpx
                }
            }
        }

        public struct Issuing: Codable, Hashable, Sendable {
            /// Funds that are available for use.
            public var available: [Available]?

            public init(
                available: [Available]? = nil
            ) {
                self.available = available
            }

            public struct Available: Codable, Hashable, Sendable {
                /// Balance amount.
                public var amount: Int?
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Stripe.Currency?
                public var sourceTypes: SourceTypes?

                public init(
                    amount: Int? = nil,
                    currency: Stripe.Currency? = nil,
                    sourceTypes: SourceTypes? = nil
                ) {
                    self.amount = amount
                    self.currency = currency
                    self.sourceTypes = sourceTypes
                }

                public struct SourceTypes: Codable, Hashable, Sendable {
                    /// Amount coming from legacy US ACH payments.
                    public var bankAccount: Int?
                    /// Amount coming from most payment methods, including cards as well as non-legacy bank debits.
                    public var card: Int?
                    /// Amount coming from FPX, a Malaysian payment method.
                    public var fpx: Int?

                    public init(
                        bankAccount: Int? = nil,
                        card: Int? = nil,
                        fpx: Int? = nil
                    ) {
                        self.bankAccount = bankAccount
                        self.card = card
                        self.fpx = fpx
                    }
                }
            }
        }

        public struct Pending: Codable, Hashable, Sendable {
            /// Balance amount.
            public var amount: Int?
            /// Three-letter ISO currency code, in lowercase.
            public var currency: Stripe.Currency?
            public var sourceTypes: SourceTypes?

            public init(
                amount: Int? = nil,
                currency: Stripe.Currency? = nil,
                sourceTypes: SourceTypes? = nil
            ) {
                self.amount = amount
                self.currency = currency
                self.sourceTypes = sourceTypes
            }

            public struct SourceTypes: Codable, Hashable, Sendable {
                /// Amount coming from legacy US ACH payments.
                public var bankAccount: Int?
                /// Amount coming from most payment methods, including cards as well as non-legacy bank debits.
                public var card: Int?
                /// Amount coming from FPX, a Malaysian payment method.
                public var fpx: Int?

                public init(
                    bankAccount: Int? = nil,
                    card: Int? = nil,
                    fpx: Int? = nil
                ) {
                    self.bankAccount = bankAccount
                    self.card = card
                    self.fpx = fpx
                }
            }
        }

        public struct RefundAndDisputePrefunding: Codable, Hashable, Sendable {
            /// Funds that are available for use.
            public var available: [Available]?
            /// Funds that are pending.
            public var pending: [Pending]?

            public init(
                available: [Available]? = nil,
                pending: [Pending]? = nil
            ) {
                self.available = available
                self.pending = pending
            }

            public struct Available: Codable, Hashable, Sendable {
                /// Balance amount.
                public var amount: Int?
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Stripe.Currency?
                public var sourceTypes: SourceTypes?

                public init(
                    amount: Int? = nil,
                    currency: Stripe.Currency? = nil,
                    sourceTypes: SourceTypes? = nil
                ) {
                    self.amount = amount
                    self.currency = currency
                    self.sourceTypes = sourceTypes
                }

                public struct SourceTypes: Codable, Hashable, Sendable {
                    /// Amount coming from legacy US ACH payments.
                    public var bankAccount: Int?
                    /// Amount coming from most payment methods, including cards as well as non-legacy bank debits.
                    public var card: Int?
                    /// Amount coming from FPX, a Malaysian payment method.
                    public var fpx: Int?

                    public init(
                        bankAccount: Int? = nil,
                        card: Int? = nil,
                        fpx: Int? = nil
                    ) {
                        self.bankAccount = bankAccount
                        self.card = card
                        self.fpx = fpx
                    }
                }
            }

            public struct Pending: Codable, Hashable, Sendable {
                /// Balance amount.
                public var amount: Int?
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Stripe.Currency?
                public var sourceTypes: SourceTypes?

                public init(
                    amount: Int? = nil,
                    currency: Stripe.Currency? = nil,
                    sourceTypes: SourceTypes? = nil
                ) {
                    self.amount = amount
                    self.currency = currency
                    self.sourceTypes = sourceTypes
                }

                public struct SourceTypes: Codable, Hashable, Sendable {
                    /// Amount coming from legacy US ACH payments.
                    public var bankAccount: Int?
                    /// Amount coming from most payment methods, including cards as well as non-legacy bank debits.
                    public var card: Int?
                    /// Amount coming from FPX, a Malaysian payment method.
                    public var fpx: Int?

                    public init(
                        bankAccount: Int? = nil,
                        card: Int? = nil,
                        fpx: Int? = nil
                    ) {
                        self.bankAccount = bankAccount
                        self.card = card
                        self.fpx = fpx
                    }
                }
            }
        }
    }
}

extension Stripe.Ref.Balance: Stripe.ResourceReference {
    public typealias Model = Stripe.Balance
}
