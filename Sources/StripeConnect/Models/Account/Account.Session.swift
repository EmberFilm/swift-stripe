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

extension Stripe.Connect.Account {
    /// An AccountSession allows a Connect platform to grant access to a connected account in Connect embedded components.
    public struct Session: Codable, Hashable, Sendable {
        /// String representing the object's type.
        public let object: String
        /// The ID of the account the AccountSession was created for.
        public var account: String?
        /// The client secret of this AccountSession.
        public var clientSecret: String?
        public var components: Components?
        /// The timestamp at which this AccountSession will expire.
        public var expiresAt: Date?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?

        public init(
            object: String,
            account: String? = nil,
            clientSecret: String? = nil,
            components: Components? = nil,
            expiresAt: Date? = nil,
            livemode: Bool? = nil
        ) {
            self.object = object
            self.account = account
            self.clientSecret = clientSecret
            self.components = components
            self.expiresAt = expiresAt
            self.livemode = livemode
        }

        public struct Components: Codable, Hashable, Sendable {
            public var accountManagement: AccountManagement?
            public var accountOnboarding: AccountOnboarding?
            public var balanceReport: BalanceReport?
            public var balances: Balances?
            public var disputesList: DisputesList?
            public var documents: Documents?
            public var financialAccount: FinancialAccount?
            public var financialAccountTransactions: FinancialAccountTransactions?
            public var instantPayoutsPromotion: InstantPayoutsPromotion?
            @Boxed public var issuingCard: IssuingCard?
            public var issuingCardsList: IssuingCardsList?
            public var notificationBanner: NotificationBanner?
            public var paymentDetails: PaymentDetails?
            public var paymentDisputes: PaymentDisputes?
            public var paymentMethodSettings: PaymentMethodSettings?
            public var payments: Payments?
            public var payoutDetails: PayoutDetails?
            public var payoutReconciliationReport: PayoutReconciliationReport?
            public var payouts: Payouts?
            public var payoutsList: PayoutsList?
            public var reportingChart: ReportingChart?
            public var taxRegistrations: TaxRegistrations?
            public var taxSettings: TaxSettings?
            public var terminalHardwareOrders: TerminalHardwareOrders?
            public var terminalHardwareShop: TerminalHardwareShop?

            public init(
                accountManagement: AccountManagement? = nil,
                accountOnboarding: AccountOnboarding? = nil,
                balanceReport: BalanceReport? = nil,
                balances: Balances? = nil,
                disputesList: DisputesList? = nil,
                documents: Documents? = nil,
                financialAccount: FinancialAccount? = nil,
                financialAccountTransactions: FinancialAccountTransactions? = nil,
                instantPayoutsPromotion: InstantPayoutsPromotion? = nil,
                issuingCard: IssuingCard? = nil,
                issuingCardsList: IssuingCardsList? = nil,
                notificationBanner: NotificationBanner? = nil,
                paymentDetails: PaymentDetails? = nil,
                paymentDisputes: PaymentDisputes? = nil,
                paymentMethodSettings: PaymentMethodSettings? = nil,
                payments: Payments? = nil,
                payoutDetails: PayoutDetails? = nil,
                payoutReconciliationReport: PayoutReconciliationReport? = nil,
                payouts: Payouts? = nil,
                payoutsList: PayoutsList? = nil,
                reportingChart: ReportingChart? = nil,
                taxRegistrations: TaxRegistrations? = nil,
                taxSettings: TaxSettings? = nil,
                terminalHardwareOrders: TerminalHardwareOrders? = nil,
                terminalHardwareShop: TerminalHardwareShop? = nil
            ) {
                self.accountManagement = accountManagement
                self.accountOnboarding = accountOnboarding
                self.balanceReport = balanceReport
                self.balances = balances
                self.disputesList = disputesList
                self.documents = documents
                self.financialAccount = financialAccount
                self.financialAccountTransactions = financialAccountTransactions
                self.instantPayoutsPromotion = instantPayoutsPromotion
                self._issuingCard = Boxed(wrappedValue: issuingCard)
                self.issuingCardsList = issuingCardsList
                self.notificationBanner = notificationBanner
                self.paymentDetails = paymentDetails
                self.paymentDisputes = paymentDisputes
                self.paymentMethodSettings = paymentMethodSettings
                self.payments = payments
                self.payoutDetails = payoutDetails
                self.payoutReconciliationReport = payoutReconciliationReport
                self.payouts = payouts
                self.payoutsList = payoutsList
                self.reportingChart = reportingChart
                self.taxRegistrations = taxRegistrations
                self.taxSettings = taxSettings
                self.terminalHardwareOrders = terminalHardwareOrders
                self.terminalHardwareShop = terminalHardwareShop
            }

