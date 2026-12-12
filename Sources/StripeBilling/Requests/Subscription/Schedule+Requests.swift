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
import StripeIssuing
import StripeModels
import StripeProducts

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Billing.Subscription.Schedule {
    public enum Cancel {}
    public enum Create {}
    public enum List {}
    public enum Release {}
    public enum Retrieve {}
    public enum Update {}
}

// POST /v1/subscription_schedules/{schedule}/cancel
extension Stripe.Billing.Subscription.Schedule.Cancel {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// If the subscription schedule is `active`, indicates if a final invoice will be generated that contains any.
        public var invoiceNow: Bool?
        /// If the subscription schedule is `active`, indicates if the cancellation should be prorated.
        public var prorate: Bool?

        public init(
            expand: [String]? = nil,
            invoiceNow: Bool? = nil,
            prorate: Bool? = nil
        ) {
            self.expand = expand
            self.invoiceNow = invoiceNow
            self.prorate = prorate
        }
    }

    public typealias Response = Stripe.Billing.Subscription.Schedule
}

// POST /v1/subscription_schedules
extension Stripe.Billing.Subscription.Schedule.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// Controls how prorations and invoices for subscriptions are calculated and orchestrated.
        public var billingMode: BillingMode?
        /// The identifier of the customer to create the subscription schedule for.
        public var customer: String?
        /// The identifier of the account to create the subscription schedule for.
        public var customerAccount: String?
        /// Object representing the subscription schedule's default settings.
        public var defaultSettings: DefaultSettings?
        /// Behavior of the subscription schedule and underlying subscription when it ends.
        public var endBehavior: EndBehavior?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Migrate an existing subscription to be managed by a subscription schedule.
        public var fromSubscription: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// Configures the subscription's pause behavior and, optionally, its resume behavior.
        public var pauseSchedules: [PauseSchedules]?
        /// List representing phases of the subscription schedule.
        public var phases: [Phases]?
        /// When the subscription schedule starts.
        public var startDate: StartDate?

        public init(
            billingMode: BillingMode? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            defaultSettings: DefaultSettings? = nil,
            endBehavior: EndBehavior? = nil,
            expand: [String]? = nil,
            fromSubscription: String? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            pauseSchedules: [PauseSchedules]? = nil,
            phases: [Phases]? = nil,
            startDate: StartDate? = nil
        ) {
            self.billingMode = billingMode
            self.customer = customer
            self.customerAccount = customerAccount
            self.defaultSettings = defaultSettings
            self.endBehavior = endBehavior
            self.expand = expand
            self.fromSubscription = fromSubscription
            self.metadata = metadata
            self.pauseSchedules = pauseSchedules
            self.phases = phases
            self.startDate = startDate
        }

        public enum EndBehavior: String, Codable, Hashable, Sendable {
            case cancel
            case none
            case release
            case renew
        }

        /// Controls how prorations and invoices for subscriptions are calculated and orchestrated.
        public struct BillingMode: Codable, Hashable, Sendable {
            /// Configure behavior for flexible billing mode.
            public var flexible: Flexible?
            /// Controls the calculation and orchestration of prorations and invoices for subscriptions.
            public var `type`: Type

            public init(
                flexible: Flexible? = nil,
                `type`: Type
            ) {
                self.flexible = flexible
                self.`type` = `type`
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case classic
                case flexible
            }

            /// Configure behavior for flexible billing mode.
            public struct Flexible: Codable, Hashable, Sendable {
                /// Controls how invoices and invoice items display proration amounts and discount amounts.
                public var prorationDiscounts: ProrationDiscounts?

                public init(
                    prorationDiscounts: ProrationDiscounts? = nil
                ) {
                    self.prorationDiscounts = prorationDiscounts
                }

                public enum ProrationDiscounts: String, Codable, Hashable, Sendable {
                    case included
                    case itemized
                }
            }
        }

        /// Object representing the subscription schedule's default settings.
        public struct DefaultSettings: Codable, Hashable, Sendable {
            /// A non-negative decimal between 0 and 100, with at most two decimal places.
            public var applicationFeePercent: Decimal?
            /// Default settings for automatic tax computation.
            public var automaticTax: AutomaticTax?
            /// Can be set to `phase_start` to set the anchor to the start of the phase or `automatic` to automatically change it if.
            public var billingCycleAnchor: BillingCycleAnchor?
            /// Define thresholds at which an invoice will be sent, and the subscription advanced to a new billing period.
            public var billingThresholds: Stripe.Clearable<BillingThresholds>?
            /// Either `charge_automatically`, or `send_invoice`.
            public var collectionMethod: CollectionMethod?
            /// ID of the default payment method for the subscription schedule.
            public var defaultPaymentMethod: String?
            /// Subscription description, meant to be displayable to the customer.
            public var description: String?
            /// All invoices will be billed using the specified settings.
            public var invoiceSettings: InvoiceSettings?
            /// The account on behalf of which to charge, for each of the associated subscription's invoices.
            public var onBehalfOf: String?
            /// The data with which to automatically create a Transfer for each of the associated subscription's invoices.
            public var transferData: Stripe.Clearable<TransferData>?

            public init(
                applicationFeePercent: Decimal? = nil,
                automaticTax: AutomaticTax? = nil,
                billingCycleAnchor: BillingCycleAnchor? = nil,
                billingThresholds: Stripe.Clearable<BillingThresholds>? = nil,
                collectionMethod: CollectionMethod? = nil,
                defaultPaymentMethod: String? = nil,
                description: String? = nil,
                invoiceSettings: InvoiceSettings? = nil,
                onBehalfOf: String? = nil,
                transferData: Stripe.Clearable<TransferData>? = nil
            ) {
                self.applicationFeePercent = applicationFeePercent
                self.automaticTax = automaticTax
                self.billingCycleAnchor = billingCycleAnchor
                self.billingThresholds = billingThresholds
                self.collectionMethod = collectionMethod
                self.defaultPaymentMethod = defaultPaymentMethod
                self.description = description
                self.invoiceSettings = invoiceSettings
                self.onBehalfOf = onBehalfOf
                self.transferData = transferData
            }

            public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                case automatic
                case phaseStart = "phase_start"
            }

            public enum CollectionMethod: String, Codable, Hashable, Sendable {
                case chargeAutomatically = "charge_automatically"
                case sendInvoice = "send_invoice"
            }

            /// Default settings for automatic tax computation.
            public struct AutomaticTax: Codable, Hashable, Sendable {
                /// Enabled automatic tax calculation which will automatically compute tax rates on all invoices generated by the.
                public var enabled: Bool
                /// The account that's liable for tax.
                public var liability: Liability?

                public init(
                    enabled: Bool,
                    liability: Liability? = nil
                ) {
                    self.enabled = enabled
                    self.liability = liability
                }

                /// The account that's liable for tax.
                public struct Liability: Codable, Hashable, Sendable {
                    /// The connected account being referenced when `type` is `account`.
                    public var account: String?
                    /// Type of the account referenced in the request.
                    public var `type`: Type

                    public init(
                        account: String? = nil,
                        `type`: Type
                    ) {
                        self.account = account
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case account
                        case `self`
                    }
                }
            }

            public struct BillingThresholds: Codable, Hashable, Sendable {
                /// Monetary threshold that triggers the subscription to advance to a new billing period.
                public var amountGte: Int?
                /// Indicates if the `billing_cycle_anchor` should be reset when a threshold is reached.
                public var resetBillingCycleAnchor: Bool?

                public init(
                    amountGte: Int? = nil,
                    resetBillingCycleAnchor: Bool? = nil
                ) {
                    self.amountGte = amountGte
                    self.resetBillingCycleAnchor = resetBillingCycleAnchor
                }
            }

            /// All invoices will be billed using the specified settings.
            public struct InvoiceSettings: Codable, Hashable, Sendable {
                /// The account tax IDs associated with the subscription schedule.
                public var accountTaxIds: Stripe.Clearable<[String]>?
                public var customFields: Stripe.Clearable<[CustomFields]>?
                /// Number of days within which a customer must pay invoices generated by this subscription schedule.
                public var daysUntilDue: Int?
                public var description: String?
                public var footer: String?
                /// The connected account that issues the invoice.
                public var issuer: Issuer?

                public init(
                    accountTaxIds: Stripe.Clearable<[String]>? = nil,
                    customFields: Stripe.Clearable<[CustomFields]>? = nil,
                    daysUntilDue: Int? = nil,
                    description: String? = nil,
                    footer: String? = nil,
                    issuer: Issuer? = nil
                ) {
                    self.accountTaxIds = accountTaxIds
                    self.customFields = customFields
                    self.daysUntilDue = daysUntilDue
                    self.description = description
                    self.footer = footer
                    self.issuer = issuer
                }

                public struct CustomFields: Codable, Hashable, Sendable {
                    /// The name of the custom field.
                    public var name: String
                    /// The value of the custom field.
                    public var value: String

                    public init(
                        name: String,
                        value: String
                    ) {
                        self.name = name
                        self.value = value
                    }
                }

                /// The connected account that issues the invoice.
                public struct Issuer: Codable, Hashable, Sendable {
                    /// The connected account being referenced when `type` is `account`.
                    public var account: String?
                    /// Type of the account referenced in the request.
                    public var `type`: Type

                    public init(
                        account: String? = nil,
                        `type`: Type
                    ) {
                        self.account = account
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case account
                        case `self`
                    }
                }
            }

            public struct TransferData: Codable, Hashable, Sendable {
                /// A non-negative decimal between 0 and 100, with at most two decimal places.
                public var amountPercent: Decimal?
                /// ID of an existing, connected Stripe account.
                public var destination: String

                public init(
                    amountPercent: Decimal? = nil,
                    destination: String
                ) {
                    self.amountPercent = amountPercent
                    self.destination = destination
                }
            }
        }

        public struct PauseSchedules: Codable, Hashable, Sendable {
            /// A unique identifier for this pause schedule entry.
            public var key: String?
            /// Configuration for when and how the subscription pauses.
            public var pause: Pause?
            /// Configuration for when and how the subscription resumes.
            public var resume: Resume?

            public init(
                key: String? = nil,
                pause: Pause? = nil,
                resume: Resume? = nil
            ) {
                self.key = key
                self.pause = pause
                self.resume = resume
            }

            /// Configuration for when and how the subscription pauses.
            public struct Pause: Codable, Hashable, Sendable {
                /// When to pause the subscription.
                public var pauseAt: PauseAt
                /// Settings controlling billing behavior during the pause.
                public var settings: Settings?

                public init(
                    pauseAt: PauseAt,
                    settings: Settings? = nil
                ) {
                    self.pauseAt = pauseAt
                    self.settings = settings
                }

                /// When to pause the subscription.
                public struct PauseAt: Codable, Hashable, Sendable {
                    /// The Unix timestamp at which to pause the subscription.
                    public var timestamp: Date?
                    /// When to pause the subscription.
                    public var `type`: Type

                    public init(
                        timestamp: Date? = nil,
                        `type`: Type
                    ) {
                        self.timestamp = timestamp
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case now
                        case timestamp
                    }
                }

                /// Settings controlling billing behavior during the pause.
                public struct Settings: Codable, Hashable, Sendable {
                    /// Controls what to bill for when pausing the subscription.
                    public var billFor: BillFor?
                    /// Determines whether to generate an invoice for outstanding amounts when pausing.
                    public var invoicingBehavior: InvoicingBehavior?
                    /// The pause type.
                    public var `type`: String?

                    public init(
                        billFor: BillFor? = nil,
                        invoicingBehavior: InvoicingBehavior? = nil,
                        `type`: String? = nil
                    ) {
                        self.billFor = billFor
                        self.invoicingBehavior = invoicingBehavior
                        self.`type` = `type`
                    }

                    public enum InvoicingBehavior: String, Codable, Hashable, Sendable {
                        case invoice
                        case pendingInvoiceItem = "pending_invoice_item"
                    }

                    /// Controls what to bill for when pausing the subscription.
                    public struct BillFor: Codable, Hashable, Sendable {
                        /// Controls whether to collect metered usage accrued up to the pause date.
                        public var outstandingUsageThrough: OutstandingUsageThrough?
                        /// Controls how unused time on subscription items is credited when pausing.
                        public var unusedTimeFrom: UnusedTimeFrom?

                        public init(
                            outstandingUsageThrough: OutstandingUsageThrough? = nil,
                            unusedTimeFrom: UnusedTimeFrom? = nil
                        ) {
                            self.outstandingUsageThrough = outstandingUsageThrough
                            self.unusedTimeFrom = unusedTimeFrom
                        }

                        /// Controls whether to collect metered usage accrued up to the pause date.
                        public struct OutstandingUsageThrough: Codable, Hashable, Sendable {
                            /// Determines whether to collect metered usage accrued up to the pause date.
                            public var `type`: Type?

                            public init(
                                `type`: Type? = nil
                            ) {
                                self.`type` = `type`
                            }

                            public enum `Type`: String, Codable, Hashable, Sendable {
                                case none
                                case pauseAt = "pause_at"
                            }
                        }

                        /// Controls how unused time on subscription items is credited when pausing.
                        public struct UnusedTimeFrom: Codable, Hashable, Sendable {
                            /// Determines which point in the billing period unused time is credited from.
                            public var `type`: Type?

                            public init(
                                `type`: Type? = nil
                            ) {
                                self.`type` = `type`
                            }

                            public enum `Type`: String, Codable, Hashable, Sendable {
                                case itemCurrentPeriodStart = "item_current_period_start"
                                case none
                                case pauseAt = "pause_at"
                            }
                        }
                    }
                }
            }

            /// Configuration for when and how the subscription resumes.
            public struct Resume: Codable, Hashable, Sendable {
                /// When to resume the subscription.
                public var resumeAt: ResumeAt
                /// Settings controlling how the subscription resumes.
                public var settings: Settings?

                public init(
                    resumeAt: ResumeAt,
                    settings: Settings? = nil
                ) {
                    self.resumeAt = resumeAt
                    self.settings = settings
                }

                /// When to resume the subscription.
                public struct ResumeAt: Codable, Hashable, Sendable {
                    /// The duration after which to resume the subscription.
                    public var duration: Duration?
                    /// The Unix timestamp at which to resume the subscription.
                    public var timestamp: Date?
                    /// When to resume the subscription.
                    public var `type`: Type

                    public init(
                        duration: Duration? = nil,
                        timestamp: Date? = nil,
                        `type`: Type
                    ) {
                        self.duration = duration
                        self.timestamp = timestamp
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case duration
                        case now
                        case timestamp
                    }

                    /// The duration after which to resume the subscription.
                    public struct Duration: Codable, Hashable, Sendable {
                        /// The time unit for the resume duration.
                        public var interval: Interval
                        /// The number of intervals after which the subscription resumes.
                        public var intervalCount: Int?

                        public init(
                            interval: Interval,
                            intervalCount: Int? = nil
                        ) {
                            self.interval = interval
                            self.intervalCount = intervalCount
                        }

                        public enum Interval: String, Codable, Hashable, Sendable {
                            case day
                            case month
                            case week
                            case year
                        }
                    }
                }

                /// Settings controlling how the subscription resumes.
                public struct Settings: Codable, Hashable, Sendable {
                    /// Controls the billing cycle anchor when the subscription resumes.
                    public var billingCycleAnchor: BillingCycleAnchor?
                    /// Controls whether Stripe attempts payment on the resumption invoice and how payment affects the subscription's status.
                    public var paymentBehavior: PaymentBehavior?
                    /// Determines how to handle prorations when the subscription resumes.
                    public var prorationBehavior: ProrationBehavior?

                    public init(
                        billingCycleAnchor: BillingCycleAnchor? = nil,
                        paymentBehavior: PaymentBehavior? = nil,
                        prorationBehavior: ProrationBehavior? = nil
                    ) {
                        self.billingCycleAnchor = billingCycleAnchor
                        self.paymentBehavior = paymentBehavior
                        self.prorationBehavior = prorationBehavior
                    }

                    public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                        case resumeAt = "resume_at"
                        case unchanged
                    }

                    public enum PaymentBehavior: String, Codable, Hashable, Sendable {
                        case resumeOnPaymentAttempt = "resume_on_payment_attempt"
                        case resumeOnPaymentSuccess = "resume_on_payment_success"
                    }

                    public enum ProrationBehavior: String, Codable, Hashable, Sendable {
                        case alwaysInvoice = "always_invoice"
                        case createProrations = "create_prorations"
                        case none
                    }
                }
            }
        }

        public struct Phases: Codable, Hashable, Sendable {
            /// A list of prices and quantities that will generate invoice items appended to the next invoice for this phase.
            public var addInvoiceItems: [AddInvoiceItems]?
            /// A non-negative decimal between 0 and 100, with at most two decimal places.
            public var applicationFeePercent: Decimal?
            /// Automatic tax settings for this phase.
            public var automaticTax: AutomaticTax?
            /// Can be set to `phase_start` to set the anchor to the start of the phase or `automatic` to automatically change it if.
            public var billingCycleAnchor: BillingCycleAnchor?
            /// Define thresholds at which an invoice will be sent, and the subscription advanced to a new billing period.
            public var billingThresholds: Stripe.Clearable<BillingThresholds>?
            /// Either `charge_automatically`, or `send_invoice`.
            public var collectionMethod: CollectionMethod?
            /// Three-letter ISO currency code, in lowercase.
            public var currency: Stripe.Currency?
            /// ID of the default payment method for the subscription schedule.
            public var defaultPaymentMethod: String?
            /// A list of Tax Rate ids.
            public var defaultTaxRates: Stripe.Clearable<[String]>?
            /// Subscription description, meant to be displayable to the customer.
            public var description: String?
            /// The coupons to redeem into discounts for the schedule phase.
            public var discounts: Stripe.Clearable<[Discounts]>?
            /// The number of intervals the phase should last.
            public var duration: Duration?
            /// The date at which this phase of the subscription schedule ends.
            public var endDate: Date?
            /// All invoices will be billed using the specified settings.
            public var invoiceSettings: InvoiceSettings?
            /// List of configuration items, each with an attached price, to apply during this phase of the subscription schedule.
            public var items: [Items]
            /// Set of key-value pairs that you can attach to a phase.
            public var metadata: [String: String]?
            /// The account on behalf of which to charge, for each of the associated subscription's invoices.
            public var onBehalfOf: String?
            /// Controls whether the subscription schedule should create prorations when transitioning to this phase if there is a.
            public var prorationBehavior: ProrationBehavior?
            /// The data with which to automatically create a Transfer for each of the associated subscription's invoices.
            public var transferData: TransferData?
            /// If set to true the entire phase is counted as a trial and the customer will not be charged for any fees.
            public var trial: Bool?
            /// Sets the phase to trialing from the start date to this date.
            public var trialEnd: Date?

            public init(
                addInvoiceItems: [AddInvoiceItems]? = nil,
                applicationFeePercent: Decimal? = nil,
                automaticTax: AutomaticTax? = nil,
                billingCycleAnchor: BillingCycleAnchor? = nil,
                billingThresholds: Stripe.Clearable<BillingThresholds>? = nil,
                collectionMethod: CollectionMethod? = nil,
                currency: Stripe.Currency? = nil,
                defaultPaymentMethod: String? = nil,
                defaultTaxRates: Stripe.Clearable<[String]>? = nil,
                description: String? = nil,
                discounts: Stripe.Clearable<[Discounts]>? = nil,
                duration: Duration? = nil,
                endDate: Date? = nil,
                invoiceSettings: InvoiceSettings? = nil,
                items: [Items],
                metadata: [String: String]? = nil,
                onBehalfOf: String? = nil,
                prorationBehavior: ProrationBehavior? = nil,
                transferData: TransferData? = nil,
                trial: Bool? = nil,
                trialEnd: Date? = nil
            ) {
                self.addInvoiceItems = addInvoiceItems
                self.applicationFeePercent = applicationFeePercent
                self.automaticTax = automaticTax
                self.billingCycleAnchor = billingCycleAnchor
                self.billingThresholds = billingThresholds
                self.collectionMethod = collectionMethod
                self.currency = currency
                self.defaultPaymentMethod = defaultPaymentMethod
                self.defaultTaxRates = defaultTaxRates
                self.description = description
                self.discounts = discounts
                self.duration = duration
                self.endDate = endDate
                self.invoiceSettings = invoiceSettings
                self.items = items
                self.metadata = metadata
                self.onBehalfOf = onBehalfOf
                self.prorationBehavior = prorationBehavior
                self.transferData = transferData
                self.trial = trial
                self.trialEnd = trialEnd
            }

            public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                case automatic
                case phaseStart = "phase_start"
            }

            public enum CollectionMethod: String, Codable, Hashable, Sendable {
                case chargeAutomatically = "charge_automatically"
                case sendInvoice = "send_invoice"
            }

            public enum ProrationBehavior: String, Codable, Hashable, Sendable {
                case alwaysInvoice = "always_invoice"
                case createProrations = "create_prorations"
                case none
            }

            public struct AddInvoiceItems: Codable, Hashable, Sendable {
                /// Controls whether discounts apply to this invoice item.
                public var discountable: Bool?
                /// The coupons to redeem into discounts for the item.
                public var discounts: [Discounts]?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: [String: String]?
                /// The period associated with this invoice item.
                public var period: Period?
                /// The ID of the price object.
                public var price: String?
                /// Data used to generate a new Price object inline.
                public var priceData: PriceData?
                /// Quantity for this item.
                public var quantity: Int?
                /// The tax rates which apply to the item.
                public var taxRates: Stripe.Clearable<[String]>?

                public init(
                    discountable: Bool? = nil,
                    discounts: [Discounts]? = nil,
                    metadata: [String: String]? = nil,
                    period: Period? = nil,
                    price: String? = nil,
                    priceData: PriceData? = nil,
                    quantity: Int? = nil,
                    taxRates: Stripe.Clearable<[String]>? = nil
                ) {
                    self.discountable = discountable
                    self.discounts = discounts
                    self.metadata = metadata
                    self.period = period
                    self.price = price
                    self.priceData = priceData
                    self.quantity = quantity
                    self.taxRates = taxRates
                }

                public struct Discounts: Codable, Hashable, Sendable {
                    /// ID of the coupon to create a new discount for.
                    public var coupon: String?
                    /// ID of an existing discount on the object (or one of its ancestors) to reuse.
                    public var discount: String?
                    /// ID of the promotion code to create a new discount for.
                    public var promotionCode: String?

                    public init(
                        coupon: String? = nil,
                        discount: String? = nil,
                        promotionCode: String? = nil
                    ) {
                        self.coupon = coupon
                        self.discount = discount
                        self.promotionCode = promotionCode
                    }
                }

                /// The period associated with this invoice item.
                public struct Period: Codable, Hashable, Sendable {
                    /// End of the invoice item period.
                    public var end: End
                    /// Start of the invoice item period.
                    public var start: Start

                    public init(
                        end: End,
                        start: Start
                    ) {
                        self.end = end
                        self.start = start
                    }

                    /// End of the invoice item period.
                    public struct End: Codable, Hashable, Sendable {
                        /// A precise Unix timestamp for the end of the invoice item period.
                        public var timestamp: Date?
                        /// Select how to calculate the end of the invoice item period.
                        public var `type`: Type

                        public init(
                            timestamp: Date? = nil,
                            `type`: Type
                        ) {
                            self.timestamp = timestamp
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case minItemPeriodEnd = "min_item_period_end"
                            case phaseEnd = "phase_end"
                            case timestamp
                        }
                    }

                    /// Start of the invoice item period.
                    public struct Start: Codable, Hashable, Sendable {
                        /// A precise Unix timestamp for the start of the invoice item period.
                        public var timestamp: Date?
                        /// Select how to calculate the start of the invoice item period.
                        public var `type`: Type

                        public init(
                            timestamp: Date? = nil,
                            `type`: Type
                        ) {
                            self.timestamp = timestamp
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case maxItemPeriodStart = "max_item_period_start"
                            case phaseStart = "phase_start"
                            case timestamp
                        }
                    }
                }

                /// Data used to generate a new Price object inline.
                public struct PriceData: Codable, Hashable, Sendable {
                    /// Three-letter ISO currency code, in lowercase.
                    public var currency: Stripe.Currency
                    /// The ID of the Product that this Price will belong to.
                    public var product: String
                    /// Only required if a default tax behavior) was not provided in the Stripe Tax settings.
                    public var taxBehavior: TaxBehavior?
                    /// A positive integer in cents (or local equivalent) (or 0 for a free price) representing how much to charge or a.
                    public var unitAmount: Int?
                    /// Same as `unit_amount`, but accepts a decimal value in cents (or local equivalent) with at most 12 decimal places.
                    public var unitAmountDecimal: String?

                    public init(
                        currency: Stripe.Currency,
                        product: String,
                        taxBehavior: TaxBehavior? = nil,
                        unitAmount: Int? = nil,
                        unitAmountDecimal: String? = nil
                    ) {
                        self.currency = currency
                        self.product = product
                        self.taxBehavior = taxBehavior
                        self.unitAmount = unitAmount
                        self.unitAmountDecimal = unitAmountDecimal
                    }

                    public enum TaxBehavior: String, Codable, Hashable, Sendable {
                        case exclusive
                        case inclusive
                        case unspecified
                    }
                }
            }

            /// Automatic tax settings for this phase.
            public struct AutomaticTax: Codable, Hashable, Sendable {
                /// Enabled automatic tax calculation which will automatically compute tax rates on all invoices generated by the.
                public var enabled: Bool
                /// The account that's liable for tax.
                public var liability: Liability?

                public init(
                    enabled: Bool,
                    liability: Liability? = nil
                ) {
                    self.enabled = enabled
                    self.liability = liability
                }

                /// The account that's liable for tax.
                public struct Liability: Codable, Hashable, Sendable {
                    /// The connected account being referenced when `type` is `account`.
                    public var account: String?
                    /// Type of the account referenced in the request.
                    public var `type`: Type

                    public init(
                        account: String? = nil,
                        `type`: Type
                    ) {
                        self.account = account
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case account
                        case `self`
                    }
                }
            }

            public struct BillingThresholds: Codable, Hashable, Sendable {
                /// Monetary threshold that triggers the subscription to advance to a new billing period.
                public var amountGte: Int?
                /// Indicates if the `billing_cycle_anchor` should be reset when a threshold is reached.
                public var resetBillingCycleAnchor: Bool?

                public init(
                    amountGte: Int? = nil,
                    resetBillingCycleAnchor: Bool? = nil
                ) {
                    self.amountGte = amountGte
                    self.resetBillingCycleAnchor = resetBillingCycleAnchor
                }
            }

            public struct Discounts: Codable, Hashable, Sendable {
                /// ID of the coupon to create a new discount for.
                public var coupon: String?
                /// ID of an existing discount on the object (or one of its ancestors) to reuse.
                public var discount: String?
                /// ID of the promotion code to create a new discount for.
                public var promotionCode: String?

                public init(
                    coupon: String? = nil,
                    discount: String? = nil,
                    promotionCode: String? = nil
                ) {
                    self.coupon = coupon
                    self.discount = discount
                    self.promotionCode = promotionCode
                }
            }

            /// The number of intervals the phase should last.
            public struct Duration: Codable, Hashable, Sendable {
                /// Specifies phase duration.
                public var interval: Interval
                /// The multiplier applied to the interval.
                public var intervalCount: Int?

                public init(
                    interval: Interval,
                    intervalCount: Int? = nil
                ) {
                    self.interval = interval
                    self.intervalCount = intervalCount
                }

                public enum Interval: String, Codable, Hashable, Sendable {
                    case day
                    case month
                    case week
                    case year
                }
            }

            /// All invoices will be billed using the specified settings.
            public struct InvoiceSettings: Codable, Hashable, Sendable {
                /// The account tax IDs associated with this phase of the subscription schedule.
                public var accountTaxIds: Stripe.Clearable<[String]>?
                /// A list of up to 4 custom fields to be displayed on the invoice.
                public var customFields: Stripe.Clearable<[CustomFields]>?
                /// Number of days within which a customer must pay invoices generated by this subscription schedule.
                public var daysUntilDue: Int?
                /// An arbitrary string attached to the object.
                public var description: String?
                /// Footer to be displayed on the invoice.
                public var footer: String?
                /// The connected account that issues the invoice.
                public var issuer: Issuer?

                public init(
                    accountTaxIds: Stripe.Clearable<[String]>? = nil,
                    customFields: Stripe.Clearable<[CustomFields]>? = nil,
                    daysUntilDue: Int? = nil,
                    description: String? = nil,
                    footer: String? = nil,
                    issuer: Issuer? = nil
                ) {
                    self.accountTaxIds = accountTaxIds
                    self.customFields = customFields
                    self.daysUntilDue = daysUntilDue
                    self.description = description
                    self.footer = footer
                    self.issuer = issuer
                }

                public struct CustomFields: Codable, Hashable, Sendable {
                    /// The name of the custom field.
                    public var name: String
                    /// The value of the custom field.
                    public var value: String

                    public init(
                        name: String,
                        value: String
                    ) {
                        self.name = name
                        self.value = value
                    }
                }

                /// The connected account that issues the invoice.
                public struct Issuer: Codable, Hashable, Sendable {
                    /// The connected account being referenced when `type` is `account`.
                    public var account: String?
                    /// Type of the account referenced in the request.
                    public var `type`: Type

                    public init(
                        account: String? = nil,
                        `type`: Type
                    ) {
                        self.account = account
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case account
                        case `self`
                    }
                }
            }

            public struct Items: Codable, Hashable, Sendable {
                /// Define thresholds at which an invoice will be sent, and the subscription advanced to a new billing period.
                public var billingThresholds: Stripe.Clearable<BillingThresholds>?
                /// The coupons to redeem into discounts for the subscription item.
                public var discounts: Stripe.Clearable<[Discounts]>?
                /// Set of key-value pairs that you can attach to a configuration item.
                public var metadata: [String: String]?
                /// The plan ID to subscribe to.
                public var plan: String?
                /// The ID of the price object.
                public var price: String?
                /// Data used to generate a new Price object inline.
                public var priceData: PriceData?
                /// Quantity for the given price.
                public var quantity: Int?
                /// A list of Tax Rate ids.
                public var taxRates: Stripe.Clearable<[String]>?

                public init(
                    billingThresholds: Stripe.Clearable<BillingThresholds>? = nil,
                    discounts: Stripe.Clearable<[Discounts]>? = nil,
                    metadata: [String: String]? = nil,
                    plan: String? = nil,
                    price: String? = nil,
                    priceData: PriceData? = nil,
                    quantity: Int? = nil,
                    taxRates: Stripe.Clearable<[String]>? = nil
                ) {
                    self.billingThresholds = billingThresholds
                    self.discounts = discounts
                    self.metadata = metadata
                    self.plan = plan
                    self.price = price
                    self.priceData = priceData
                    self.quantity = quantity
                    self.taxRates = taxRates
                }

                public struct BillingThresholds: Codable, Hashable, Sendable {
                    /// Number of units that meets the billing threshold to advance the subscription to a new billing period (e.g., it takes.
                    public var usageGte: Int

                    public init(
                        usageGte: Int
                    ) {
                        self.usageGte = usageGte
                    }
                }

                public struct Discounts: Codable, Hashable, Sendable {
                    /// ID of the coupon to create a new discount for.
                    public var coupon: String?
                    /// ID of an existing discount on the object (or one of its ancestors) to reuse.
                    public var discount: String?
                    /// ID of the promotion code to create a new discount for.
                    public var promotionCode: String?

                    public init(
                        coupon: String? = nil,
                        discount: String? = nil,
                        promotionCode: String? = nil
                    ) {
                        self.coupon = coupon
                        self.discount = discount
                        self.promotionCode = promotionCode
                    }
                }

                /// Data used to generate a new Price object inline.
                public struct PriceData: Codable, Hashable, Sendable {
                    /// Three-letter ISO currency code, in lowercase.
                    public var currency: Stripe.Currency
                    /// The ID of the Product that this Price will belong to.
                    public var product: String
                    /// The recurring components of a price such as `interval` and `interval_count`.
                    public var recurring: Recurring
                    /// Only required if a default tax behavior) was not provided in the Stripe Tax settings.
                    public var taxBehavior: TaxBehavior?
                    /// A positive integer in cents (or local equivalent) (or 0 for a free price) representing how much to charge.
                    public var unitAmount: Int?
                    /// Same as `unit_amount`, but accepts a decimal value in cents (or local equivalent) with at most 12 decimal places.
                    public var unitAmountDecimal: String?

                    public init(
                        currency: Stripe.Currency,
                        product: String,
                        recurring: Recurring,
                        taxBehavior: TaxBehavior? = nil,
                        unitAmount: Int? = nil,
                        unitAmountDecimal: String? = nil
                    ) {
                        self.currency = currency
                        self.product = product
                        self.recurring = recurring
                        self.taxBehavior = taxBehavior
                        self.unitAmount = unitAmount
                        self.unitAmountDecimal = unitAmountDecimal
                    }

                    public enum TaxBehavior: String, Codable, Hashable, Sendable {
                        case exclusive
                        case inclusive
                        case unspecified
                    }

                    /// The recurring components of a price such as `interval` and `interval_count`.
                    public struct Recurring: Codable, Hashable, Sendable {
                        /// Specifies billing frequency.
                        public var interval: Interval
                        /// The number of intervals between subscription billings.
                        public var intervalCount: Int?

                        public init(
                            interval: Interval,
                            intervalCount: Int? = nil
                        ) {
                            self.interval = interval
                            self.intervalCount = intervalCount
                        }

                        public enum Interval: String, Codable, Hashable, Sendable {
                            case day
                            case month
                            case week
                            case year
                        }
                    }
                }
            }

            /// The data with which to automatically create a Transfer for each of the associated subscription's invoices.
            public struct TransferData: Codable, Hashable, Sendable {
                /// A non-negative decimal between 0 and 100, with at most two decimal places.
                public var amountPercent: Decimal?
                /// ID of an existing, connected Stripe account.
                public var destination: String

                public init(
                    amountPercent: Decimal? = nil,
                    destination: String
                ) {
                    self.amountPercent = amountPercent
                    self.destination = destination
                }
            }
        }

        /// When the subscription schedule starts.
        public enum StartDate: Codable, Hashable, Sendable {
            case value(Date)
            case now

            public init(from decoder: any Decoder) throws {
                let container = try decoder.singleValueContainer()
                if let value = try? container.decode(Date.self) {
                    self = .value(value)
                    return
                }
                switch try container.decode(String.self) {
                case "now": self = .now
                case let other: throw DecodingError.dataCorruptedError(in: container, debugDescription: "unknown keyword \(other)")
                }
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                switch self {
                case .value(let value): try container.encode(value)
                case .now: try container.encode("now")
                }
            }
        }
    }

    public typealias Response = Stripe.Billing.Subscription.Schedule
}

