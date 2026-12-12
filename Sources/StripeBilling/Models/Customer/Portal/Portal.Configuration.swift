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

extension Stripe.Billing.Customer.Portal {
    /// A portal configuration describes the functionality and behavior you embed in a portal session.
    public struct Configuration: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Whether the configuration is active and can be used to create portal sessions.
        public var active: Bool?
        /// ID of the Connect Application that created the configuration.
        @Expandable<Stripe.Ref.Application> public var application: String?
        public var businessProfile: BusinessProfile?
        /// Time at which the object was created.
        public var created: Date?
        /// The default URL to redirect customers to when they click on the portal's link to return to your website.
        public var defaultReturnUrl: String?
        public var features: Features?
        /// Whether the configuration is the default.
        public var isDefault: Bool?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        public var loginPage: LoginPage?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The name of the configuration.
        public var name: String?
        /// Time at which the object was last updated.
        public var updated: Date?

        public init(
            id: ID,
            object: String,
            active: Bool? = nil,
            application: String? = nil,
            businessProfile: BusinessProfile? = nil,
            created: Date? = nil,
            defaultReturnUrl: String? = nil,
            features: Features? = nil,
            isDefault: Bool? = nil,
            livemode: Bool? = nil,
            loginPage: LoginPage? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            updated: Date? = nil
        ) {
            self.id = id
            self.object = object
            self.active = active
            self._application = Expandable(id: application)
            self.businessProfile = businessProfile
            self.created = created
            self.defaultReturnUrl = defaultReturnUrl
            self.features = features
            self.isDefault = isDefault
            self.livemode = livemode
            self.loginPage = loginPage
            self.metadata = metadata
            self.name = name
            self.updated = updated
        }

        public struct BusinessProfile: Codable, Hashable, Sendable {
            /// The messaging shown to customers in the portal.
            public var headline: String?
            /// A link to the business’s publicly available privacy policy.
            public var privacyPolicyUrl: String?
            /// A link to the business’s publicly available terms of service.
            public var termsOfServiceUrl: String?

            public init(
                headline: String? = nil,
                privacyPolicyUrl: String? = nil,
                termsOfServiceUrl: String? = nil
            ) {
                self.headline = headline
                self.privacyPolicyUrl = privacyPolicyUrl
                self.termsOfServiceUrl = termsOfServiceUrl
            }
        }

        public struct Features: Codable, Hashable, Sendable {
            public var customerUpdate: CustomerUpdate?
            public var invoiceHistory: InvoiceHistory?
            public var paymentMethodUpdate: PaymentMethodUpdate?
            public var subscriptionCancel: SubscriptionCancel?
            public var subscriptionPause: SubscriptionPause?
            public var subscriptionUpdate: SubscriptionUpdate?

            public init(
                customerUpdate: CustomerUpdate? = nil,
                invoiceHistory: InvoiceHistory? = nil,
                paymentMethodUpdate: PaymentMethodUpdate? = nil,
                subscriptionCancel: SubscriptionCancel? = nil,
                subscriptionPause: SubscriptionPause? = nil,
                subscriptionUpdate: SubscriptionUpdate? = nil
            ) {
                self.customerUpdate = customerUpdate
                self.invoiceHistory = invoiceHistory
                self.paymentMethodUpdate = paymentMethodUpdate
                self.subscriptionCancel = subscriptionCancel
                self.subscriptionPause = subscriptionPause
                self.subscriptionUpdate = subscriptionUpdate
            }

            public struct CustomerUpdate: Codable, Hashable, Sendable {
                /// The types of customer updates that are supported.
                public var allowedUpdates: [AllowedUpdates]?
                /// Whether the feature is enabled.
                public var enabled: Bool?

                public init(
                    allowedUpdates: [AllowedUpdates]? = nil,
                    enabled: Bool? = nil
                ) {
                    self.allowedUpdates = allowedUpdates
                    self.enabled = enabled
                }

                public enum AllowedUpdates: String, Codable, Hashable, Sendable {
                    case address
                    case email
                    case name
                    case phone
                    case shipping
                    case taxId = "tax_id"
                }
            }

            public struct InvoiceHistory: Codable, Hashable, Sendable {
                /// Whether the feature is enabled.
                public var enabled: Bool?

                public init(
                    enabled: Bool? = nil
                ) {
                    self.enabled = enabled
                }
            }

            public struct PaymentMethodUpdate: Codable, Hashable, Sendable {
                /// Whether the feature is enabled.
                public var enabled: Bool?
                /// The Payment Method Configuration to use for this portal session.
                public var paymentMethodConfiguration: String?

