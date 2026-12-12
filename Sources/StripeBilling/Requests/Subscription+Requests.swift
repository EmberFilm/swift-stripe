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

extension Stripe.Billing.Subscription {
    public enum Cancel {}
    public enum Create {}
    public enum DeleteDiscount {}
    public enum List {}
    public enum Migrate {}
    public enum Pause {}
    public enum Resume {}
    public enum Retrieve {}
    public enum Search {}
    public enum Update {}
}

// DELETE /v1/subscriptions/{subscription_exposed_id}
extension Stripe.Billing.Subscription.Cancel {
    public struct Request: Codable, Hashable, Sendable {
        /// Details about why this subscription was cancelled.
        public var cancellationDetails: CancellationDetails?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Will generate a final invoice that invoices for any un-invoiced metered usage and new/pending proration invoice items.
        public var invoiceNow: Bool?
        /// Will generate a proration invoice item that credits remaining unused time until the subscription period end.
        public var prorate: Bool?

        public init(
            cancellationDetails: CancellationDetails? = nil,
            expand: [String]? = nil,
            invoiceNow: Bool? = nil,
            prorate: Bool? = nil
        ) {
            self.cancellationDetails = cancellationDetails
            self.expand = expand
            self.invoiceNow = invoiceNow
            self.prorate = prorate
        }

        /// Details about why this subscription was cancelled.
        public struct CancellationDetails: Codable, Hashable, Sendable {
            /// Additional comments about why the user canceled the subscription, if the subscription was canceled explicitly by the.
            public var comment: String?
            /// The customer submitted reason for why they canceled, if the subscription was canceled explicitly by the user.
            public var feedback: Feedback?
            /// Customized feedback options that provide deeper insight into why the subscription was canceled, if the subscription.
            public var feedbackOption: String?

            public init(
                comment: String? = nil,
                feedback: Feedback? = nil,
                feedbackOption: String? = nil
            ) {
                self.comment = comment
                self.feedback = feedback
                self.feedbackOption = feedbackOption
            }

            public enum Feedback: String, Codable, Hashable, Sendable {
                case value = ""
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

    public typealias Response = Stripe.Billing.Subscription
}

// POST /v1/subscriptions
extension Stripe.Billing.Subscription.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// A list of prices and quantities that will generate invoice items appended to the next invoice for this subscription.
        public var addInvoiceItems: [AddInvoiceItems]?
        /// A non-negative decimal between 0 and 100, with at most two decimal places.
        public var applicationFeePercent: Stripe.Clearable<Decimal>?
        /// Automatic tax settings for this subscription.
        public var automaticTax: AutomaticTax?
        /// A past timestamp to backdate the subscription's start date to.
        public var backdateStartDate: Date?
        /// A future timestamp in UTC format to anchor the subscription's billing cycle.
        public var billingCycleAnchor: Date?
        /// Mutually exclusive with billing_cycle_anchor and only valid with monthly and yearly price intervals.
        public var billingCycleAnchorConfig: BillingCycleAnchorConfig?
        /// Controls how prorations and invoices for subscriptions are calculated and orchestrated.
        public var billingMode: BillingMode?
        /// An array of billing schedules, which allow you to bill customers in advance for multiple service periods.
        public var billingSchedules: [BillingSchedules]?
        /// Define thresholds at which an invoice will be sent, and the subscription advanced to a new billing period.
        public var billingThresholds: Stripe.Clearable<BillingThresholds>?
        /// A timestamp at which the subscription should cancel.
        public var cancelAt: CancelAt?
        /// Indicate whether this subscription should cancel at the end of the current period (`current_period_end`).
        public var cancelAtPeriodEnd: Bool?
        /// Either `charge_automatically`, or `send_invoice`.
        public var collectionMethod: CollectionMethod?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// The identifier of the customer to subscribe.
        public var customer: String?
        /// The identifier of the account representing the customer to subscribe.
        public var customerAccount: String?
        /// Number of days a customer has to pay invoices generated by this subscription.
        public var daysUntilDue: Int?
        /// ID of the default payment method for the subscription.
        public var defaultPaymentMethod: String?
        /// ID of the default payment source for the subscription.
        public var defaultSource: String?
        /// The tax rates that will apply to any subscription item that does not have `tax_rates` set.
        public var defaultTaxRates: Stripe.Clearable<[String]>?
        /// The subscription's description, meant to be displayable to the customer.
        public var description: String?
        /// The coupons to redeem into discounts for the subscription.
        public var discounts: Stripe.Clearable<[Discounts]>?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// All invoices will be billed using the specified settings.
        public var invoiceSettings: InvoiceSettings?
        /// A list of up to 20 subscription items, each with an attached price.
        public var items: [Items]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// Indicates if a customer is on or off-session while an invoice payment is attempted.
        public var offSession: Bool?
        /// The account on behalf of which to charge, for each of the subscription's invoices.
        public var onBehalfOf: String?
        /// Controls how Stripe handles the first invoice when payment is required and `collection_method=charge_automatically`.
        public var paymentBehavior: PaymentBehavior?
        /// Payment settings to pass to invoices created by the subscription.
        public var paymentSettings: PaymentSettings?
        /// Specifies an interval for how often to bill for any pending invoice items.
        public var pendingInvoiceItemInterval: Stripe.Clearable<PendingInvoiceItemInterval>?
        /// Determines how to handle prorations resulting from the `billing_cycle_anchor`.
        public var prorationBehavior: ProrationBehavior?
        /// If specified, the funds from the subscription's invoices will be transferred to the destination and the ID of the.
        public var transferData: TransferData?
        /// Unix timestamp representing the end of the trial period the customer will get before being charged for the first time.
        public var trialEnd: TrialEnd?
        /// Indicates if a plan's `trial_period_days` should be applied to the subscription.
        public var trialFromPlan: Bool?
        /// Integer representing the number of trial period days before the customer is charged for the first time.
        public var trialPeriodDays: Int?
        /// Settings related to subscription trials.
        public var trialSettings: TrialSettings?

        public init(
            addInvoiceItems: [AddInvoiceItems]? = nil,
            applicationFeePercent: Stripe.Clearable<Decimal>? = nil,
            automaticTax: AutomaticTax? = nil,
            backdateStartDate: Date? = nil,
            billingCycleAnchor: Date? = nil,
            billingCycleAnchorConfig: BillingCycleAnchorConfig? = nil,
            billingMode: BillingMode? = nil,
            billingSchedules: [BillingSchedules]? = nil,
            billingThresholds: Stripe.Clearable<BillingThresholds>? = nil,
            cancelAt: CancelAt? = nil,
            cancelAtPeriodEnd: Bool? = nil,
            collectionMethod: CollectionMethod? = nil,
            currency: Stripe.Currency? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            daysUntilDue: Int? = nil,
            defaultPaymentMethod: String? = nil,
            defaultSource: String? = nil,
            defaultTaxRates: Stripe.Clearable<[String]>? = nil,
            description: String? = nil,
            discounts: Stripe.Clearable<[Discounts]>? = nil,
            expand: [String]? = nil,
            invoiceSettings: InvoiceSettings? = nil,
            items: [Items]? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            offSession: Bool? = nil,
            onBehalfOf: String? = nil,
            paymentBehavior: PaymentBehavior? = nil,
            paymentSettings: PaymentSettings? = nil,
            pendingInvoiceItemInterval: Stripe.Clearable<PendingInvoiceItemInterval>? = nil,
            prorationBehavior: ProrationBehavior? = nil,
            transferData: TransferData? = nil,
            trialEnd: TrialEnd? = nil,
            trialFromPlan: Bool? = nil,
            trialPeriodDays: Int? = nil,
            trialSettings: TrialSettings? = nil
        ) {
            self.addInvoiceItems = addInvoiceItems
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.backdateStartDate = backdateStartDate
            self.billingCycleAnchor = billingCycleAnchor
            self.billingCycleAnchorConfig = billingCycleAnchorConfig
            self.billingMode = billingMode
            self.billingSchedules = billingSchedules
            self.billingThresholds = billingThresholds
            self.cancelAt = cancelAt
            self.cancelAtPeriodEnd = cancelAtPeriodEnd
            self.collectionMethod = collectionMethod
            self.currency = currency
            self.customer = customer
            self.customerAccount = customerAccount
            self.daysUntilDue = daysUntilDue
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultSource = defaultSource
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.discounts = discounts
            self.expand = expand
            self.invoiceSettings = invoiceSettings
            self.items = items
            self.metadata = metadata
            self.offSession = offSession
            self.onBehalfOf = onBehalfOf
            self.paymentBehavior = paymentBehavior
            self.paymentSettings = paymentSettings
            self.pendingInvoiceItemInterval = pendingInvoiceItemInterval
            self.prorationBehavior = prorationBehavior
            self.transferData = transferData
            self.trialEnd = trialEnd
            self.trialFromPlan = trialFromPlan
            self.trialPeriodDays = trialPeriodDays
            self.trialSettings = trialSettings
        }

        public enum CollectionMethod: String, Codable, Hashable, Sendable {
            case chargeAutomatically = "charge_automatically"
            case sendInvoice = "send_invoice"
        }

        public enum PaymentBehavior: String, Codable, Hashable, Sendable {
            case allowIncomplete = "allow_incomplete"
            case defaultIncomplete = "default_incomplete"
            case errorIfIncomplete = "error_if_incomplete"
            case pendingIfIncomplete = "pending_if_incomplete"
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
                        case now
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

        /// Automatic tax settings for this subscription.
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

        /// Mutually exclusive with billing_cycle_anchor and only valid with monthly and yearly price intervals.
        public struct BillingCycleAnchorConfig: Codable, Hashable, Sendable {
            /// The day of the month the anchor should be.
            public var dayOfMonth: Int
            /// The hour of the day the anchor should be.
            public var hour: Int?
            /// The minute of the hour the anchor should be.
            public var minute: Int?
            /// The month to start full cycle periods.
            public var month: Int?
            /// The second of the minute the anchor should be.
            public var second: Int?