// GET /v1/subscription_schedules
extension Stripe.Billing.Subscription.Schedule.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Only return subscription schedules that were created canceled the given date interval.
        public var canceledAt: Stripe.RangeQuery?
        /// Only return subscription schedules that completed during the given date interval.
        public var completedAt: Stripe.RangeQuery?
        /// Only return subscription schedules that were created during the given date interval.
        public var created: Stripe.RangeQuery?
        /// Only return subscription schedules for the given customer.
        public var customer: String?
        /// Only return subscription schedules for the given account.
        public var customerAccount: String?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// Only return subscription schedules that were released during the given date interval.
        public var releasedAt: Stripe.RangeQuery?
        /// Only return subscription schedules that have not started yet.
        public var scheduled: Bool?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            canceledAt: Stripe.RangeQuery? = nil,
            completedAt: Stripe.RangeQuery? = nil,
            created: Stripe.RangeQuery? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            releasedAt: Stripe.RangeQuery? = nil,
            scheduled: Bool? = nil,
            startingAfter: String? = nil
        ) {
            self.canceledAt = canceledAt
            self.completedAt = completedAt
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.releasedAt = releasedAt
            self.scheduled = scheduled
            self.startingAfter = startingAfter
        }
    }

    public typealias Response = Stripe.Page<Stripe.Billing.Subscription.Schedule>
}