            public struct AccountManagement: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether Stripe user authentication is disabled.
                    public var disableStripeUserAuthentication: Bool?
                    /// Whether external account collection is enabled.
                    public var externalAccountCollection: Bool?

                    public init(
                        disableStripeUserAuthentication: Bool? = nil,
                        externalAccountCollection: Bool? = nil
                    ) {
                        self.disableStripeUserAuthentication = disableStripeUserAuthentication
                        self.externalAccountCollection = externalAccountCollection
                    }
                }
            }

            public struct AccountOnboarding: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether Stripe user authentication is disabled.
                    public var disableStripeUserAuthentication: Bool?
                    /// Whether external account collection is enabled.
                    public var externalAccountCollection: Bool?

                    public init(
                        disableStripeUserAuthentication: Bool? = nil,
                        externalAccountCollection: Bool? = nil
                    ) {
                        self.disableStripeUserAuthentication = disableStripeUserAuthentication
                        self.externalAccountCollection = externalAccountCollection
                    }
                }
            }

            public struct BalanceReport: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    public init() {}
                }
            }

            public struct Balances: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether Stripe user authentication is disabled.
                    public var disableStripeUserAuthentication: Bool?
                    /// Whether to allow payout schedule to be changed.
                    public var editPayoutSchedule: Bool?
                    /// Whether external account collection is enabled.
                    public var externalAccountCollection: Bool?
                    /// Whether to allow creation of instant payouts.
                    public var instantPayouts: Bool?
                    /// Whether to allow creation of standard payouts.
                    public var standardPayouts: Bool?

                    public init(
                        disableStripeUserAuthentication: Bool? = nil,
                        editPayoutSchedule: Bool? = nil,
                        externalAccountCollection: Bool? = nil,
                        instantPayouts: Bool? = nil,
                        standardPayouts: Bool? = nil
                    ) {
                        self.disableStripeUserAuthentication = disableStripeUserAuthentication
                        self.editPayoutSchedule = editPayoutSchedule
                        self.externalAccountCollection = externalAccountCollection
                        self.instantPayouts = instantPayouts
                        self.standardPayouts = standardPayouts
                    }
                }
            }

            public struct DisputesList: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether to allow capturing and cancelling payment intents.
                    public var capturePayments: Bool?
                    /// Whether connected accounts can manage destination charges that are created on behalf of them.
                    public var destinationOnBehalfOfChargeManagement: Bool?
                    /// Whether responding to disputes is enabled, including submitting evidence and accepting disputes.
                    public var disputeManagement: Bool?
                    /// Whether sending refunds is enabled.
                    public var refundManagement: Bool?
                    /// Whether to allow connected accounts to submit disputes using Smart Disputes.
                    public var smartDisputesManagement: Bool?

                    public init(
                        capturePayments: Bool? = nil,
                        destinationOnBehalfOfChargeManagement: Bool? = nil,
                        disputeManagement: Bool? = nil,
                        refundManagement: Bool? = nil,
                        smartDisputesManagement: Bool? = nil
                    ) {
                        self.capturePayments = capturePayments
                        self.destinationOnBehalfOfChargeManagement = destinationOnBehalfOfChargeManagement
                        self.disputeManagement = disputeManagement
                        self.refundManagement = refundManagement
                        self.smartDisputesManagement = smartDisputesManagement
                    }
                }
            }

            public struct Documents: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    public init() {}
                }
            }

            public struct FinancialAccount: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether Stripe user authentication is disabled.
                    public var disableStripeUserAuthentication: Bool?
                    /// Whether external account collection is enabled.
                    public var externalAccountCollection: Bool?
                    /// Whether to allow sending money.
                    public var sendMoney: Bool?
                    /// Whether to allow transferring balance.
                    public var transferBalance: Bool?

                    public init(
                        disableStripeUserAuthentication: Bool? = nil,
                        externalAccountCollection: Bool? = nil,
                        sendMoney: Bool? = nil,
                        transferBalance: Bool? = nil
                    ) {
                        self.disableStripeUserAuthentication = disableStripeUserAuthentication
                        self.externalAccountCollection = externalAccountCollection
                        self.sendMoney = sendMoney
                        self.transferBalance = transferBalance
                    }
                }
            }

            public struct FinancialAccountTransactions: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether to allow card spend dispute management features.
                    public var cardSpendDisputeManagement: Bool?

                    public init(
                        cardSpendDisputeManagement: Bool? = nil
                    ) {
                        self.cardSpendDisputeManagement = cardSpendDisputeManagement
                    }
                }
            }

            public struct InstantPayoutsPromotion: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether Stripe user authentication is disabled.
                    public var disableStripeUserAuthentication: Bool?
                    /// Whether external account collection is enabled.
                    public var externalAccountCollection: Bool?
                    /// Whether to allow creation of instant payouts.
                    public var instantPayouts: Bool?

                    public init(
                        disableStripeUserAuthentication: Bool? = nil,
                        externalAccountCollection: Bool? = nil,
                        instantPayouts: Bool? = nil
                    ) {
                        self.disableStripeUserAuthentication = disableStripeUserAuthentication
                        self.externalAccountCollection = externalAccountCollection
                        self.instantPayouts = instantPayouts
                    }
                }
            }

            public struct IssuingCard: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether to allow card management features.
                    public var cardManagement: Bool?
                    /// Whether to allow card spend dispute management features.
                    public var cardSpendDisputeManagement: Bool?
                    /// Whether to allow cardholder management features.
                    public var cardholderManagement: Bool?
                    /// Whether to allow spend control management features.
                    public var spendControlManagement: Bool?

                    public init(
                        cardManagement: Bool? = nil,
                        cardSpendDisputeManagement: Bool? = nil,
                        cardholderManagement: Bool? = nil,
                        spendControlManagement: Bool? = nil
                    ) {
                        self.cardManagement = cardManagement
                        self.cardSpendDisputeManagement = cardSpendDisputeManagement
                        self.cardholderManagement = cardholderManagement
                        self.spendControlManagement = spendControlManagement
                    }
                }
            }

            public struct IssuingCardsList: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether to allow card management features.
                    public var cardManagement: Bool?
                    /// Whether to allow card spend dispute management features.
                    public var cardSpendDisputeManagement: Bool?
                    /// Whether to allow cardholder management features.
                    public var cardholderManagement: Bool?
                    /// Whether Stripe user authentication is disabled.
                    public var disableStripeUserAuthentication: Bool?
                    /// Whether to allow spend control management features.
                    public var spendControlManagement: Bool?

                    public init(
                        cardManagement: Bool? = nil,
                        cardSpendDisputeManagement: Bool? = nil,
                        cardholderManagement: Bool? = nil,
                        disableStripeUserAuthentication: Bool? = nil,
                        spendControlManagement: Bool? = nil
                    ) {
                        self.cardManagement = cardManagement
                        self.cardSpendDisputeManagement = cardSpendDisputeManagement
                        self.cardholderManagement = cardholderManagement
                        self.disableStripeUserAuthentication = disableStripeUserAuthentication
                        self.spendControlManagement = spendControlManagement
                    }
                }
            }

            public struct NotificationBanner: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether Stripe user authentication is disabled.
                    public var disableStripeUserAuthentication: Bool?
                    /// Whether external account collection is enabled.
                    public var externalAccountCollection: Bool?

                    public init(
                        disableStripeUserAuthentication: Bool? = nil,
                        externalAccountCollection: Bool? = nil
                    ) {
                        self.disableStripeUserAuthentication = disableStripeUserAuthentication
                        self.externalAccountCollection = externalAccountCollection
                    }
                }
            }

            public struct PaymentDetails: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether to allow capturing and cancelling payment intents.
                    public var capturePayments: Bool?
                    /// Whether connected accounts can manage destination charges that are created on behalf of them.
                    public var destinationOnBehalfOfChargeManagement: Bool?
                    /// Whether responding to disputes is enabled, including submitting evidence and accepting disputes.
                    public var disputeManagement: Bool?
                    /// Whether sending refunds is enabled.
                    public var refundManagement: Bool?
                    /// Whether to allow connected accounts to submit disputes using Smart Disputes.
                    public var smartDisputesManagement: Bool?

                    public init(
                        capturePayments: Bool? = nil,
                        destinationOnBehalfOfChargeManagement: Bool? = nil,
                        disputeManagement: Bool? = nil,
                        refundManagement: Bool? = nil,
                        smartDisputesManagement: Bool? = nil
                    ) {
                        self.capturePayments = capturePayments
                        self.destinationOnBehalfOfChargeManagement = destinationOnBehalfOfChargeManagement
                        self.disputeManagement = disputeManagement
                        self.refundManagement = refundManagement
                        self.smartDisputesManagement = smartDisputesManagement
                    }
                }
            }

            public struct PaymentDisputes: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether connected accounts can manage destination charges that are created on behalf of them.
                    public var destinationOnBehalfOfChargeManagement: Bool?
                    /// Whether responding to disputes is enabled, including submitting evidence and accepting disputes.
                    public var disputeManagement: Bool?
                    /// Whether sending refunds is enabled.
                    public var refundManagement: Bool?
                    /// Whether to allow connected accounts to submit disputes using Smart Disputes.
                    public var smartDisputesManagement: Bool?

                    public init(
                        destinationOnBehalfOfChargeManagement: Bool? = nil,
                        disputeManagement: Bool? = nil,
                        refundManagement: Bool? = nil,
                        smartDisputesManagement: Bool? = nil
                    ) {
                        self.destinationOnBehalfOfChargeManagement = destinationOnBehalfOfChargeManagement
                        self.disputeManagement = disputeManagement
                        self.refundManagement = refundManagement
                        self.smartDisputesManagement = smartDisputesManagement
                    }
                }
            }

            public struct PaymentMethodSettings: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether Stripe user authentication is disabled.
                    public var disableStripeUserAuthentication: Bool?

                    public init(
                        disableStripeUserAuthentication: Bool? = nil
                    ) {
                        self.disableStripeUserAuthentication = disableStripeUserAuthentication
                    }
                }
            }

            public struct Payments: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether to allow capturing and cancelling payment intents.
                    public var capturePayments: Bool?
                    /// Whether connected accounts can manage destination charges that are created on behalf of them.
                    public var destinationOnBehalfOfChargeManagement: Bool?
                    /// Whether responding to disputes is enabled, including submitting evidence and accepting disputes.
                    public var disputeManagement: Bool?
                    /// Whether sending refunds is enabled.
                    public var refundManagement: Bool?
                    /// Whether to allow connected accounts to submit disputes using Smart Disputes.
                    public var smartDisputesManagement: Bool?

                    public init(
                        capturePayments: Bool? = nil,
                        destinationOnBehalfOfChargeManagement: Bool? = nil,
                        disputeManagement: Bool? = nil,
                        refundManagement: Bool? = nil,
                        smartDisputesManagement: Bool? = nil
                    ) {
                        self.capturePayments = capturePayments
                        self.destinationOnBehalfOfChargeManagement = destinationOnBehalfOfChargeManagement
                        self.disputeManagement = disputeManagement
                        self.refundManagement = refundManagement
                        self.smartDisputesManagement = smartDisputesManagement
                    }
                }
            }

            public struct PayoutDetails: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    public init() {}
                }
            }

            public struct PayoutReconciliationReport: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    public init() {}
                }
            }

            public struct Payouts: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    /// Whether Stripe user authentication is disabled.
                    public var disableStripeUserAuthentication: Bool?
                    /// Whether to allow payout schedule to be changed.
                    public var editPayoutSchedule: Bool?
                    /// Whether external account collection is enabled.
                    public var externalAccountCollection: Bool?
                    /// Whether to allow creation of instant payouts.
                    public var instantPayouts: Bool?
                    /// Whether to allow creation of standard payouts.
                    public var standardPayouts: Bool?

                    public init(
                        disableStripeUserAuthentication: Bool? = nil,
                        editPayoutSchedule: Bool? = nil,
                        externalAccountCollection: Bool? = nil,
                        instantPayouts: Bool? = nil,
                        standardPayouts: Bool? = nil
                    ) {
                        self.disableStripeUserAuthentication = disableStripeUserAuthentication
                        self.editPayoutSchedule = editPayoutSchedule
                        self.externalAccountCollection = externalAccountCollection
                        self.instantPayouts = instantPayouts
                        self.standardPayouts = standardPayouts
                    }
                }
            }

            public struct PayoutsList: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    public init() {}
                }
            }

            public struct ReportingChart: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    public init() {}
                }
            }

            public struct TaxRegistrations: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    public init() {}
                }
            }

            public struct TaxSettings: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    public init() {}
                }
            }

            public struct TerminalHardwareOrders: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    public init() {}
                }
            }

            public struct TerminalHardwareShop: Codable, Hashable, Sendable {
                /// Whether the embedded component is enabled.
                public var enabled: Bool?
                public var features: Features?

                public init(
                    enabled: Bool? = nil,
                    features: Features? = nil
                ) {
                    self.enabled = enabled
                    self.features = features
                }

                public struct Features: Codable, Hashable, Sendable {
                    public init() {}
                }
            }
        }
    }
}

extension Stripe.Ref.AccountSession: Stripe.ResourceReference {
    public typealias Model = Stripe.Connect.Account.Session
}