            public init(
                dayOfMonth: Int,
                hour: Int? = nil,
                minute: Int? = nil,
                month: Int? = nil,
                second: Int? = nil
            ) {
                self.dayOfMonth = dayOfMonth
                self.hour = hour
                self.minute = minute
                self.month = month
                self.second = second
            }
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

        public struct BillingSchedules: Codable, Hashable, Sendable {
            /// Configure billing schedule differently for individual subscription items.
            public var appliesTo: [AppliesTo]?
            /// The end date for the billing schedule.
            public var billUntil: BillUntil
            /// Specify a key for the billing schedule.
            public var key: String?

            public init(
                appliesTo: [AppliesTo]? = nil,
                billUntil: BillUntil,
                key: String? = nil
            ) {
                self.appliesTo = appliesTo
                self.billUntil = billUntil
                self.key = key
            }

            public struct AppliesTo: Codable, Hashable, Sendable {
                /// The ID of the price object.
                public var price: String?
                /// Controls which subscription items the billing schedule applies to.
                public var `type`: String

                public init(
                    price: String? = nil,
                    `type`: String
                ) {
                    self.price = price
                    self.`type` = `type`
                }
            }

            /// The end date for the billing schedule.
            public struct BillUntil: Codable, Hashable, Sendable {
                /// Specifies the billing period.
                public var duration: Duration?
                /// The end date of the billing schedule.
                public var timestamp: Date?
                /// Describes how the billing schedule will determine the end date.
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
                    case timestamp
                }

                /// Specifies the billing period.
                public struct Duration: Codable, Hashable, Sendable {
                    /// Specifies billing duration.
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

        /// A timestamp at which the subscription should cancel.
        public enum CancelAt: Codable, Hashable, Sendable {
            case value(Date)
            case maxBilledUntil
            case maxPeriodEnd
            case minPeriodEnd