                public init(
                    enabled: Bool? = nil,
                    paymentMethodConfiguration: String? = nil
                ) {
                    self.enabled = enabled
                    self.paymentMethodConfiguration = paymentMethodConfiguration
                }
            }

            public struct SubscriptionCancel: Codable, Hashable, Sendable {
                public var cancellationReason: CancellationReason?
                /// Whether the feature is enabled.
                public var enabled: Bool?
                /// Whether to cancel subscriptions immediately or at the end of the billing period.
                public var mode: Mode?
                /// Whether to create prorations when canceling subscriptions.
                public var prorationBehavior: ProrationBehavior?

                public init(
                    cancellationReason: CancellationReason? = nil,
                    enabled: Bool? = nil,
                    mode: Mode? = nil,
                    prorationBehavior: ProrationBehavior? = nil
                ) {
                    self.cancellationReason = cancellationReason
                    self.enabled = enabled
                    self.mode = mode
                    self.prorationBehavior = prorationBehavior
                }

                /// Whether to cancel subscriptions immediately or at the end of the billing period.
                public enum Mode: String, Codable, Hashable, Sendable {
                    case atPeriodEnd = "at_period_end"
                    case immediately
                }

                /// Whether to create prorations when canceling subscriptions.
                public enum ProrationBehavior: String, Codable, Hashable, Sendable {
                    case alwaysInvoice = "always_invoice"
                    case createProrations = "create_prorations"
                    case none
                }

                public struct CancellationReason: Codable, Hashable, Sendable {
                    /// Whether the feature is enabled.
                    public var enabled: Bool?
                    /// The IDs of custom feedback options configured for this cancellation reason.
                    @ExpandableCollection<Stripe.Ref.BillingFeedbackOption> public var feedbackOptions: [String]?
                    /// Which cancellation reasons will be given as options to the customer.
                    public var options: [Options]?

                    public init(
                        enabled: Bool? = nil,
                        feedbackOptions: [String]? = nil,
                        options: [Options]? = nil
                    ) {
                        self.enabled = enabled
                        self._feedbackOptions = ExpandableCollection(ids: feedbackOptions)
                        self.options = options
                    }

                    public enum Options: String, Codable, Hashable, Sendable {
                        case customerService = "customer_service"
                        case lowQuality = "low_quality"
                        case missingFeatures = "missing_features"
                        case other
                        case switchedService = "switched_service"
                        case tooComplex = "too_complex"
                        case tooExpensive = "too_expensive"
                        case unused
                    }
                }
            }

            public struct SubscriptionPause: Codable, Hashable, Sendable {
                public var duration: Duration?
                /// Whether the feature is enabled.
                public var enabled: Bool?

                public init(
                    duration: Duration? = nil,
                    enabled: Bool? = nil
                ) {
                    self.duration = duration
                    self.enabled = enabled
                }

                public struct Duration: Codable, Hashable, Sendable {
                    /// The preset pause durations customers can choose from.
                    public var intervalOptions: [IntervalOptions]?
                    /// Whether subscriptions can be paused indefinitely or for a preset duration.
                    public var `type`: Type?

                    public init(
                        intervalOptions: [IntervalOptions]? = nil,
                        `type`: Type? = nil
                    ) {
                        self.intervalOptions = intervalOptions
                        self.`type` = `type`
                    }

                    /// Whether subscriptions can be paused indefinitely or for a preset duration.
                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case indefinite
                        case intervalOptions = "interval_options"
                    }

                    public struct IntervalOptions: Codable, Hashable, Sendable {
                        /// Specifies the pause duration unit.
                        public var interval: Interval?
                        /// The number of intervals in the pause duration.
                        public var intervalCount: Int?

                        public init(
                            interval: Interval? = nil,
                            intervalCount: Int? = nil
                        ) {
                            self.interval = interval
                            self.intervalCount = intervalCount
                        }

                        /// Specifies the pause duration unit.
                        public enum Interval: String, Codable, Hashable, Sendable {
                            case day
                            case month
                            case week
                            case year
                        }
                    }
                }
            }