// POST /v1/subscription_schedules/{schedule}/release
extension Stripe.Billing.Subscription.Schedule.Release {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Keep any cancellation on the subscription that the schedule has set.
        public var preserveCancelDate: Bool?

        public init(
            expand: [String]? = nil,
            preserveCancelDate: Bool? = nil
        ) {
            self.expand = expand
            self.preserveCancelDate = preserveCancelDate
        }
    }

    public typealias Response = Stripe.Billing.Subscription.Schedule
}

// GET /v1/subscription_schedules/{schedule}
extension Stripe.Billing.Subscription.Schedule.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Billing.Subscription.Schedule
}

// POST /v1/subscription_schedules/{schedule}
extension Stripe.Billing.Subscription.Schedule.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// Object representing the subscription schedule's default settings.
        public var defaultSettings: DefaultSettings?
        /// Behavior of the subscription schedule and underlying subscription when it ends.
        public var endBehavior: EndBehavior?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// The subscription's pause behavior and optional resume behavior.
        public var pauseSchedules: Stripe.Clearable<[PauseSchedules]>?
        /// List representing phases of the subscription schedule.
        public var phases: [Phases]?
        /// If the update changes the billing configuration (item price, quantity, etc.
        public var prorationBehavior: ProrationBehavior?

        public init(
            defaultSettings: DefaultSettings? = nil,
            endBehavior: EndBehavior? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            pauseSchedules: Stripe.Clearable<[PauseSchedules]>? = nil,
            phases: [Phases]? = nil,
            prorationBehavior: ProrationBehavior? = nil
        ) {
            self.defaultSettings = defaultSettings
            self.endBehavior = endBehavior
            self.expand = expand
            self.metadata = metadata
            self.pauseSchedules = pauseSchedules
            self.phases = phases
            self.prorationBehavior = prorationBehavior
        }

        public enum EndBehavior: String, Codable, Hashable, Sendable {
            case cancel
            case none
            case release
            case renew
        }

        public enum ProrationBehavior: String, Codable, Hashable, Sendable {
            case alwaysInvoice = "always_invoice"
            case createProrations = "create_prorations"
            case none
        }

        /// Object representing the subscription schedule's default settings.
        public struct DefaultSettings: Codable, Hashable, Sendable {
            /// A non-negative decimal between 0 and 100, with at most two decimal places.
            public var applicationFeePercent: Decimal?
            /// Default settings for automatic tax computation.
            public var automaticTax: AutomaticTax?
            /// Can be set to `phase_start` to set the anchor to the start of the phase or `automatic` to automatically change it if.
            public var billingCycleAnchor: BillingCycleAnchor?
            /// Define thresholds at which an invoice will be sent, and the subscription advanced to a new billing period.
            public var billingThresholds: Stripe.Clearable<BillingThresholds>?
            /// Either `charge_automatically`, or `send_invoice`.
            public var collectionMethod: CollectionMethod?
            /// ID of the default payment method for the subscription schedule.
            public var defaultPaymentMethod: String?
            /// Subscription description, meant to be displayable to the customer.
            public var description: String?
            /// All invoices will be billed using the specified settings.
            public var invoiceSettings: InvoiceSettings?
            /// The account on behalf of which to charge, for each of the associated subscription's invoices.
            public var onBehalfOf: String?
            /// The data with which to automatically create a Transfer for each of the associated subscription's invoices.
            public var transferData: Stripe.Clearable<TransferData>?

            public init(
                applicationFeePercent: Decimal? = nil,
                automaticTax: AutomaticTax? = nil,
                billingCycleAnchor: BillingCycleAnchor? = nil,
                billingThresholds: Stripe.Clearable<BillingThresholds>? = nil,
                collectionMethod: CollectionMethod? = nil,
                defaultPaymentMethod: String? = nil,
                description: String? = nil,
                invoiceSettings: InvoiceSettings? = nil,
                onBehalfOf: String? = nil,
                transferData: Stripe.Clearable<TransferData>? = nil
            ) {
                self.applicationFeePercent = applicationFeePercent
                self.automaticTax = automaticTax
                self.billingCycleAnchor = billingCycleAnchor
                self.billingThresholds = billingThresholds
                self.collectionMethod = collectionMethod
                self.defaultPaymentMethod = defaultPaymentMethod
                self.description = description
                self.invoiceSettings = invoiceSettings
                self.onBehalfOf = onBehalfOf
                self.transferData = transferData
            }

            public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                case automatic
                case phaseStart = "phase_start"
            }

            public enum CollectionMethod: String, Codable, Hashable, Sendable {
                case chargeAutomatically = "charge_automatically"
                case sendInvoice = "send_invoice"
            }

            /// Default settings for automatic tax computation.
            public struct AutomaticTax: Codable, Hashable, Sendable {
                /// Enabled automatic tax calculation which will automatically compute tax rates on all invoices generated by the.
                public var enabled: Bool
                /// The account that's liable for tax.
                public var liability: Liability?

                public init(
                    enabled: Bool,
                    liability: Liability? = nil
                ) {
                    self.enabled = enabled
                    self.liability = liability
                }

                /// The account that's liable for tax.
                public struct Liability: Codable, Hashable, Sendable {
                    /// The connected account being referenced when `type` is `account`.
                    public var account: String?
                    /// Type of the account referenced in the request.
                    public var `type`: Type

                    public init(
                        account: String? = nil,
                        `type`: Type
                    ) {
                        self.account = account
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case account
                        case `self`
                    }
                }
            }

            public struct BillingThresholds: Codable, Hashable, Sendable {
                /// Monetary threshold that triggers the subscription to advance to a new billing period.
                public var amountGte: Int?
                /// Indicates if the `billing_cycle_anchor` should be reset when a threshold is reached.
                public var resetBillingCycleAnchor: Bool?

                public init(
                    amountGte: Int? = nil,
                    resetBillingCycleAnchor: Bool? = nil
                ) {
                    self.amountGte = amountGte
                    self.resetBillingCycleAnchor = resetBillingCycleAnchor
                }
            }

            /// All invoices will be billed using the specified settings.
            public struct InvoiceSettings: Codable, Hashable, Sendable {
                /// The account tax IDs associated with the subscription schedule.
                public var accountTaxIds: Stripe.Clearable<[String]>?
                public var customFields: Stripe.Clearable<[CustomFields]>?
                /// Number of days within which a customer must pay invoices generated by this subscription schedule.
                public var daysUntilDue: Int?
                public var description: String?
                public var footer: String?
                /// The connected account that issues the invoice.
                public var issuer: Issuer?

                public init(
                    accountTaxIds: Stripe.Clearable<[String]>? = nil,
                    customFields: Stripe.Clearable<[CustomFields]>? = nil,
                    daysUntilDue: Int? = nil,
                    description: String? = nil,
                    footer: String? = nil,
                    issuer: Issuer? = nil
                ) {
                    self.accountTaxIds = accountTaxIds
                    self.customFields = customFields
                    self.daysUntilDue = daysUntilDue
                    self.description = description
                    self.footer = footer
                    self.issuer = issuer
                }

                public struct CustomFields: Codable, Hashable, Sendable {
                    /// The name of the custom field.
                    public var name: String
                    /// The value of the custom field.
                    public var value: String

                    public init(
                        name: String,
                        value: String
                    ) {
                        self.name = name
                        self.value = value
                    }
                }

                /// The connected account that issues the invoice.
                public struct Issuer: Codable, Hashable, Sendable {
                    /// The connected account being referenced when `type` is `account`.
                    public var account: String?
                    /// Type of the account referenced in the request.
                    public var `type`: Type

                    public init(
                        account: String? = nil,
                        `type`: Type
                    ) {
                        self.account = account
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case account
                        case `self`
                    }
                }
            }

            public struct TransferData: Codable, Hashable, Sendable {
                /// A non-negative decimal between 0 and 100, with at most two decimal places.
                public var amountPercent: Decimal?
                /// ID of an existing, connected Stripe account.
                public var destination: String

                public init(
                    amountPercent: Decimal? = nil,
                    destination: String
                ) {
                    self.amountPercent = amountPercent
                    self.destination = destination
                }
            }
        }

        public struct PauseSchedules: Codable, Hashable, Sendable {
            /// A unique identifier for this pause schedule entry.
            public var key: String?
            /// Configuration for when and how the subscription pauses.
            public var pause: Pause?
            /// Configuration for when and how the subscription resumes.
            public var resume: Stripe.Clearable<Resume>?

            public init(
                key: String? = nil,
                pause: Pause? = nil,
                resume: Stripe.Clearable<Resume>? = nil
            ) {
                self.key = key
                self.pause = pause
                self.resume = resume
            }

            /// Configuration for when and how the subscription pauses.
            public struct Pause: Codable, Hashable, Sendable {
                /// When to pause the subscription.
                public var pauseAt: PauseAt?
                /// Settings controlling billing behavior during the pause.
                public var settings: Settings?

                public init(
                    pauseAt: PauseAt? = nil,
                    settings: Settings? = nil
                ) {
                    self.pauseAt = pauseAt
                    self.settings = settings
                }

                /// When to pause the subscription.
                public struct PauseAt: Codable, Hashable, Sendable {
                    /// The Unix timestamp at which to pause the subscription.
                    public var timestamp: Date?
                    /// When to pause the subscription.
                    public var `type`: Type

                    public init(
                        timestamp: Date? = nil,
                        `type`: Type
                    ) {
                        self.timestamp = timestamp
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case now
                        case timestamp
                    }
                }

                /// Settings controlling billing behavior during the pause.
                public struct Settings: Codable, Hashable, Sendable {
                    /// Controls what to bill for when pausing the subscription.
                    public var billFor: BillFor?
                    /// Determines whether to generate an invoice for outstanding amounts when pausing.
                    public var invoicingBehavior: InvoicingBehavior?
                    /// The pause type.
                    public var `type`: String?

                    public init(
                        billFor: BillFor? = nil,
                        invoicingBehavior: InvoicingBehavior? = nil,
                        `type`: String? = nil
                    ) {
                        self.billFor = billFor
                        self.invoicingBehavior = invoicingBehavior
                        self.`type` = `type`
                    }

                    public enum InvoicingBehavior: String, Codable, Hashable, Sendable {
                        case invoice
                        case pendingInvoiceItem = "pending_invoice_item"
                    }

                    /// Controls what to bill for when pausing the subscription.
                    public struct BillFor: Codable, Hashable, Sendable {
                        /// Controls whether to collect metered usage accrued up to the pause date.
                        public var outstandingUsageThrough: OutstandingUsageThrough?
                        /// Controls how unused time on subscription items is credited when pausing.
                        public var unusedTimeFrom: UnusedTimeFrom?

                        public init(
                            outstandingUsageThrough: OutstandingUsageThrough? = nil,
                            unusedTimeFrom: UnusedTimeFrom? = nil
                        ) {
                            self.outstandingUsageThrough = outstandingUsageThrough
                            self.unusedTimeFrom = unusedTimeFrom
                        }

                        /// Controls whether to collect metered usage accrued up to the pause date.
                        public struct OutstandingUsageThrough: Codable, Hashable, Sendable {
                            /// Determines whether to collect metered usage accrued up to the pause date.
                            public var `type`: Type?

                            public init(
                                `type`: Type? = nil
                            ) {
                                self.`type` = `type`
                            }

                            public enum `Type`: String, Codable, Hashable, Sendable {
                                case none
                                case pauseAt = "pause_at"
                            }
                        }

                        /// Controls how unused time on subscription items is credited when pausing.
                        public struct UnusedTimeFrom: Codable, Hashable, Sendable {
                            /// Determines which point in the billing period unused time is credited from.
                            public var `type`: Type?

                            public init(
                                `type`: Type? = nil
                            ) {
                                self.`type` = `type`
                            }

                            public enum `Type`: String, Codable, Hashable, Sendable {
                                case itemCurrentPeriodStart = "item_current_period_start"
                                case none
                                case pauseAt = "pause_at"
                            }
                        }
                    }
                }
            }

            public struct Resume: Codable, Hashable, Sendable {
                /// When to resume the subscription.
                public var resumeAt: ResumeAt?
                /// Settings controlling how the subscription resumes.
                public var settings: Settings?

                public init(
                    resumeAt: ResumeAt? = nil,
                    settings: Settings? = nil
                ) {
                    self.resumeAt = resumeAt
                    self.settings = settings
                }

                /// When to resume the subscription.
                public struct ResumeAt: Codable, Hashable, Sendable {
                    /// The duration after which to resume the subscription.
                    public var duration: Duration?
                    /// The Unix timestamp at which to resume the subscription.
                    public var timestamp: Date?
                    /// When to resume the subscription.
                    public var `type`: Type

                    public init(
                        duration: Duration? = nil,
                        timestamp: Date? = nil,
                        `type`: Type
                    ) {
                        self.duration = duration
                        self.timestamp = timestamp
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case duration
                        case now
                        case timestamp
                    }

                    /// The duration after which to resume the subscription.
                    public struct Duration: Codable, Hashable, Sendable {
                        /// The time unit for the resume duration.
                        public var interval: Interval
                        /// The number of intervals after which the subscription resumes.
                        public var intervalCount: Int?

                        public init(
                            interval: Interval,
                            intervalCount: Int? = nil
                        ) {
                            self.interval = interval
                            self.intervalCount = intervalCount
                        }

                        public enum Interval: String, Codable, Hashable, Sendable {
                            case day
                            case month
                            case week
                            case year
                        }
                    }
                }

                /// Settings controlling how the subscription resumes.
                public struct Settings: Codable, Hashable, Sendable {
                    /// Controls the billing cycle anchor when the subscription resumes.
                    public var billingCycleAnchor: BillingCycleAnchor?
                    /// Controls whether Stripe attempts payment on the resumption invoice and how payment affects the subscription's status.
                    public var paymentBehavior: PaymentBehavior?
                    /// Determines how to handle prorations when the subscription resumes.
                    public var prorationBehavior: ProrationBehavior?

                    public init(
                        billingCycleAnchor: BillingCycleAnchor? = nil,
                        paymentBehavior: PaymentBehavior? = nil,
                        prorationBehavior: ProrationBehavior? = nil
                    ) {
                        self.billingCycleAnchor = billingCycleAnchor
                        self.paymentBehavior = paymentBehavior
                        self.prorationBehavior = prorationBehavior
                    }

                    public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                        case resumeAt = "resume_at"
                        case unchanged
                    }

                    public enum PaymentBehavior: String, Codable, Hashable, Sendable {
                        case resumeOnPaymentAttempt = "resume_on_payment_attempt"
                        case resumeOnPaymentSuccess = "resume_on_payment_success"
                    }

                    public enum ProrationBehavior: String, Codable, Hashable, Sendable {
                        case alwaysInvoice = "always_invoice"
                        case createProrations = "create_prorations"
                        case none
                    }
                }
            }
        }

        public struct Phases: Codable, Hashable, Sendable {
            /// A list of prices and quantities that will generate invoice items appended to the next invoice for this phase.
            public var addInvoiceItems: [AddInvoiceItems]?
            /// A non-negative decimal between 0 and 100, with at most two decimal places.
            public var applicationFeePercent: Decimal?
            /// Automatic tax settings for this phase.
            public var automaticTax: AutomaticTax?
            /// Can be set to `phase_start` to set the anchor to the start of the phase or `automatic` to automatically change it if.
            public var billingCycleAnchor: BillingCycleAnchor?
            /// Define thresholds at which an invoice will be sent, and the subscription advanced to a new billing period.
            public var billingThresholds: Stripe.Clearable<BillingThresholds>?
            /// Either `charge_automatically`, or `send_invoice`.
            public var collectionMethod: CollectionMethod?
            /// Three-letter ISO currency code, in lowercase.
            public var currency: Stripe.Currency?
            /// ID of the default payment method for the subscription schedule.
            public var defaultPaymentMethod: String?
            /// A list of Tax Rate ids.
            public var defaultTaxRates: Stripe.Clearable<[String]>?
            /// Subscription description, meant to be displayable to the customer.
            public var description: String?
            /// The coupons to redeem into discounts for the schedule phase.
            public var discounts: Stripe.Clearable<[Discounts]>?
            /// The number of intervals the phase should last.
            public var duration: Duration?
            /// The date at which this phase of the subscription schedule ends.
            public var endDate: EndDate?
            /// All invoices will be billed using the specified settings.
            public var invoiceSettings: InvoiceSettings?
            /// List of configuration items, each with an attached price, to apply during this phase of the subscription schedule.
            public var items: [Items]
            /// Set of key-value pairs that you can attach to a phase.
            public var metadata: [String: String]?
            /// The account on behalf of which to charge, for each of the associated subscription's invoices.
            public var onBehalfOf: String?
            /// Controls whether the subscription schedule should create prorations when transitioning to this phase if there is a.
            public var prorationBehavior: ProrationBehavior?
            /// The date at which this phase of the subscription schedule starts or `now`.
            public var startDate: StartDate?
            /// The data with which to automatically create a Transfer for each of the associated subscription's invoices.
            public var transferData: TransferData?
            /// If set to true the entire phase is counted as a trial and the customer will not be charged for any fees.
            public var trial: Bool?
            /// Sets the phase to trialing from the start date to this date.
            public var trialEnd: TrialEnd?

            public init(
                addInvoiceItems: [AddInvoiceItems]? = nil,
                applicationFeePercent: Decimal? = nil,
                automaticTax: AutomaticTax? = nil,
                billingCycleAnchor: BillingCycleAnchor? = nil,
                billingThresholds: Stripe.Clearable<BillingThresholds>? = nil,
                collectionMethod: CollectionMethod? = nil,
                currency: Stripe.Currency? = nil,
                defaultPaymentMethod: String? = nil,
                defaultTaxRates: Stripe.Clearable<[String]>? = nil,
                description: String? = nil,
                discounts: Stripe.Clearable<[Discounts]>? = nil,
                duration: Duration? = nil,
                endDate: EndDate? = nil,
                invoiceSettings: InvoiceSettings? = nil,
                items: [Items],
                metadata: [String: String]? = nil,
                onBehalfOf: String? = nil,
                prorationBehavior: ProrationBehavior? = nil,
                startDate: StartDate? = nil,
                transferData: TransferData? = nil,
                trial: Bool? = nil,
                trialEnd: TrialEnd? = nil
            ) {
                self.addInvoiceItems = addInvoiceItems
                self.applicationFeePercent = applicationFeePercent
                self.automaticTax = automaticTax
                self.billingCycleAnchor = billingCycleAnchor
                self.billingThresholds = billingThresholds
                self.collectionMethod = collectionMethod
                self.currency = currency
                self.defaultPaymentMethod = defaultPaymentMethod
                self.defaultTaxRates = defaultTaxRates
                self.description = description
                self.discounts = discounts
                self.duration = duration
                self.endDate = endDate
                self.invoiceSettings = invoiceSettings
                self.items = items
                self.metadata = metadata
                self.onBehalfOf = onBehalfOf
                self.prorationBehavior = prorationBehavior
                self.startDate = startDate
                self.transferData = transferData
                self.trial = trial
                self.trialEnd = trialEnd
            }

            public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                case automatic
                case phaseStart = "phase_start"
            }

            public enum CollectionMethod: String, Codable, Hashable, Sendable {
                case chargeAutomatically = "charge_automatically"
                case sendInvoice = "send_invoice"
            }

            public enum ProrationBehavior: String, Codable, Hashable, Sendable {
                case alwaysInvoice = "always_invoice"
                case createProrations = "create_prorations"
                case none
            }

            public struct AddInvoiceItems: Codable, Hashable, Sendable {
                /// Controls whether discounts apply to this invoice item.
                public var discountable: Bool?
                /// The coupons to redeem into discounts for the item.
                public var discounts: [Discounts]?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: [String: String]?
                /// The period associated with this invoice item.
                public var period: Period?
                /// The ID of the price object.
                public var price: String?
                /// Data used to generate a new Price object inline.
                public var priceData: PriceData?
                /// Quantity for this item.
                public var quantity: Int?
                /// The tax rates which apply to the item.
                public var taxRates: Stripe.Clearable<[String]>?

                public init(
                    discountable: Bool? = nil,
                    discounts: [Discounts]? = nil,
                    metadata: [String: String]? = nil,
                    period: Period? = nil,
                    price: String? = nil,
                    priceData: PriceData? = nil,
                    quantity: Int? = nil,
                    taxRates: Stripe.Clearable<[String]>? = nil
                ) {
                    self.discountable = discountable
                    self.discounts = discounts
                    self.metadata = metadata
                    self.period = period
                    self.price = price
                    self.priceData = priceData
                    self.quantity = quantity
                    self.taxRates = taxRates
                }

                public struct Discounts: Codable, Hashable, Sendable {
                    /// ID of the coupon to create a new discount for.
                    public var coupon: String?
                    /// ID of an existing discount on the object (or one of its ancestors) to reuse.
                    public var discount: String?
                    /// ID of the promotion code to create a new discount for.
                    public var promotionCode: String?

                    public init(
                        coupon: String? = nil,
                        discount: String? = nil,
                        promotionCode: String? = nil
                    ) {
                        self.coupon = coupon
                        self.discount = discount
                        self.promotionCode = promotionCode
                    }
                }

                /// The period associated with this invoice item.
                public struct Period: Codable, Hashable, Sendable {
                    /// End of the invoice item period.
                    public var end: End
                    /// Start of the invoice item period.
                    public var start: Start

                    public init(
                        end: End,
                        start: Start
                    ) {
                        self.end = end
                        self.start = start
                    }

                    /// End of the invoice item period.
                    public struct End: Codable, Hashable, Sendable {
                        /// A precise Unix timestamp for the end of the invoice item period.
                        public var timestamp: Date?
                        /// Select how to calculate the end of the invoice item period.
                        public var `type`: Type

                        public init(
                            timestamp: Date? = nil,
                            `type`: Type
                        ) {
                            self.timestamp = timestamp
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case minItemPeriodEnd = "min_item_period_end"
                            case phaseEnd = "phase_end"
                            case timestamp
                        }
                    }

                    /// Start of the invoice item period.
                    public struct Start: Codable, Hashable, Sendable {
                        /// A precise Unix timestamp for the start of the invoice item period.
                        public var timestamp: Date?
                        /// Select how to calculate the start of the invoice item period.
                        public var `type`: Type

                        public init(
                            timestamp: Date? = nil,
                            `type`: Type
                        ) {
                            self.timestamp = timestamp
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case maxItemPeriodStart = "max_item_period_start"
                            case phaseStart = "phase_start"
                            case timestamp
                        }
                    }
                }

                /// Data used to generate a new Price object inline.
                public struct PriceData: Codable, Hashable, Sendable {
                    /// Three-letter ISO currency code, in lowercase.
                    public var currency: Stripe.Currency
                    /// The ID of the Product that this Price will belong to.
                    public var product: String
                    /// Only required if a default tax behavior) was not provided in the Stripe Tax settings.
                    public var taxBehavior: TaxBehavior?
                    /// A positive integer in cents (or local equivalent) (or 0 for a free price) representing how much to charge or a.
                    public var unitAmount: Int?
                    /// Same as `unit_amount`, but accepts a decimal value in cents (or local equivalent) with at most 12 decimal places.
                    public var unitAmountDecimal: String?

                    public init(
                        currency: Stripe.Currency,
                        product: String,
                        taxBehavior: TaxBehavior? = nil,
                        unitAmount: Int? = nil,
                        unitAmountDecimal: String? = nil
                    ) {
                        self.currency = currency
                        self.product = product
                        self.taxBehavior = taxBehavior
                        self.unitAmount = unitAmount
                        self.unitAmountDecimal = unitAmountDecimal
                    }

                    public enum TaxBehavior: String, Codable, Hashable, Sendable {
                        case exclusive
                        case inclusive
                        case unspecified
                    }
                }
            }

            /// Automatic tax settings for this phase.
            public struct AutomaticTax: Codable, Hashable, Sendable {
                /// Enabled automatic tax calculation which will automatically compute tax rates on all invoices generated by the.
                public var enabled: Bool
                /// The account that's liable for tax.
                public var liability: Liability?

                public init(
                    enabled: Bool,
                    liability: Liability? = nil
                ) {
                    self.enabled = enabled
                    self.liability = liability
                }

                /// The account that's liable for tax.
                public struct Liability: Codable, Hashable, Sendable {
                    /// The connected account being referenced when `type` is `account`.
                    public var account: String?
                    /// Type of the account referenced in the request.
                    public var `type`: Type

                    public init(
                        account: String? = nil,
                        `type`: Type
                    ) {
                        self.account = account
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case account
                        case `self`
                    }
                }
            }

            public struct BillingThresholds: Codable, Hashable, Sendable {
                /// Monetary threshold that triggers the subscription to advance to a new billing period.
                public var amountGte: Int?
                /// Indicates if the `billing_cycle_anchor` should be reset when a threshold is reached.
                public var resetBillingCycleAnchor: Bool?

                public init(
                    amountGte: Int? = nil,
                    resetBillingCycleAnchor: Bool? = nil
                ) {
                    self.amountGte = amountGte
                    self.resetBillingCycleAnchor = resetBillingCycleAnchor
                }
            }

            public struct Discounts: Codable, Hashable, Sendable {
                /// ID of the coupon to create a new discount for.
                public var coupon: String?
                /// ID of an existing discount on the object (or one of its ancestors) to reuse.
                public var discount: String?
                /// ID of the promotion code to create a new discount for.
                public var promotionCode: String?

                public init(
                    coupon: String? = nil,
                    discount: String? = nil,
                    promotionCode: String? = nil
                ) {
                    self.coupon = coupon
                    self.discount = discount
                    self.promotionCode = promotionCode
                }
            }

            /// The number of intervals the phase should last.
            public struct Duration: Codable, Hashable, Sendable {
                /// Specifies phase duration.
                public var interval: Interval
                /// The multiplier applied to the interval.
                public var intervalCount: Int?

                public init(
                    interval: Interval,
                    intervalCount: Int? = nil
                ) {
                    self.interval = interval
                    self.intervalCount = intervalCount
                }

                public enum Interval: String, Codable, Hashable, Sendable {
                    case day
                    case month
                    case week
                    case year
                }
            }

            /// The date at which this phase of the subscription schedule ends.
            public enum EndDate: Codable, Hashable, Sendable {
                case value(Date)
                case now

                public init(from decoder: any Decoder) throws {
                    let container = try decoder.singleValueContainer()
                    if let value = try? container.decode(Date.self) {
                        self = .value(value)
                        return
                    }
                    switch try container.decode(String.self) {
                    case "now": self = .now
                    case let other: throw DecodingError.dataCorruptedError(in: container, debugDescription: "unknown keyword \(other)")
                    }
                }

                public func encode(to encoder: any Encoder) throws {
                    var container = encoder.singleValueContainer()
                    switch self {
                    case .value(let value): try container.encode(value)
                    case .now: try container.encode("now")
                    }
                }
            }

            /// All invoices will be billed using the specified settings.
            public struct InvoiceSettings: Codable, Hashable, Sendable {
                /// The account tax IDs associated with this phase of the subscription schedule.
                public var accountTaxIds: Stripe.Clearable<[String]>?
                /// A list of up to 4 custom fields to be displayed on the invoice.
                public var customFields: Stripe.Clearable<[CustomFields]>?
                /// Number of days within which a customer must pay invoices generated by this subscription schedule.
                public var daysUntilDue: Int?
                /// An arbitrary string attached to the object.
                public var description: String?
                /// Footer to be displayed on the invoice.
                public var footer: String?
                /// The connected account that issues the invoice.
                public var issuer: Issuer?

                public init(
                    accountTaxIds: Stripe.Clearable<[String]>? = nil,
                    customFields: Stripe.Clearable<[CustomFields]>? = nil,
                    daysUntilDue: Int? = nil,
                    description: String? = nil,
                    footer: String? = nil,
                    issuer: Issuer? = nil
                ) {
                    self.accountTaxIds = accountTaxIds
                    self.customFields = customFields
                    self.daysUntilDue = daysUntilDue
                    self.description = description
                    self.footer = footer
                    self.issuer = issuer
                }

                public struct CustomFields: Codable, Hashable, Sendable {
                    /// The name of the custom field.
                    public var name: String
                    /// The value of the custom field.
                    public var value: String

                    public init(
                        name: String,
                        value: String
                    ) {
                        self.name = name
                        self.value = value
                    }
                }

                /// The connected account that issues the invoice.
                public struct Issuer: Codable, Hashable, Sendable {
                    /// The connected account being referenced when `type` is `account`.
                    public var account: String?
                    /// Type of the account referenced in the request.
                    public var `type`: Type

                    public init(
                        account: String? = nil,
                        `type`: Type
                    ) {
                        self.account = account
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case account
                        case `self`
                    }
                }
            }

            public struct Items: Codable, Hashable, Sendable {
                /// Define thresholds at which an invoice will be sent, and the subscription advanced to a new billing period.
                public var billingThresholds: Stripe.Clearable<BillingThresholds>?
                /// The coupons to redeem into discounts for the subscription item.
                public var discounts: Stripe.Clearable<[Discounts]>?
                /// Set of key-value pairs that you can attach to a configuration item.
                public var metadata: [String: String]?
                /// The plan ID to subscribe to.
                public var plan: String?
                /// The ID of the price object.
                public var price: String?
                /// Data used to generate a new Price object inline.
                public var priceData: PriceData?
                /// Quantity for the given price.
                public var quantity: Int?
                /// A list of Tax Rate ids.
                public var taxRates: Stripe.Clearable<[String]>?

                public init(
                    billingThresholds: Stripe.Clearable<BillingThresholds>? = nil,
                    discounts: Stripe.Clearable<[Discounts]>? = nil,
                    metadata: [String: String]? = nil,
                    plan: String? = nil,
                    price: String? = nil,
                    priceData: PriceData? = nil,
                    quantity: Int? = nil,
                    taxRates: Stripe.Clearable<[String]>? = nil
                ) {
                    self.billingThresholds = billingThresholds
                    self.discounts = discounts
                    self.metadata = metadata
                    self.plan = plan
                    self.price = price
                    self.priceData = priceData
                    self.quantity = quantity
                    self.taxRates = taxRates
                }

                public struct BillingThresholds: Codable, Hashable, Sendable {
                    /// Number of units that meets the billing threshold to advance the subscription to a new billing period (e.g., it takes.
                    public var usageGte: Int

                    public init(
                        usageGte: Int
                    ) {
                        self.usageGte = usageGte
                    }
                }

                public struct Discounts: Codable, Hashable, Sendable {
                    /// ID of the coupon to create a new discount for.
                    public var coupon: String?
                    /// ID of an existing discount on the object (or one of its ancestors) to reuse.
                    public var discount: String?
                    /// ID of the promotion code to create a new discount for.
                    public var promotionCode: String?

                    public init(
                        coupon: String? = nil,
                        discount: String? = nil,
                        promotionCode: String? = nil
                    ) {
                        self.coupon = coupon
                        self.discount = discount
                        self.promotionCode = promotionCode
                    }
                }

                /// Data used to generate a new Price object inline.
                public struct PriceData: Codable, Hashable, Sendable {
                    /// Three-letter ISO currency code, in lowercase.
                    public var currency: Stripe.Currency
                    /// The ID of the Product that this Price will belong to.
                    public var product: String
                    /// The recurring components of a price such as `interval` and `interval_count`.
                    public var recurring: Recurring
                    /// Only required if a default tax behavior) was not provided in the Stripe Tax settings.
                    public var taxBehavior: TaxBehavior?
                    /// A positive integer in cents (or local equivalent) (or 0 for a free price) representing how much to charge.
                    public var unitAmount: Int?
                    /// Same as `unit_amount`, but accepts a decimal value in cents (or local equivalent) with at most 12 decimal places.
                    public var unitAmountDecimal: String?

                    public init(
                        currency: Stripe.Currency,
                        product: String,
                        recurring: Recurring,
                        taxBehavior: TaxBehavior? = nil,
                        unitAmount: Int? = nil,
                        unitAmountDecimal: String? = nil
                    ) {
                        self.currency = currency
                        self.product = product
                        self.recurring = recurring
                        self.taxBehavior = taxBehavior
                        self.unitAmount = unitAmount
                        self.unitAmountDecimal = unitAmountDecimal
                    }

                    public enum TaxBehavior: String, Codable, Hashable, Sendable {
                        case exclusive
                        case inclusive
                        case unspecified
                    }

                    /// The recurring components of a price such as `interval` and `interval_count`.
                    public struct Recurring: Codable, Hashable, Sendable {
                        /// Specifies billing frequency.
                        public var interval: Interval
                        /// The number of intervals between subscription billings.
                        public var intervalCount: Int?

                        public init(
                            interval: Interval,
                            intervalCount: Int? = nil
                        ) {
                            self.interval = interval
                            self.intervalCount = intervalCount
                        }

                        public enum Interval: String, Codable, Hashable, Sendable {
                            case day
                            case month
                            case week
                            case year
                        }
                    }
                }
            }

            /// The date at which this phase of the subscription schedule starts or `now`.
            public enum StartDate: Codable, Hashable, Sendable {
                case value(Date)
                case now

                public init(from decoder: any Decoder) throws {
                    let container = try decoder.singleValueContainer()
                    if let value = try? container.decode(Date.self) {
                        self = .value(value)
                        return
                    }
                    switch try container.decode(String.self) {
                    case "now": self = .now
                    case let other: throw DecodingError.dataCorruptedError(in: container, debugDescription: "unknown keyword \(other)")
                    }
                }

                public func encode(to encoder: any Encoder) throws {
                    var container = encoder.singleValueContainer()
                    switch self {
                    case .value(let value): try container.encode(value)
                    case .now: try container.encode("now")
                    }
                }
            }

            /// The data with which to automatically create a Transfer for each of the associated subscription's invoices.
            public struct TransferData: Codable, Hashable, Sendable {
                /// A non-negative decimal between 0 and 100, with at most two decimal places.
                public var amountPercent: Decimal?
                /// ID of an existing, connected Stripe account.
                public var destination: String

                public init(
                    amountPercent: Decimal? = nil,
                    destination: String
                ) {
                    self.amountPercent = amountPercent
                    self.destination = destination
                }
            }

            /// Sets the phase to trialing from the start date to this date.
            public enum TrialEnd: Codable, Hashable, Sendable {
                case value(Date)
                case now

                public init(from decoder: any Decoder) throws {
                    let container = try decoder.singleValueContainer()
                    if let value = try? container.decode(Date.self) {
                        self = .value(value)
                        return
                    }
                    switch try container.decode(String.self) {
                    case "now": self = .now
                    case let other: throw DecodingError.dataCorruptedError(in: container, debugDescription: "unknown keyword \(other)")
                    }
                }

                public func encode(to encoder: any Encoder) throws {
                    var container = encoder.singleValueContainer()
                    switch self {
                    case .value(let value): try container.encode(value)
                    case .now: try container.encode("now")
                    }
                }
            }
        }
    }

    public typealias Response = Stripe.Billing.Subscription.Schedule
}