            public init(from decoder: any Decoder) throws {
                let container = try decoder.singleValueContainer()
                if let value = try? container.decode(Date.self) {
                    self = .value(value)
                    return
                }
                switch try container.decode(String.self) {
                case "max_billed_until": self = .maxBilledUntil
                case "max_period_end": self = .maxPeriodEnd
                case "min_period_end": self = .minPeriodEnd
                case let other: throw DecodingError.dataCorruptedError(in: container, debugDescription: "unknown keyword \(other)")
                }
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                switch self {
                case .value(let value): try container.encode(value)
                case .maxBilledUntil: try container.encode("max_billed_until")
                case .maxPeriodEnd: try container.encode("max_period_end")
                case .minPeriodEnd: try container.encode("min_period_end")
                }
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

        /// All invoices will be billed using the specified settings.
        public struct InvoiceSettings: Codable, Hashable, Sendable {
            /// The account tax IDs associated with the subscription.
            public var accountTaxIds: Stripe.Clearable<[String]>?
            /// A list of up to 4 custom fields to be displayed on the invoice.
            public var customFields: Stripe.Clearable<[CustomFields]>?
            /// An arbitrary string attached to the object.
            public var description: String?
            /// Footer to be displayed on the invoice.
            public var footer: String?
            /// The connected account that issues the invoice.
            public var issuer: Issuer?

            public init(
                accountTaxIds: Stripe.Clearable<[String]>? = nil,
                customFields: Stripe.Clearable<[CustomFields]>? = nil,
                description: String? = nil,
                footer: String? = nil,
                issuer: Issuer? = nil
            ) {
                self.accountTaxIds = accountTaxIds
                self.customFields = customFields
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
            /// The trial offer to apply to this subscription item.
            public var currentTrial: CurrentTrial?
            /// The coupons to redeem into discounts for the subscription item.
            public var discounts: Stripe.Clearable<[Discounts]>?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: [String: String]?
            /// Plan ID for this item, as a string.
            public var plan: String?
            /// The ID of the price object.
            public var price: String?
            /// Data used to generate a new Price object inline.
            public var priceData: PriceData?
            /// Quantity for this item.
            public var quantity: Int?
            /// A list of Tax Rate ids.
            public var taxRates: Stripe.Clearable<[String]>?

            public init(
                billingThresholds: Stripe.Clearable<BillingThresholds>? = nil,
                currentTrial: CurrentTrial? = nil,
                discounts: Stripe.Clearable<[Discounts]>? = nil,
                metadata: [String: String]? = nil,
                plan: String? = nil,
                price: String? = nil,
                priceData: PriceData? = nil,
                quantity: Int? = nil,
                taxRates: Stripe.Clearable<[String]>? = nil
            ) {
                self.billingThresholds = billingThresholds
                self.currentTrial = currentTrial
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

            /// The trial offer to apply to this subscription item.
            public struct CurrentTrial: Codable, Hashable, Sendable {
                /// The ID of the trial offer to apply to the subscription item.
                public var trialOffer: String

                public init(
                    trialOffer: String
                ) {
                    self.trialOffer = trialOffer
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

        /// Payment settings to pass to invoices created by the subscription.
        public struct PaymentSettings: Codable, Hashable, Sendable {
            /// Payment-method-specific configuration to provide to invoices created by the subscription.
            public var paymentMethodOptions: PaymentMethodOptions?
            /// The list of payment method types (e.g.
            public var paymentMethodTypes: Stripe.Clearable<[PaymentMethodTypes]>?
            /// Configure whether Stripe updates `subscription.default_payment_method` when payment succeeds.
            public var saveDefaultPaymentMethod: SaveDefaultPaymentMethod?

            public init(
                paymentMethodOptions: PaymentMethodOptions? = nil,
                paymentMethodTypes: Stripe.Clearable<[PaymentMethodTypes]>? = nil,
                saveDefaultPaymentMethod: SaveDefaultPaymentMethod? = nil
            ) {
                self.paymentMethodOptions = paymentMethodOptions
                self.paymentMethodTypes = paymentMethodTypes
                self.saveDefaultPaymentMethod = saveDefaultPaymentMethod
            }

            public enum PaymentMethodTypes: String, Codable, Hashable, Sendable {
                case achCreditTransfer = "ach_credit_transfer"
                case achDebit = "ach_debit"
                case acssDebit = "acss_debit"
                case affirm
                case alipay
                case amazonPay = "amazon_pay"
                case auBecsDebit = "au_becs_debit"
                case bacsDebit = "bacs_debit"
                case bancontact
                case billie
                case blik
                case boleto
                case card
                case cashapp
                case crypto
                case custom
                case customerBalance = "customer_balance"
                case eps
                case fpx
                case giropay
                case grabpay
                case ideal
                case jpCreditTransfer = "jp_credit_transfer"
                case kakaoPay = "kakao_pay"
                case klarna
                case konbini
                case krCard = "kr_card"
                case link
                case mbWay = "mb_way"
                case multibanco
                case naverPay = "naver_pay"
                case nzBankAccount = "nz_bank_account"
                case p24
                case payByBank = "pay_by_bank"
                case payco
                case paynow
                case paypal
                case payto
                case pix
                case promptpay
                case revolutPay = "revolut_pay"
                case satispay
                case sepaCreditTransfer = "sepa_credit_transfer"
                case sepaDebit = "sepa_debit"
                case sequra
                case sofort
                case swish
                case twint
                case upi
                case usBankAccount = "us_bank_account"
                case wechatPay = "wechat_pay"
            }

            public enum SaveDefaultPaymentMethod: String, Codable, Hashable, Sendable {
                case off
                case onSubscription = "on_subscription"
            }

            /// Payment-method-specific configuration to provide to invoices created by the subscription.
            public struct PaymentMethodOptions: Codable, Hashable, Sendable {
                /// This sub-hash contains details about the Canadian pre-authorized debit payment method options to pass to the.
                public var acssDebit: Stripe.Clearable<AcssDebit>?
                /// This sub-hash contains details about the Bancontact payment method options to pass to the invoice’s PaymentIntent.
                public var bancontact: Stripe.Clearable<Bancontact>?
                /// This sub-hash contains details about the Billie payment method options to pass to the invoice’s PaymentIntent.
                public var billie: Stripe.Clearable<Billie>?
                /// This sub-hash contains details about the Blik payment method options to pass to the invoice’s PaymentIntent.
                public var blik: Stripe.Clearable<Blik>?
                /// This sub-hash contains details about the Card payment method options to pass to the invoice’s PaymentIntent.
                public var card: Stripe.Clearable<Card>?
                /// This sub-hash contains details about the Bank transfer payment method options to pass to the invoice’s PaymentIntent.
                public var customerBalance: Stripe.Clearable<CustomerBalance>?
                /// This sub-hash contains details about the Konbini payment method options to pass to the invoice’s PaymentIntent.
                public var konbini: Stripe.Clearable<Konbini>?
                /// This sub-hash contains details about the PayTo payment method options to pass to the invoice’s PaymentIntent.
                public var payto: Stripe.Clearable<Payto>?
                /// This sub-hash contains details about the Pix payment method options to pass to the invoice’s PaymentIntent.
                public var pix: Stripe.Clearable<Pix>?
                /// This sub-hash contains details about the SEPA Direct Debit payment method options to pass to the invoice’s.
                public var sepaDebit: Stripe.Clearable<SepaDebit>?
                /// This sub-hash contains details about the UPI payment method options to pass to the invoice’s PaymentIntent.
                public var upi: Stripe.Clearable<Upi>?
                /// This sub-hash contains details about the ACH direct debit payment method options to pass to the invoice’s.
                public var usBankAccount: Stripe.Clearable<UsBankAccount>?

                public init(
                    acssDebit: Stripe.Clearable<AcssDebit>? = nil,
                    bancontact: Stripe.Clearable<Bancontact>? = nil,
                    billie: Stripe.Clearable<Billie>? = nil,
                    blik: Stripe.Clearable<Blik>? = nil,
                    card: Stripe.Clearable<Card>? = nil,
                    customerBalance: Stripe.Clearable<CustomerBalance>? = nil,
                    konbini: Stripe.Clearable<Konbini>? = nil,
                    payto: Stripe.Clearable<Payto>? = nil,
                    pix: Stripe.Clearable<Pix>? = nil,
                    sepaDebit: Stripe.Clearable<SepaDebit>? = nil,
                    upi: Stripe.Clearable<Upi>? = nil,
                    usBankAccount: Stripe.Clearable<UsBankAccount>? = nil
                ) {
                    self.acssDebit = acssDebit
                    self.bancontact = bancontact
                    self.billie = billie
                    self.blik = blik
                    self.card = card
                    self.customerBalance = customerBalance
                    self.konbini = konbini
                    self.payto = payto
                    self.pix = pix
                    self.sepaDebit = sepaDebit
                    self.upi = upi
                    self.usBankAccount = usBankAccount
                }

                public struct AcssDebit: Codable, Hashable, Sendable {
                    /// Additional fields for Mandate creation.
                    public var mandateOptions: MandateOptions?
                    /// Verification method for the intent.
                    public var verificationMethod: VerificationMethod?

                    public init(
                        mandateOptions: MandateOptions? = nil,
                        verificationMethod: VerificationMethod? = nil
                    ) {
                        self.mandateOptions = mandateOptions
                        self.verificationMethod = verificationMethod
                    }

                    public enum VerificationMethod: String, Codable, Hashable, Sendable {
                        case automatic
                        case instant
                        case microdeposits
                    }

                    /// Additional fields for Mandate creation.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// Transaction type of the mandate.
                        public var transactionType: TransactionType?

                        public init(
                            transactionType: TransactionType? = nil
                        ) {
                            self.transactionType = transactionType
                        }

                        public enum TransactionType: String, Codable, Hashable, Sendable {
                            case business
                            case personal
                        }
                    }
                }

                public struct Bancontact: Codable, Hashable, Sendable {
                    /// Preferred language of the Bancontact authorization page that the customer is redirected to.
                    public var preferredLanguage: PreferredLanguage?

                    public init(
                        preferredLanguage: PreferredLanguage? = nil
                    ) {
                        self.preferredLanguage = preferredLanguage
                    }

                    public enum PreferredLanguage: String, Codable, Hashable, Sendable {
                        case de
                        case en
                        case fr
                        case nl
                    }
                }

                public struct Billie: Codable, Hashable, Sendable {
                    /// Registration details about the buyer's organization.
                    public var companyDetails: Stripe.Clearable<CompanyDetails>?

                    public init(
                        companyDetails: Stripe.Clearable<CompanyDetails>? = nil
                    ) {
                        self.companyDetails = companyDetails
                    }

                    public struct CompanyDetails: Codable, Hashable, Sendable {
                        /// The address the company or entity is registered with.
                        public var registeredAddress: Stripe.Clearable<RegisteredAddress>?
                        /// Company or entity name.
                        public var registeredName: String?
                        /// The official registration number for the given registration type.
                        public var registrationNumber: String?
                        /// Type of registration the company or entity holds in their registered country.
                        public var registrationType: RegistrationType?
                        /// VAT ID number.
                        public var vat: String?

                        public init(
                            registeredAddress: Stripe.Clearable<RegisteredAddress>? = nil,
                            registeredName: String? = nil,
                            registrationNumber: String? = nil,
                            registrationType: RegistrationType? = nil,
                            vat: String? = nil
                        ) {
                            self.registeredAddress = registeredAddress
                            self.registeredName = registeredName
                            self.registrationNumber = registrationNumber
                            self.registrationType = registrationType
                            self.vat = vat
                        }

                        public enum RegistrationType: String, Codable, Hashable, Sendable {
                            case value = ""
                            case chEin = "ch_ein"
                            case deHrb = "de_hrb"
                            case dkCvr = "dk_cvr"
                            case esCif = "es_cif"
                            case fiTunnus = "fi_tunnus"
                            case frSiren = "fr_siren"
                            case frSiret = "fr_siret"
                            case itRea = "it_rea"
                            case nlKvk = "nl_kvk"
                            case noOrgNumber = "no_org_number"
                            case noPno = "no_pno"
                            case seOrgNumber = "se_org_number"
                            case sePno = "se_pno"
                            case ukCrn = "uk_crn"
                        }

                        public struct RegisteredAddress: Codable, Hashable, Sendable {
                            /// City, district, suburb, town, or village.
                            public var city: String?
                            /// Two-letter country code.
                            public var country: String?
                            /// Address line 1 (for example, street, PO Box, or company name).
                            public var line1: String?
                            /// Address line 2 (for example, apartment, suite, unit, or building).
                            public var line2: String?
                            /// ZIP or postal code.
                            public var postalCode: String?
                            /// State, county, province, or region.
                            public var state: String?

                            public init(
                                city: String? = nil,
                                country: String? = nil,
                                line1: String? = nil,
                                line2: String? = nil,
                                postalCode: String? = nil,
                                state: String? = nil
                            ) {
                                self.city = city
                                self.country = country
                                self.line1 = line1
                                self.line2 = line2
                                self.postalCode = postalCode
                                self.state = state
                            }
                        }
                    }
                }

                public struct Blik: Codable, Hashable, Sendable {
                    /// Configuration options for setting up a mandate.
                    public var mandateOptions: MandateOptions?

                    public init(
                        mandateOptions: MandateOptions? = nil
                    ) {
                        self.mandateOptions = mandateOptions
                    }

                    /// Configuration options for setting up a mandate.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// Date when the mandate expires and no further payments will be charged.
                        public var expiresAt: Date?

                        public init(
                            expiresAt: Date? = nil
                        ) {
                            self.expiresAt = expiresAt
                        }
                    }
                }

                public struct Card: Codable, Hashable, Sendable {
                    /// Configuration options for setting up an eMandate for cards issued in India.
                    public var mandateOptions: MandateOptions?
                    /// Selected network to process this Subscription on.
                    public var network: Network?
                    /// We strongly recommend that you rely on our SCA Engine to automatically prompt your customers for authentication based.
                    public var requestThreeDSecure: RequestThreeDSecure?

                    public init(
                        mandateOptions: MandateOptions? = nil,
                        network: Network? = nil,
                        requestThreeDSecure: RequestThreeDSecure? = nil
                    ) {
                        self.mandateOptions = mandateOptions
                        self.network = network
                        self.requestThreeDSecure = requestThreeDSecure
                    }

                    public enum Network: String, Codable, Hashable, Sendable {
                        case amex
                        case cartesBancaires = "cartes_bancaires"
                        case diners
                        case discover
                        case eftposAu = "eftpos_au"
                        case girocard
                        case interac
                        case jcb
                        case link
                        case mastercard
                        case unionpay
                        case unknown
                        case visa
                    }

                    public enum RequestThreeDSecure: String, Codable, Hashable, Sendable {
                        case `any`
                        case automatic
                        case challenge
                    }

                    /// Configuration options for setting up an eMandate for cards issued in India.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// Amount to be charged for future payments, specified in the presentment currency.
                        public var amount: Int?
                        /// One of `fixed` or `maximum`.
                        public var amountType: AmountType?
                        /// A description of the mandate or subscription that is meant to be displayed to the customer.
                        public var description: String?

                        public init(
                            amount: Int? = nil,
                            amountType: AmountType? = nil,
                            description: String? = nil
                        ) {
                            self.amount = amount
                            self.amountType = amountType
                            self.description = description
                        }

                        public enum AmountType: String, Codable, Hashable, Sendable {
                            case fixed
                            case maximum
                        }
                    }
                }

                public struct CustomerBalance: Codable, Hashable, Sendable {
                    /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
                    public var bankTransfer: BankTransfer?
                    /// The funding method type to be used when there are not enough funds in the customer balance.
                    public var fundingType: String?

                    public init(
                        bankTransfer: BankTransfer? = nil,
                        fundingType: String? = nil
                    ) {
                        self.bankTransfer = bankTransfer
                        self.fundingType = fundingType
                    }

                    /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
                    public struct BankTransfer: Codable, Hashable, Sendable {
                        /// Configuration for eu_bank_transfer funding type.
                        public var euBankTransfer: EuBankTransfer?
                        /// The bank transfer type that can be used for funding.
                        public var `type`: String?

                        public init(
                            euBankTransfer: EuBankTransfer? = nil,
                            `type`: String? = nil
                        ) {
                            self.euBankTransfer = euBankTransfer
                            self.`type` = `type`
                        }

                        /// Configuration for eu_bank_transfer funding type.
                        public struct EuBankTransfer: Codable, Hashable, Sendable {
                            /// The desired country code of the bank account information.
                            public var country: String

                            public init(
                                country: String
                            ) {
                                self.country = country
                            }
                        }
                    }
                }

                public struct Konbini: Codable, Hashable, Sendable {
                    public init() {}
                }

                public struct Payto: Codable, Hashable, Sendable {
                    /// Additional fields for Mandate creation.
                    public var mandateOptions: MandateOptions?

                    public init(
                        mandateOptions: MandateOptions? = nil
                    ) {
                        self.mandateOptions = mandateOptions
                    }

                    /// Additional fields for Mandate creation.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// The maximum amount that can be collected in a single invoice.
                        public var amount: Int?
                        /// The purpose for which payments are made.
                        public var purpose: Purpose?

                        public init(
                            amount: Int? = nil,
                            purpose: Purpose? = nil
                        ) {
                            self.amount = amount
                            self.purpose = purpose
                        }

                        public enum Purpose: String, Codable, Hashable, Sendable {
                            case dependantSupport = "dependant_support"
                            case government
                            case loan
                            case mortgage
                            case other
                            case pension
                            case personal
                            case retail
                            case salary
                            case tax
                            case utility
                        }
                    }
                }

                public struct Pix: Codable, Hashable, Sendable {
                    /// The number of seconds after PaymentIntent confirmation when the Pix expires (between 60 and 1209600, inclusive).
                    public var expiresAfterSeconds: Int?
                    /// Configuration options for setting up a mandate.
                    public var mandateOptions: MandateOptions?

                    public init(
                        expiresAfterSeconds: Int? = nil,
                        mandateOptions: MandateOptions? = nil
                    ) {
                        self.expiresAfterSeconds = expiresAfterSeconds
                        self.mandateOptions = mandateOptions
                    }

                    /// Configuration options for setting up a mandate.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// Amount to be charged for future payments.
                        public var amount: Int?
                        /// Determines if the amount includes the IOF tax.
                        public var amountIncludesIof: AmountIncludesIof?
                        /// Date when the mandate expires and no further payments will be charged, in `YYYY-MM-DD`.
                        public var endDate: String?
                        /// Schedule at which the future payments will be charged.
                        public var paymentSchedule: PaymentSchedule?

                        public init(
                            amount: Int? = nil,
                            amountIncludesIof: AmountIncludesIof? = nil,
                            endDate: String? = nil,
                            paymentSchedule: PaymentSchedule? = nil
                        ) {
                            self.amount = amount
                            self.amountIncludesIof = amountIncludesIof
                            self.endDate = endDate
                            self.paymentSchedule = paymentSchedule
                        }

                        public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                            case always
                            case never
                        }

                        public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                            case halfyearly
                            case monthly
                            case quarterly
                            case weekly
                            case yearly
                        }
                    }
                }

                public struct SepaDebit: Codable, Hashable, Sendable {
                    public init() {}
                }

                public struct Upi: Codable, Hashable, Sendable {
                    /// Configuration options for setting up an eMandate.
                    public var mandateOptions: MandateOptions?

                    public init(
                        mandateOptions: MandateOptions? = nil
                    ) {
                        self.mandateOptions = mandateOptions
                    }

                    /// Configuration options for setting up an eMandate.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// Amount to be charged for future payments.
                        public var amount: Int?
                        /// One of `fixed` or `maximum`.
                        public var amountType: AmountType?
                        /// A description of the mandate or subscription that is meant to be displayed to the customer.
                        public var description: String?
                        /// End date of the mandate or subscription.
                        public var endDate: Date?

                        public init(
                            amount: Int? = nil,
                            amountType: AmountType? = nil,
                            description: String? = nil,
                            endDate: Date? = nil
                        ) {
                            self.amount = amount
                            self.amountType = amountType
                            self.description = description
                            self.endDate = endDate
                        }

                        public enum AmountType: String, Codable, Hashable, Sendable {
                            case fixed
                            case maximum
                        }
                    }
                }