            public struct SubscriptionUpdate: Codable, Hashable, Sendable {
                /// Determines the value to use for the billing cycle anchor on subscription updates.
                public var billingCycleAnchor: BillingCycleAnchor?
                /// The types of subscription updates that are supported for items listed in the `products` attribute.
                public var defaultAllowedUpdates: [DefaultAllowedUpdates]?
                /// Whether the feature is enabled.
                public var enabled: Bool?
                /// The list of up to 10 products that support subscription updates.
                public var products: [Products]?
                /// Determines how to handle prorations resulting from subscription updates.
                public var prorationBehavior: ProrationBehavior?
                public var scheduleAtPeriodEnd: ScheduleAtPeriodEnd?
                /// Determines how handle updates to trialing subscriptions.
                public var trialUpdateBehavior: TrialUpdateBehavior?

                public init(
                    billingCycleAnchor: BillingCycleAnchor? = nil,
                    defaultAllowedUpdates: [DefaultAllowedUpdates]? = nil,
                    enabled: Bool? = nil,
                    products: [Products]? = nil,
                    prorationBehavior: ProrationBehavior? = nil,
                    scheduleAtPeriodEnd: ScheduleAtPeriodEnd? = nil,
                    trialUpdateBehavior: TrialUpdateBehavior? = nil
                ) {
                    self.billingCycleAnchor = billingCycleAnchor
                    self.defaultAllowedUpdates = defaultAllowedUpdates
                    self.enabled = enabled
                    self.products = products
                    self.prorationBehavior = prorationBehavior
                    self.scheduleAtPeriodEnd = scheduleAtPeriodEnd
                    self.trialUpdateBehavior = trialUpdateBehavior
                }

                /// Determines the value to use for the billing cycle anchor on subscription updates.
                public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                    case now
                    case unchanged
                }

                public enum DefaultAllowedUpdates: String, Codable, Hashable, Sendable {
                    case price
                    case promotionCode = "promotion_code"
                    case quantity
                }

                /// Determines how to handle prorations resulting from subscription updates.
                public enum ProrationBehavior: String, Codable, Hashable, Sendable {
                    case alwaysInvoice = "always_invoice"
                    case createProrations = "create_prorations"
                    case none
                }

                /// Determines how handle updates to trialing subscriptions.
                public enum TrialUpdateBehavior: String, Codable, Hashable, Sendable {
                    case continueTrial = "continue_trial"
                    case endTrial = "end_trial"
                }

                public struct Products: Codable, Hashable, Sendable {
                    public var adjustableQuantity: AdjustableQuantity?
                    /// The list of price IDs which, when subscribed to, a subscription can be updated.
                    public var prices: [String]?
                    /// The product ID.
                    public var product: String?

                    public init(
                        adjustableQuantity: AdjustableQuantity? = nil,
                        prices: [String]? = nil,
                        product: String? = nil
                    ) {
                        self.adjustableQuantity = adjustableQuantity
                        self.prices = prices
                        self.product = product
                    }

                    public struct AdjustableQuantity: Codable, Hashable, Sendable {
                        /// If true, the quantity can be adjusted to any non-negative integer.
                        public var enabled: Bool?
                        /// The maximum quantity that can be set for the product.
                        public var maximum: Int?
                        /// The minimum quantity that can be set for the product.
                        public var minimum: Int?

                        public init(
                            enabled: Bool? = nil,
                            maximum: Int? = nil,
                            minimum: Int? = nil
                        ) {
                            self.enabled = enabled
                            self.maximum = maximum
                            self.minimum = minimum
                        }
                    }
                }

                public struct ScheduleAtPeriodEnd: Codable, Hashable, Sendable {
                    /// List of conditions.
                    public var conditions: [Conditions]?

                    public init(
                        conditions: [Conditions]? = nil
                    ) {
                        self.conditions = conditions
                    }

                    public struct Conditions: Codable, Hashable, Sendable {
                        /// The type of condition.
                        public var `type`: Type?

                        public init(
                            `type`: Type? = nil
                        ) {
                            self.`type` = `type`
                        }

                        /// The type of condition.
                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case decreasingItemAmount = "decreasing_item_amount"
                            case shorteningInterval = "shortening_interval"
                        }
                    }
                }
            }
        }

        public struct LoginPage: Codable, Hashable, Sendable {
            /// If `true`, a shareable `url` will be generated that will take your customers to a hosted login page for the customer.
            public var enabled: Bool?
            /// A shareable URL to the hosted portal login page.
            public var url: String?

            public init(
                enabled: Bool? = nil,
                url: String? = nil
            ) {
                self.enabled = enabled
                self.url = url
            }
        }
    }
}

extension Stripe.Ref.BillingPortalConfiguration: Stripe.ResourceReference {
    public typealias Model = Stripe.Billing.Customer.Portal.Configuration
}