                public struct UsBankAccount: Codable, Hashable, Sendable {
                    /// Additional fields for Financial Connections Session creation.
                    public var financialConnections: FinancialConnections?
                    /// Verification method for the intent.
                    public var verificationMethod: VerificationMethod?

                    public init(
                        financialConnections: FinancialConnections? = nil,
                        verificationMethod: VerificationMethod? = nil
                    ) {
                        self.financialConnections = financialConnections
                        self.verificationMethod = verificationMethod
                    }

                    public enum VerificationMethod: String, Codable, Hashable, Sendable {
                        case automatic
                        case instant
                        case microdeposits
                    }

                    /// Additional fields for Financial Connections Session creation.
                    public struct FinancialConnections: Codable, Hashable, Sendable {
                        /// Provide filters for the linked accounts that the customer can select for the payment method.
                        public var filters: Filters?
                        /// The list of permissions to request.
                        public var permissions: [Permissions]?
                        /// List of data features that you would like to retrieve upon account creation.
                        public var prefetch: [Prefetch]?

                        public init(
                            filters: Filters? = nil,
                            permissions: [Permissions]? = nil,
                            prefetch: [Prefetch]? = nil
                        ) {
                            self.filters = filters
                            self.permissions = permissions
                            self.prefetch = prefetch
                        }

                        public enum Permissions: String, Codable, Hashable, Sendable {
                            case balances
                            case ownership
                            case paymentMethod = "payment_method"
                            case transactions
                        }

                        public enum Prefetch: String, Codable, Hashable, Sendable {
                            case balances
                            case ownership
                            case transactions
                        }

                        /// Provide filters for the linked accounts that the customer can select for the payment method.
                        public struct Filters: Codable, Hashable, Sendable {
                            /// The account subcategories to use to filter for selectable accounts.
                            public var accountSubcategories: [AccountSubcategories]?

                            public init(
                                accountSubcategories: [AccountSubcategories]? = nil
                            ) {
                                self.accountSubcategories = accountSubcategories
                            }

                            public enum AccountSubcategories: String, Codable, Hashable, Sendable {
                                case checking
                                case savings
                            }
                        }
                    }
                }
            }
        }

        public struct PendingInvoiceItemInterval: Codable, Hashable, Sendable {
            /// Specifies invoicing frequency.
            public var interval: Interval
            /// The number of intervals between invoices.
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

        /// If specified, the funds from the subscription's invoices will be transferred to the destination and the ID of the.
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

        /// Unix timestamp representing the end of the trial period the customer will get before being charged for the first time.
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

        /// Settings related to subscription trials.
        public struct TrialSettings: Codable, Hashable, Sendable {
            /// Defines how the subscription should behave when the user's free trial ends.
            public var endBehavior: EndBehavior

            public init(
                endBehavior: EndBehavior
            ) {
                self.endBehavior = endBehavior
            }

            /// Defines how the subscription should behave when the user's free trial ends.
            public struct EndBehavior: Codable, Hashable, Sendable {
                /// Indicates how the subscription's billing cycle anchor is reset when a trial ends.
                public var billingCycleAnchor: BillingCycleAnchor?
                /// Indicates how the subscription should change when the trial ends if the user did not provide a payment method.
                public var missingPaymentMethod: MissingPaymentMethod?

                public init(
                    billingCycleAnchor: BillingCycleAnchor? = nil,
                    missingPaymentMethod: MissingPaymentMethod? = nil
                ) {
                    self.billingCycleAnchor = billingCycleAnchor
                    self.missingPaymentMethod = missingPaymentMethod
                }

                public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                    case now
                    case unchanged
                }

                public enum MissingPaymentMethod: String, Codable, Hashable, Sendable {
                    case cancel
                    case createInvoice = "create_invoice"
                    case pause
                }
            }
        }
    }

    public typealias Response = Stripe.Billing.Subscription
}

// DELETE /v1/subscriptions/{subscription_exposed_id}/discount
extension Stripe.Billing.Subscription.DeleteDiscount {
    public typealias Response = DeletedObject<Stripe.Products.Discount>
}

// GET /v1/subscriptions
extension Stripe.Billing.Subscription.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Filter subscriptions by their automatic tax settings.
        public var automaticTax: AutomaticTax?
        /// The collection method of the subscriptions to retrieve.
        public var collectionMethod: CollectionMethod?
        /// Only return subscriptions that were created during the given date interval.
        public var created: Stripe.RangeQuery?
        /// Only return subscriptions whose minimum item current_period_end falls within the given date interval.
        public var currentPeriodEnd: Stripe.RangeQuery?
        /// Only return subscriptions whose maximum item current_period_start falls within the given date interval.
        public var currentPeriodStart: Stripe.RangeQuery?
        /// The ID of the customer whose subscriptions you're retrieving.
        public var customer: String?
        /// The ID of the account representing the customer whose subscriptions you're retrieving.
        public var customerAccount: String?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// The ID of the plan whose subscriptions will be retrieved.
        public var plan: String?
        /// Filter for subscriptions that contain this recurring price ID.
        public var price: String?
        /// A cursor for use in pagination.
        public var startingAfter: String?
        /// The status of the subscriptions to retrieve.
        public var status: Status?
        /// Filter for subscriptions that are associated with the specified test clock.
        public var testClock: String?

        public init(
            automaticTax: AutomaticTax? = nil,
            collectionMethod: CollectionMethod? = nil,
            created: Stripe.RangeQuery? = nil,
            currentPeriodEnd: Stripe.RangeQuery? = nil,
            currentPeriodStart: Stripe.RangeQuery? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            plan: String? = nil,
            price: String? = nil,
            startingAfter: String? = nil,
            status: Status? = nil,
            testClock: String? = nil
        ) {
            self.automaticTax = automaticTax
            self.collectionMethod = collectionMethod
            self.created = created
            self.currentPeriodEnd = currentPeriodEnd
            self.currentPeriodStart = currentPeriodStart
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.plan = plan
            self.price = price
            self.startingAfter = startingAfter
            self.status = status
            self.testClock = testClock
        }

        public enum CollectionMethod: String, Codable, Hashable, Sendable {
            case chargeAutomatically = "charge_automatically"
            case sendInvoice = "send_invoice"
        }

        public enum Status: String, Codable, Hashable, Sendable {
            case active
            case all
            case canceled
            case ended
            case incomplete
            case incompleteExpired = "incomplete_expired"
            case pastDue = "past_due"
            case paused
            case trialing
            case unpaid
        }

        /// Filter subscriptions by their automatic tax settings.
        public struct AutomaticTax: Codable, Hashable, Sendable {
            /// Enabled automatic tax calculation which will automatically compute tax rates on all invoices generated by the.
            public var enabled: Bool

            public init(
                enabled: Bool
            ) {
                self.enabled = enabled
            }
        }
    }

    public typealias Response = Stripe.Page<Stripe.Billing.Subscription>
}

// POST /v1/subscriptions/{subscription}/migrate
extension Stripe.Billing.Subscription.Migrate {
    public struct Request: Codable, Hashable, Sendable {
        /// Controls how prorations and invoices for subscriptions are calculated and orchestrated.
        public var billingMode: BillingMode
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            billingMode: BillingMode,
            expand: [String]? = nil
        ) {
            self.billingMode = billingMode
            self.expand = expand
        }

        /// Controls how prorations and invoices for subscriptions are calculated and orchestrated.
        public struct BillingMode: Codable, Hashable, Sendable {
            /// Configure behavior for flexible billing mode.
            public var flexible: Flexible?
            /// Controls the calculation and orchestration of prorations and invoices for subscriptions.
            public var `type`: String

            public init(
                flexible: Flexible? = nil,
                `type`: String
            ) {
                self.flexible = flexible
                self.`type` = `type`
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
    }

    public typealias Response = Stripe.Billing.Subscription
}

// POST /v1/subscriptions/{subscription}/pause
extension Stripe.Billing.Subscription.Pause {
    public struct Request: Codable, Hashable, Sendable {
        /// Controls what to bill for when pausing the subscription.
        public var billFor: BillFor?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Determines how to handle debits and credits when pausing.
        public var invoicingBehavior: InvoicingBehavior?
        /// The type of pause to apply.
        public var `type`: String?

        public init(
            billFor: BillFor? = nil,
            expand: [String]? = nil,
            invoicingBehavior: InvoicingBehavior? = nil,
            `type`: String? = nil
        ) {
            self.billFor = billFor
            self.expand = expand
            self.invoicingBehavior = invoicingBehavior
            self.`type` = `type`
        }

        public enum InvoicingBehavior: String, Codable, Hashable, Sendable {
            case invoice
            case pendingInvoiceItem = "pending_invoice_item"
        }

        /// Controls what to bill for when pausing the subscription.
        public struct BillFor: Codable, Hashable, Sendable {
            /// Controls when to bill for metered usage in the current period.
            public var outstandingUsageThrough: OutstandingUsageThrough?
            /// Controls when to credit for unused time on licensed items.
            public var unusedTimeFrom: UnusedTimeFrom?

            public init(
                outstandingUsageThrough: OutstandingUsageThrough? = nil,
                unusedTimeFrom: UnusedTimeFrom? = nil
            ) {
                self.outstandingUsageThrough = outstandingUsageThrough
                self.unusedTimeFrom = unusedTimeFrom
            }

            /// Controls when to bill for metered usage in the current period.
            public struct OutstandingUsageThrough: Codable, Hashable, Sendable {
                /// When to bill metered usage in the current period.
                public var `type`: Type

                public init(
                    `type`: Type
                ) {
                    self.`type` = `type`
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case none
                    case now
                }
            }

            /// Controls when to credit for unused time on licensed items.
            public struct UnusedTimeFrom: Codable, Hashable, Sendable {
                /// When to credit for unused time.
                public var `type`: Type

                public init(
                    `type`: Type
                ) {
                    self.`type` = `type`
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case itemCurrentPeriodStart = "item_current_period_start"
                    case none
                    case now
                }
            }
        }
    }

    public typealias Response = Stripe.Billing.Subscription
}

// POST /v1/subscriptions/{subscription}/resume
extension Stripe.Billing.Subscription.Resume {
    public struct Request: Codable, Hashable, Sendable {
        /// The billing cycle anchor that applies when the subscription is resumed.
        public var billingCycleAnchor: BillingCycleAnchor?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Controls whether Stripe attempts payment on the resumption invoice in the resume request, and how payment on that.
        public var paymentBehavior: PaymentBehavior?
        /// Determines how to handle prorations resulting from the `billing_cycle_anchor` being `unchanged`.
        public var prorationBehavior: ProrationBehavior?
        /// If set, prorations will be calculated as though the subscription was resumed at the given time.
        public var prorationDate: Date?

        public init(
            billingCycleAnchor: BillingCycleAnchor? = nil,
            expand: [String]? = nil,
            paymentBehavior: PaymentBehavior? = nil,
            prorationBehavior: ProrationBehavior? = nil,
            prorationDate: Date? = nil
        ) {
            self.billingCycleAnchor = billingCycleAnchor
            self.expand = expand
            self.paymentBehavior = paymentBehavior
            self.prorationBehavior = prorationBehavior
            self.prorationDate = prorationDate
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

        /// The billing cycle anchor that applies when the subscription is resumed.
        public struct BillingCycleAnchor: Codable, Hashable, Sendable {
            /// Determines how the billing cycle anchor changes when the subscription resumes.
            public var `type`: Type

            public init(
                `type`: Type
            ) {
                self.`type` = `type`
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case now
                case unchanged
            }
        }
    }

    public typealias Response = Stripe.Billing.Subscription
}

// GET /v1/subscriptions/{subscription_exposed_id}
extension Stripe.Billing.Subscription.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Billing.Subscription
}

// GET /v1/subscriptions/search
extension Stripe.Billing.Subscription.Search {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for pagination across multiple pages of results.
        public var page: String?
        /// The search query string.
        public var query: String

        public init(
            expand: [String]? = nil,
            limit: Int? = nil,
            page: String? = nil,
            query: String
        ) {
            self.expand = expand
            self.limit = limit
            self.page = page
            self.query = query
        }
    }

    public typealias Response = Stripe.SearchPage<Stripe.Billing.Subscription>
}

// POST /v1/subscriptions/{subscription_exposed_id}
extension Stripe.Billing.Subscription.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// A list of prices and quantities that will generate invoice items appended to the next invoice for this subscription.
        public var addInvoiceItems: [AddInvoiceItems]?
        /// A non-negative decimal between 0 and 100, with at most two decimal places.
        public var applicationFeePercent: Stripe.Clearable<Decimal>?
        /// Automatic tax settings for this subscription.
        public var automaticTax: AutomaticTax?
        /// Controls how the subscription's billing cycle anchor changes.
        public var billingCycleAnchor: BillingCycleAnchor?
        /// An array of billing schedules, which allow you to bill customers in advance for multiple service periods.
        public var billingSchedules: Stripe.Clearable<[BillingSchedules]>?
        /// Define thresholds at which an invoice will be sent, and the subscription advanced to a new billing period.
        public var billingThresholds: Stripe.Clearable<BillingThresholds>?
        /// A timestamp at which the subscription should cancel.
        public var cancelAt: CancelAt?
        /// Indicate whether this subscription should cancel at the end of the current period (`current_period_end`).
        public var cancelAtPeriodEnd: Bool?
        /// Details about why this subscription was cancelled.
        public var cancellationDetails: CancellationDetails?
        /// Either `charge_automatically`, or `send_invoice`.
        public var collectionMethod: CollectionMethod?
        /// Number of days a customer has to pay invoices generated by this subscription.
        public var daysUntilDue: Int?
        /// ID of the default payment method for the subscription.
        public var defaultPaymentMethod: String?
        /// ID of the default payment source for the subscription.
        public var defaultSource: String?
        /// The tax rates that will apply to any subscription item that does not have `tax_rates` set.
        public var defaultTaxRates: Stripe.Clearable<[String]>?
        /// The subscription's description, meant to be displayable to the customer.
        public var description: String?
        /// The coupons to redeem into discounts for the subscription.
        public var discounts: Stripe.Clearable<[Discounts]>?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// All invoices will be billed using the specified settings.
        public var invoiceSettings: InvoiceSettings?
        /// A list of up to 20 subscription items, each with an attached price.
        public var items: [Items]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// Indicates if a customer is on or off-session while an invoice payment is attempted.
        public var offSession: Bool?
        /// The account on behalf of which to charge, for each of the subscription's invoices.
        public var onBehalfOf: String?
        /// If specified, payment collection for this subscription will be paused.
        public var pauseCollection: Stripe.Clearable<PauseCollection>?
        /// Controls how Stripe handles payment when a subscription update requires payment and.
        public var paymentBehavior: PaymentBehavior?
        /// Payment settings to pass to invoices created by the subscription.
        public var paymentSettings: PaymentSettings?
        /// Specifies an interval for how often to bill for any pending invoice items.
        public var pendingInvoiceItemInterval: Stripe.Clearable<PendingInvoiceItemInterval>?
        /// Determines how to handle prorations when the billing cycle changes (e.g., when switching plans, resetting.
        public var prorationBehavior: ProrationBehavior?
        /// If set, prorations will be calculated as though the subscription was updated at the given time.
        public var prorationDate: Date?
        /// If specified, the funds from the subscription's invoices will be transferred to the destination and the ID of the.
        public var transferData: Stripe.Clearable<TransferData>?
        /// Unix timestamp representing the end of the trial period the customer will get before being charged for the first time.
        public var trialEnd: TrialEnd?
        /// Indicates if a plan's `trial_period_days` should be applied to the subscription.
        public var trialFromPlan: Bool?
        /// Settings related to subscription trials.
        public var trialSettings: TrialSettings?

        public init(
            addInvoiceItems: [AddInvoiceItems]? = nil,
            applicationFeePercent: Stripe.Clearable<Decimal>? = nil,
            automaticTax: AutomaticTax? = nil,
            billingCycleAnchor: BillingCycleAnchor? = nil,
            billingSchedules: Stripe.Clearable<[BillingSchedules]>? = nil,
            billingThresholds: Stripe.Clearable<BillingThresholds>? = nil,
            cancelAt: CancelAt? = nil,
            cancelAtPeriodEnd: Bool? = nil,
            cancellationDetails: CancellationDetails? = nil,
            collectionMethod: CollectionMethod? = nil,
            daysUntilDue: Int? = nil,
            defaultPaymentMethod: String? = nil,
            defaultSource: String? = nil,
            defaultTaxRates: Stripe.Clearable<[String]>? = nil,
            description: String? = nil,
            discounts: Stripe.Clearable<[Discounts]>? = nil,
            expand: [String]? = nil,
            invoiceSettings: InvoiceSettings? = nil,
            items: [Items]? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            offSession: Bool? = nil,
            onBehalfOf: String? = nil,
            pauseCollection: Stripe.Clearable<PauseCollection>? = nil,
            paymentBehavior: PaymentBehavior? = nil,
            paymentSettings: PaymentSettings? = nil,
            pendingInvoiceItemInterval: Stripe.Clearable<PendingInvoiceItemInterval>? = nil,
            prorationBehavior: ProrationBehavior? = nil,
            prorationDate: Date? = nil,
            transferData: Stripe.Clearable<TransferData>? = nil,
            trialEnd: TrialEnd? = nil,
            trialFromPlan: Bool? = nil,
            trialSettings: TrialSettings? = nil
        ) {
            self.addInvoiceItems = addInvoiceItems
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingCycleAnchor = billingCycleAnchor
            self.billingSchedules = billingSchedules
            self.billingThresholds = billingThresholds
            self.cancelAt = cancelAt
            self.cancelAtPeriodEnd = cancelAtPeriodEnd
            self.cancellationDetails = cancellationDetails
            self.collectionMethod = collectionMethod
            self.daysUntilDue = daysUntilDue
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultSource = defaultSource
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.discounts = discounts
            self.expand = expand
            self.invoiceSettings = invoiceSettings
            self.items = items
            self.metadata = metadata
            self.offSession = offSession
            self.onBehalfOf = onBehalfOf
            self.pauseCollection = pauseCollection
            self.paymentBehavior = paymentBehavior
            self.paymentSettings = paymentSettings
            self.pendingInvoiceItemInterval = pendingInvoiceItemInterval
            self.prorationBehavior = prorationBehavior
            self.prorationDate = prorationDate
            self.transferData = transferData
            self.trialEnd = trialEnd
            self.trialFromPlan = trialFromPlan
            self.trialSettings = trialSettings
        }

        public enum CollectionMethod: String, Codable, Hashable, Sendable {
            case chargeAutomatically = "charge_automatically"
            case sendInvoice = "send_invoice"
        }

        public enum PaymentBehavior: String, Codable, Hashable, Sendable {
            case allowIncomplete = "allow_incomplete"
            case defaultIncomplete = "default_incomplete"
            case errorIfIncomplete = "error_if_incomplete"
            case pendingIfIncomplete = "pending_if_incomplete"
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
                        case now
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

        /// Automatic tax settings for this subscription.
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

        /// Controls how the subscription's billing cycle anchor changes.
        public struct BillingCycleAnchor: Codable, Hashable, Sendable {
            /// Determines how the billing cycle anchor changes when the subscription is updated.
            public var `type`: Type

            public init(
                `type`: Type
            ) {
                self.`type` = `type`
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case now
                case unchanged
            }
        }

        public struct BillingSchedules: Codable, Hashable, Sendable {
            /// Configure billing schedule differently for individual subscription items.
            public var appliesTo: [AppliesTo]?
            /// The end date for the billing schedule.
            public var billUntil: BillUntil?
            /// Specify a key for the billing schedule.
            public var key: String?

            public init(
                appliesTo: [AppliesTo]? = nil,
                billUntil: BillUntil? = nil,
                key: String? = nil
            ) {
                self.appliesTo = appliesTo
                self.billUntil = billUntil
                self.key = key
            }

            public struct AppliesTo: Codable, Hashable, Sendable {
                /// The ID of the price object.
                public var price: String?
                /// Controls which subscription items the billing schedule applies to.
                public var `type`: String

                public init(
                    price: String? = nil,
                    `type`: String
                ) {
                    self.price = price
                    self.`type` = `type`
                }
            }

            /// The end date for the billing schedule.
            public struct BillUntil: Codable, Hashable, Sendable {
                /// Specifies the billing period.
                public var duration: Duration?
                /// The end date of the billing schedule.
                public var timestamp: Date?
                /// Describes how the billing schedule will determine the end date.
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
                    case timestamp
                }

                /// Specifies the billing period.
                public struct Duration: Codable, Hashable, Sendable {
                    /// Specifies billing duration.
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

        /// A timestamp at which the subscription should cancel.
        public enum CancelAt: Codable, Hashable, Sendable {
            case value(Date)
            case maxBilledUntil
            case maxPeriodEnd
            case minPeriodEnd
            /// Unsets the field.
            case clear

            public init(from decoder: any Decoder) throws {
                let container = try decoder.singleValueContainer()
                if let value = try? container.decode(Date.self) {
                    self = .value(value)
                    return
                }
                switch try container.decode(String.self) {
                case "max_billed_until": self = .maxBilledUntil
                case "max_period_end": self = .maxPeriodEnd
                case "min_period_end": self = .minPeriodEnd
                case "": self = .clear
                case let other: throw DecodingError.dataCorruptedError(in: container, debugDescription: "unknown keyword \(other)")
                }
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                switch self {
                case .value(let value): try container.encode(value)
                case .maxBilledUntil: try container.encode("max_billed_until")
                case .maxPeriodEnd: try container.encode("max_period_end")
                case .minPeriodEnd: try container.encode("min_period_end")
                case .clear: try container.encode("")
                }
            }
        }

        /// Details about why this subscription was cancelled.
        public struct CancellationDetails: Codable, Hashable, Sendable {
            /// Additional comments about why the user canceled the subscription, if the subscription was canceled explicitly by the.
            public var comment: String?
            /// The customer submitted reason for why they canceled, if the subscription was canceled explicitly by the user.
            public var feedback: Feedback?
            /// Customized feedback options that provide deeper insight into why the subscription was canceled, if the subscription.
            public var feedbackOption: String?

            public init(
                comment: String? = nil,
                feedback: Feedback? = nil,
                feedbackOption: String? = nil
            ) {
                self.comment = comment
                self.feedback = feedback
                self.feedbackOption = feedbackOption
            }

            public enum Feedback: String, Codable, Hashable, Sendable {
                case value = ""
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

        /// All invoices will be billed using the specified settings.
        public struct InvoiceSettings: Codable, Hashable, Sendable {
            /// The account tax IDs associated with the subscription.
            public var accountTaxIds: Stripe.Clearable<[String]>?
            /// A list of up to 4 custom fields to be displayed on the invoice.
            public var customFields: Stripe.Clearable<[CustomFields]>?
            /// An arbitrary string attached to the object.
            public var description: String?
            /// Footer to be displayed on the invoice.
            public var footer: String?
            /// The connected account that issues the invoice.
            public var issuer: Issuer?

            public init(
                accountTaxIds: Stripe.Clearable<[String]>? = nil,
                customFields: Stripe.Clearable<[CustomFields]>? = nil,
                description: String? = nil,
                footer: String? = nil,
                issuer: Issuer? = nil
            ) {
                self.accountTaxIds = accountTaxIds
                self.customFields = customFields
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
            /// Delete all usage for a given subscription item.
            public var clearUsage: Bool?
            /// The trial offer to apply to this subscription item.
            public var currentTrial: CurrentTrial?
            /// A flag that, if set to `true`, will delete the specified item.
            public var deleted: Bool?
            /// The coupons to redeem into discounts for the subscription item.
            public var discounts: Stripe.Clearable<[Discounts]>?
            /// Subscription item to update.
            public var id: String?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: Stripe.Clearable<[String: String]>?
            /// Plan ID for this item, as a string.
            public var plan: String?
            /// The ID of the price object.
            public var price: String?
            /// Data used to generate a new Price object inline.
            public var priceData: PriceData?
            /// Quantity for this item.
            public var quantity: Int?
            /// A list of Tax Rate ids.
            public var taxRates: Stripe.Clearable<[String]>?

            public init(
                billingThresholds: Stripe.Clearable<BillingThresholds>? = nil,
                clearUsage: Bool? = nil,
                currentTrial: CurrentTrial? = nil,
                deleted: Bool? = nil,
                discounts: Stripe.Clearable<[Discounts]>? = nil,
                id: String? = nil,
                metadata: Stripe.Clearable<[String: String]>? = nil,
                plan: String? = nil,
                price: String? = nil,
                priceData: PriceData? = nil,
                quantity: Int? = nil,
                taxRates: Stripe.Clearable<[String]>? = nil
            ) {
                self.billingThresholds = billingThresholds
                self.clearUsage = clearUsage
                self.currentTrial = currentTrial
                self.deleted = deleted
                self.discounts = discounts
                self.id = id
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

            /// The trial offer to apply to this subscription item.
            public struct CurrentTrial: Codable, Hashable, Sendable {
                /// The ID of the trial offer to apply to the subscription item.
                public var trialOffer: String

                public init(
                    trialOffer: String
                ) {
                    self.trialOffer = trialOffer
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

        public struct PauseCollection: Codable, Hashable, Sendable {
            /// The payment collection behavior for this subscription while paused.
            public var behavior: Behavior
            /// The time after which the subscription will resume collecting payments.
            public var resumesAt: Date?

            public init(
                behavior: Behavior,
                resumesAt: Date? = nil
            ) {
                self.behavior = behavior
                self.resumesAt = resumesAt
            }

            public enum Behavior: String, Codable, Hashable, Sendable {
                case keepAsDraft = "keep_as_draft"
                case markUncollectible = "mark_uncollectible"
                case void
            }
        }

        /// Payment settings to pass to invoices created by the subscription.
        public struct PaymentSettings: Codable, Hashable, Sendable {
            /// Payment-method-specific configuration to provide to invoices created by the subscription.
            public var paymentMethodOptions: PaymentMethodOptions?
            /// The list of payment method types (e.g.
            public var paymentMethodTypes: Stripe.Clearable<[PaymentMethodTypes]>?
            /// Configure whether Stripe updates `subscription.default_payment_method` when payment succeeds.
            public var saveDefaultPaymentMethod: SaveDefaultPaymentMethod?

            public init(
                paymentMethodOptions: PaymentMethodOptions? = nil,
                paymentMethodTypes: Stripe.Clearable<[PaymentMethodTypes]>? = nil,
                saveDefaultPaymentMethod: SaveDefaultPaymentMethod? = nil
            ) {
                self.paymentMethodOptions = paymentMethodOptions
                self.paymentMethodTypes = paymentMethodTypes
                self.saveDefaultPaymentMethod = saveDefaultPaymentMethod
            }

            public enum PaymentMethodTypes: String, Codable, Hashable, Sendable {
                case achCreditTransfer = "ach_credit_transfer"
                case achDebit = "ach_debit"
                case acssDebit = "acss_debit"
                case affirm
                case alipay
                case amazonPay = "amazon_pay"
                case auBecsDebit = "au_becs_debit"
                case bacsDebit = "bacs_debit"
                case bancontact
                case billie
                case blik
                case boleto
                case card
                case cashapp
                case crypto
                case custom
                case customerBalance = "customer_balance"
                case eps
                case fpx
                case giropay
                case grabpay
                case ideal
                case jpCreditTransfer = "jp_credit_transfer"
                case kakaoPay = "kakao_pay"
                case klarna
                case konbini
                case krCard = "kr_card"
                case link
                case mbWay = "mb_way"
                case multibanco
                case naverPay = "naver_pay"
                case nzBankAccount = "nz_bank_account"
                case p24
                case payByBank = "pay_by_bank"
                case payco
                case paynow
                case paypal
                case payto
                case pix
                case promptpay
                case revolutPay = "revolut_pay"
                case satispay
                case sepaCreditTransfer = "sepa_credit_transfer"
                case sepaDebit = "sepa_debit"
                case sequra
                case sofort
                case swish
                case twint
                case upi
                case usBankAccount = "us_bank_account"
                case wechatPay = "wechat_pay"
            }

            public enum SaveDefaultPaymentMethod: String, Codable, Hashable, Sendable {
                case off
                case onSubscription = "on_subscription"
            }

            /// Payment-method-specific configuration to provide to invoices created by the subscription.
            public struct PaymentMethodOptions: Codable, Hashable, Sendable {
                /// This sub-hash contains details about the Canadian pre-authorized debit payment method options to pass to the.
                public var acssDebit: Stripe.Clearable<AcssDebit>?
                /// This sub-hash contains details about the Bancontact payment method options to pass to the invoice’s PaymentIntent.
                public var bancontact: Stripe.Clearable<Bancontact>?
                /// This sub-hash contains details about the Billie payment method options to pass to the invoice’s PaymentIntent.
                public var billie: Stripe.Clearable<Billie>?
                /// This sub-hash contains details about the Blik payment method options to pass to the invoice’s PaymentIntent.
                public var blik: Stripe.Clearable<Blik>?
                /// This sub-hash contains details about the Card payment method options to pass to the invoice’s PaymentIntent.
                public var card: Stripe.Clearable<Card>?
                /// This sub-hash contains details about the Bank transfer payment method options to pass to the invoice’s PaymentIntent.
                public var customerBalance: Stripe.Clearable<CustomerBalance>?
                /// This sub-hash contains details about the Konbini payment method options to pass to the invoice’s PaymentIntent.
                public var konbini: Stripe.Clearable<Konbini>?
                /// This sub-hash contains details about the PayTo payment method options to pass to the invoice’s PaymentIntent.
                public var payto: Stripe.Clearable<Payto>?
                /// This sub-hash contains details about the Pix payment method options to pass to the invoice’s PaymentIntent.
                public var pix: Stripe.Clearable<Pix>?
                /// This sub-hash contains details about the SEPA Direct Debit payment method options to pass to the invoice’s.
                public var sepaDebit: Stripe.Clearable<SepaDebit>?
                /// This sub-hash contains details about the UPI payment method options to pass to the invoice’s PaymentIntent.
                public var upi: Stripe.Clearable<Upi>?
                /// This sub-hash contains details about the ACH direct debit payment method options to pass to the invoice’s.
                public var usBankAccount: Stripe.Clearable<UsBankAccount>?

                public init(
                    acssDebit: Stripe.Clearable<AcssDebit>? = nil,
                    bancontact: Stripe.Clearable<Bancontact>? = nil,
                    billie: Stripe.Clearable<Billie>? = nil,
                    blik: Stripe.Clearable<Blik>? = nil,
                    card: Stripe.Clearable<Card>? = nil,
                    customerBalance: Stripe.Clearable<CustomerBalance>? = nil,
                    konbini: Stripe.Clearable<Konbini>? = nil,
                    payto: Stripe.Clearable<Payto>? = nil,
                    pix: Stripe.Clearable<Pix>? = nil,
                    sepaDebit: Stripe.Clearable<SepaDebit>? = nil,
                    upi: Stripe.Clearable<Upi>? = nil,
                    usBankAccount: Stripe.Clearable<UsBankAccount>? = nil
                ) {
                    self.acssDebit = acssDebit
                    self.bancontact = bancontact
                    self.billie = billie
                    self.blik = blik
                    self.card = card
                    self.customerBalance = customerBalance
                    self.konbini = konbini
                    self.payto = payto
                    self.pix = pix
                    self.sepaDebit = sepaDebit
                    self.upi = upi
                    self.usBankAccount = usBankAccount
                }

                public struct AcssDebit: Codable, Hashable, Sendable {
                    /// Additional fields for Mandate creation.
                    public var mandateOptions: MandateOptions?
                    /// Verification method for the intent.
                    public var verificationMethod: VerificationMethod?

                    public init(
                        mandateOptions: MandateOptions? = nil,
                        verificationMethod: VerificationMethod? = nil
                    ) {
                        self.mandateOptions = mandateOptions
                        self.verificationMethod = verificationMethod
                    }

                    public enum VerificationMethod: String, Codable, Hashable, Sendable {
                        case automatic
                        case instant
                        case microdeposits
                    }

                    /// Additional fields for Mandate creation.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// Transaction type of the mandate.
                        public var transactionType: TransactionType?

                        public init(
                            transactionType: TransactionType? = nil
                        ) {
                            self.transactionType = transactionType
                        }

                        public enum TransactionType: String, Codable, Hashable, Sendable {
                            case business
                            case personal
                        }
                    }
                }

                public struct Bancontact: Codable, Hashable, Sendable {
                    /// Preferred language of the Bancontact authorization page that the customer is redirected to.
                    public var preferredLanguage: PreferredLanguage?

                    public init(
                        preferredLanguage: PreferredLanguage? = nil
                    ) {
                        self.preferredLanguage = preferredLanguage
                    }

                    public enum PreferredLanguage: String, Codable, Hashable, Sendable {
                        case de
                        case en
                        case fr
                        case nl
                    }
                }

                public struct Billie: Codable, Hashable, Sendable {
                    /// Registration details about the buyer's organization.
                    public var companyDetails: Stripe.Clearable<CompanyDetails>?

                    public init(
                        companyDetails: Stripe.Clearable<CompanyDetails>? = nil
                    ) {
                        self.companyDetails = companyDetails
                    }

                    public struct CompanyDetails: Codable, Hashable, Sendable {
                        /// The address the company or entity is registered with.
                        public var registeredAddress: Stripe.Clearable<RegisteredAddress>?
                        /// Company or entity name.
                        public var registeredName: String?
                        /// The official registration number for the given registration type.
                        public var registrationNumber: String?
                        /// Type of registration the company or entity holds in their registered country.
                        public var registrationType: RegistrationType?
                        /// VAT ID number.
                        public var vat: String?

                        public init(
                            registeredAddress: Stripe.Clearable<RegisteredAddress>? = nil,
                            registeredName: String? = nil,
                            registrationNumber: String? = nil,
                            registrationType: RegistrationType? = nil,
                            vat: String? = nil
                        ) {
                            self.registeredAddress = registeredAddress
                            self.registeredName = registeredName
                            self.registrationNumber = registrationNumber
                            self.registrationType = registrationType
                            self.vat = vat
                        }

                        public enum RegistrationType: String, Codable, Hashable, Sendable {
                            case value = ""
                            case chEin = "ch_ein"
                            case deHrb = "de_hrb"
                            case dkCvr = "dk_cvr"
                            case esCif = "es_cif"
                            case fiTunnus = "fi_tunnus"
                            case frSiren = "fr_siren"
                            case frSiret = "fr_siret"
                            case itRea = "it_rea"
                            case nlKvk = "nl_kvk"
                            case noOrgNumber = "no_org_number"
                            case noPno = "no_pno"
                            case seOrgNumber = "se_org_number"
                            case sePno = "se_pno"
                            case ukCrn = "uk_crn"
                        }

                        public struct RegisteredAddress: Codable, Hashable, Sendable {
                            /// City, district, suburb, town, or village.
                            public var city: String?
                            /// Two-letter country code.
                            public var country: String?
                            /// Address line 1 (for example, street, PO Box, or company name).
                            public var line1: String?
                            /// Address line 2 (for example, apartment, suite, unit, or building).
                            public var line2: String?
                            /// ZIP or postal code.
                            public var postalCode: String?
                            /// State, county, province, or region.
                            public var state: String?

                            public init(
                                city: String? = nil,
                                country: String? = nil,
                                line1: String? = nil,
                                line2: String? = nil,
                                postalCode: String? = nil,
                                state: String? = nil
                            ) {
                                self.city = city
                                self.country = country
                                self.line1 = line1
                                self.line2 = line2
                                self.postalCode = postalCode
                                self.state = state
                            }
                        }
                    }
                }

                public struct Blik: Codable, Hashable, Sendable {
                    /// Configuration options for setting up a mandate.
                    public var mandateOptions: MandateOptions?

                    public init(
                        mandateOptions: MandateOptions? = nil
                    ) {
                        self.mandateOptions = mandateOptions
                    }

                    /// Configuration options for setting up a mandate.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// Date when the mandate expires and no further payments will be charged.
                        public var expiresAt: Date?

                        public init(
                            expiresAt: Date? = nil
                        ) {
                            self.expiresAt = expiresAt
                        }
                    }
                }

                public struct Card: Codable, Hashable, Sendable {
                    /// Configuration options for setting up an eMandate for cards issued in India.
                    public var mandateOptions: MandateOptions?
                    /// Selected network to process this Subscription on.
                    public var network: Network?
                    /// We strongly recommend that you rely on our SCA Engine to automatically prompt your customers for authentication based.
                    public var requestThreeDSecure: RequestThreeDSecure?

                    public init(
                        mandateOptions: MandateOptions? = nil,
                        network: Network? = nil,
                        requestThreeDSecure: RequestThreeDSecure? = nil
                    ) {
                        self.mandateOptions = mandateOptions
                        self.network = network
                        self.requestThreeDSecure = requestThreeDSecure
                    }

                    public enum Network: String, Codable, Hashable, Sendable {
                        case amex
                        case cartesBancaires = "cartes_bancaires"
                        case diners
                        case discover
                        case eftposAu = "eftpos_au"
                        case girocard
                        case interac
                        case jcb
                        case link
                        case mastercard
                        case unionpay
                        case unknown
                        case visa
                    }

                    public enum RequestThreeDSecure: String, Codable, Hashable, Sendable {
                        case `any`
                        case automatic
                        case challenge
                    }

                    /// Configuration options for setting up an eMandate for cards issued in India.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// Amount to be charged for future payments, specified in the presentment currency.
                        public var amount: Int?
                        /// One of `fixed` or `maximum`.
                        public var amountType: AmountType?
                        /// A description of the mandate or subscription that is meant to be displayed to the customer.
                        public var description: String?

                        public init(
                            amount: Int? = nil,
                            amountType: AmountType? = nil,
                            description: String? = nil
                        ) {
                            self.amount = amount
                            self.amountType = amountType
                            self.description = description
                        }

                        public enum AmountType: String, Codable, Hashable, Sendable {
                            case fixed
                            case maximum
                        }
                    }
                }

                public struct CustomerBalance: Codable, Hashable, Sendable {
                    /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
                    public var bankTransfer: BankTransfer?
                    /// The funding method type to be used when there are not enough funds in the customer balance.
                    public var fundingType: String?

                    public init(
                        bankTransfer: BankTransfer? = nil,
                        fundingType: String? = nil
                    ) {
                        self.bankTransfer = bankTransfer
                        self.fundingType = fundingType
                    }

                    /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
                    public struct BankTransfer: Codable, Hashable, Sendable {
                        /// Configuration for eu_bank_transfer funding type.
                        public var euBankTransfer: EuBankTransfer?
                        /// The bank transfer type that can be used for funding.
                        public var `type`: String?

                        public init(
                            euBankTransfer: EuBankTransfer? = nil,
                            `type`: String? = nil
                        ) {
                            self.euBankTransfer = euBankTransfer
                            self.`type` = `type`
                        }

                        /// Configuration for eu_bank_transfer funding type.
                        public struct EuBankTransfer: Codable, Hashable, Sendable {
                            /// The desired country code of the bank account information.
                            public var country: String

                            public init(
                                country: String
                            ) {
                                self.country = country
                            }
                        }
                    }
                }

                public struct Konbini: Codable, Hashable, Sendable {
                    public init() {}
                }

                public struct Payto: Codable, Hashable, Sendable {
                    /// Additional fields for Mandate creation.
                    public var mandateOptions: MandateOptions?

                    public init(
                        mandateOptions: MandateOptions? = nil
                    ) {
                        self.mandateOptions = mandateOptions
                    }

                    /// Additional fields for Mandate creation.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// The maximum amount that can be collected in a single invoice.
                        public var amount: Int?
                        /// The purpose for which payments are made.
                        public var purpose: Purpose?

                        public init(
                            amount: Int? = nil,
                            purpose: Purpose? = nil
                        ) {
                            self.amount = amount
                            self.purpose = purpose
                        }

                        public enum Purpose: String, Codable, Hashable, Sendable {
                            case dependantSupport = "dependant_support"
                            case government
                            case loan
                            case mortgage
                            case other
                            case pension
                            case personal
                            case retail
                            case salary
                            case tax
                            case utility
                        }
                    }
                }

                public struct Pix: Codable, Hashable, Sendable {
                    /// The number of seconds after PaymentIntent confirmation when the Pix expires (between 60 and 1209600, inclusive).
                    public var expiresAfterSeconds: Int?
                    /// Configuration options for setting up a mandate.
                    public var mandateOptions: MandateOptions?

                    public init(
                        expiresAfterSeconds: Int? = nil,
                        mandateOptions: MandateOptions? = nil
                    ) {
                        self.expiresAfterSeconds = expiresAfterSeconds
                        self.mandateOptions = mandateOptions
                    }

                    /// Configuration options for setting up a mandate.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// Amount to be charged for future payments.
                        public var amount: Int?
                        /// Determines if the amount includes the IOF tax.
                        public var amountIncludesIof: AmountIncludesIof?
                        /// Date when the mandate expires and no further payments will be charged, in `YYYY-MM-DD`.
                        public var endDate: String?
                        /// Schedule at which the future payments will be charged.
                        public var paymentSchedule: PaymentSchedule?

                        public init(
                            amount: Int? = nil,
                            amountIncludesIof: AmountIncludesIof? = nil,
                            endDate: String? = nil,
                            paymentSchedule: PaymentSchedule? = nil
                        ) {
                            self.amount = amount
                            self.amountIncludesIof = amountIncludesIof
                            self.endDate = endDate
                            self.paymentSchedule = paymentSchedule
                        }

                        public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                            case always
                            case never
                        }

                        public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                            case halfyearly
                            case monthly
                            case quarterly
                            case weekly
                            case yearly
                        }
                    }
                }

                public struct SepaDebit: Codable, Hashable, Sendable {
                    public init() {}
                }

                public struct Upi: Codable, Hashable, Sendable {
                    /// Configuration options for setting up an eMandate.
                    public var mandateOptions: MandateOptions?

                    public init(
                        mandateOptions: MandateOptions? = nil
                    ) {
                        self.mandateOptions = mandateOptions
                    }

                    /// Configuration options for setting up an eMandate.
                    public struct MandateOptions: Codable, Hashable, Sendable {
                        /// Amount to be charged for future payments.
                        public var amount: Int?
                        /// One of `fixed` or `maximum`.
                        public var amountType: AmountType?
                        /// A description of the mandate or subscription that is meant to be displayed to the customer.
                        public var description: String?
                        /// End date of the mandate or subscription.
                        public var endDate: Date?

                        public init(
                            amount: Int? = nil,
                            amountType: AmountType? = nil,
                            description: String? = nil,
                            endDate: Date? = nil
                        ) {
                            self.amount = amount
                            self.amountType = amountType
                            self.description = description
                            self.endDate = endDate
                        }

                        public enum AmountType: String, Codable, Hashable, Sendable {
                            case fixed
                            case maximum
                        }
                    }
                }

                public struct UsBankAccount: Codable, Hashable, Sendable {
                    /// Additional fields for Financial Connections Session creation.
                    public var financialConnections: FinancialConnections?
                    /// Verification method for the intent.
                    public var verificationMethod: VerificationMethod?

                    public init(
                        financialConnections: FinancialConnections? = nil,
                        verificationMethod: VerificationMethod? = nil
                    ) {
                        self.financialConnections = financialConnections
                        self.verificationMethod = verificationMethod
                    }

                    public enum VerificationMethod: String, Codable, Hashable, Sendable {
                        case automatic
                        case instant
                        case microdeposits
                    }

                    /// Additional fields for Financial Connections Session creation.
                    public struct FinancialConnections: Codable, Hashable, Sendable {
                        /// Provide filters for the linked accounts that the customer can select for the payment method.
                        public var filters: Filters?
                        /// The list of permissions to request.
                        public var permissions: [Permissions]?
                        /// List of data features that you would like to retrieve upon account creation.
                        public var prefetch: [Prefetch]?

                        public init(
                            filters: Filters? = nil,
                            permissions: [Permissions]? = nil,
                            prefetch: [Prefetch]? = nil
                        ) {
                            self.filters = filters
                            self.permissions = permissions
                            self.prefetch = prefetch
                        }

                        public enum Permissions: String, Codable, Hashable, Sendable {
                            case balances
                            case ownership
                            case paymentMethod = "payment_method"
                            case transactions
                        }

                        public enum Prefetch: String, Codable, Hashable, Sendable {
                            case balances
                            case ownership
                            case transactions
                        }

                        /// Provide filters for the linked accounts that the customer can select for the payment method.
                        public struct Filters: Codable, Hashable, Sendable {
                            /// The account subcategories to use to filter for selectable accounts.
                            public var accountSubcategories: [AccountSubcategories]?

                            public init(
                                accountSubcategories: [AccountSubcategories]? = nil
                            ) {
                                self.accountSubcategories = accountSubcategories
                            }

                            public enum AccountSubcategories: String, Codable, Hashable, Sendable {
                                case checking
                                case savings
                            }
                        }
                    }
                }
            }
        }

        public struct PendingInvoiceItemInterval: Codable, Hashable, Sendable {
            /// Specifies invoicing frequency.
            public var interval: Interval
            /// The number of intervals between invoices.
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

        /// Unix timestamp representing the end of the trial period the customer will get before being charged for the first time.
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

        /// Settings related to subscription trials.
        public struct TrialSettings: Codable, Hashable, Sendable {
            /// Defines how the subscription should behave when the user's free trial ends.
            public var endBehavior: EndBehavior

            public init(
                endBehavior: EndBehavior
            ) {
                self.endBehavior = endBehavior
            }

            /// Defines how the subscription should behave when the user's free trial ends.
            public struct EndBehavior: Codable, Hashable, Sendable {
                /// Indicates how the subscription's billing cycle anchor is reset when a trial ends.
                public var billingCycleAnchor: BillingCycleAnchor?
                /// Indicates how the subscription should change when the trial ends if the user did not provide a payment method.
                public var missingPaymentMethod: MissingPaymentMethod?

                public init(
                    billingCycleAnchor: BillingCycleAnchor? = nil,
                    missingPaymentMethod: MissingPaymentMethod? = nil
                ) {
                    self.billingCycleAnchor = billingCycleAnchor
                    self.missingPaymentMethod = missingPaymentMethod
                }

                public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                    case now
                    case unchanged
                }

                public enum MissingPaymentMethod: String, Codable, Hashable, Sendable {
                    case cancel
                    case createInvoice = "create_invoice"
                    case pause
                }
            }
        }
    }

    public typealias Response = Stripe.Billing.Subscription
}
