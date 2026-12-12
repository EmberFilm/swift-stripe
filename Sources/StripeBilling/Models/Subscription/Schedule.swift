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

extension Stripe.Billing.Subscription {
    /// A subscription schedule allows you to create and manage the lifecycle of a subscription by predefining expected.
    public struct Schedule: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// ID of the Connect Application that created the schedule.
        @Expandable<Stripe.Ref.Application> public var application: String?
        public var billingMode: Stripe.Shared.BillingMode?
        /// Time at which the subscription schedule was canceled.
        public var canceledAt: Date?
        /// Time at which the subscription schedule was completed.
        public var completedAt: Date?
        /// Time at which the object was created.
        public var created: Date?
        /// Object representing the start and end dates for the current phase of the subscription schedule, if it is `active`.
        public var currentPhase: CurrentPhase?
        /// ID of the customer who owns the subscription schedule.
        @Expandable<Stripe.Ref.Customer> public var customer: String?
        /// ID of the account who owns the subscription schedule.
        public var customerAccount: String?
        public var defaultSettings: DefaultSettings?
        /// Behavior of the subscription schedule and underlying subscription when it ends.
        public var endBehavior: EndBehavior?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The pause schedules for this subscription schedule.
        public var pauseSchedules: [PauseSchedules]?
        /// Configuration for the subscription schedule's phases.
        public var phases: [Phases]?
        /// Time at which the subscription schedule was released.
        public var releasedAt: Date?
        /// ID of the subscription once managed by the subscription schedule (if it is released).
        public var releasedSubscription: String?
        /// The present status of the subscription schedule.
        public var status: Status?
        /// ID of the subscription managed by the subscription schedule.
        @Expandable<Stripe.Ref.Subscription> public var subscription: String?
        /// ID of the test clock this subscription schedule belongs to.
        @Expandable<Stripe.Ref.TestHelpersTestClock> public var testClock: String?

        public init(
            id: ID,
            object: String,
            application: String? = nil,
            billingMode: Stripe.Shared.BillingMode? = nil,
            canceledAt: Date? = nil,
            completedAt: Date? = nil,
            created: Date? = nil,
            currentPhase: CurrentPhase? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            defaultSettings: DefaultSettings? = nil,
            endBehavior: EndBehavior? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            pauseSchedules: [PauseSchedules]? = nil,
            phases: [Phases]? = nil,
            releasedAt: Date? = nil,
            releasedSubscription: String? = nil,
            status: Status? = nil,
            subscription: String? = nil,
            testClock: String? = nil
        ) {
            self.id = id
            self.object = object
            self._application = Expandable(id: application)
            self.billingMode = billingMode
            self.canceledAt = canceledAt
            self.completedAt = completedAt
            self.created = created
            self.currentPhase = currentPhase
            self._customer = Expandable(id: customer)
            self.customerAccount = customerAccount
            self.defaultSettings = defaultSettings
            self.endBehavior = endBehavior
            self.livemode = livemode
            self.metadata = metadata
            self.pauseSchedules = pauseSchedules
            self.phases = phases
            self.releasedAt = releasedAt
            self.releasedSubscription = releasedSubscription
            self.status = status
            self._subscription = Expandable(id: subscription)
            self._testClock = Expandable(id: testClock)
        }

        /// Behavior of the subscription schedule and underlying subscription when it ends.
        public enum EndBehavior: String, Codable, Hashable, Sendable {
            case cancel
            case none
            case release
            case renew
        }

        /// The present status of the subscription schedule.
        public enum Status: String, Codable, Hashable, Sendable {
            case active
            case canceled
            case completed
            case notStarted = "not_started"
            case released
        }

        public struct CurrentPhase: Codable, Hashable, Sendable {
            /// The end of this phase of the subscription schedule.
            public var endDate: Date?
            /// The start of this phase of the subscription schedule.
            public var startDate: Date?

            public init(
                endDate: Date? = nil,
                startDate: Date? = nil
            ) {
                self.endDate = endDate
                self.startDate = startDate
            }
        }

        public struct DefaultSettings: Codable, Hashable, Sendable {
            /// A non-negative decimal between 0 and 100, with at most two decimal places.
            public var applicationFeePercent: Double?
            public var automaticTax: AutomaticTax?
            /// Possible values are `phase_start` or `automatic`.
            public var billingCycleAnchor: BillingCycleAnchor?
            /// Define thresholds at which an invoice will be sent, and the subscription advanced to a new billing period.
            public var billingThresholds: Stripe.Shared.BillingThresholds?
            /// Either `charge_automatically`, or `send_invoice`.
            public var collectionMethod: CollectionMethod?
            /// ID of the default payment method for the subscription schedule.
            @Expandable<Stripe.Ref.PaymentMethod> public var defaultPaymentMethod: String?
            /// Subscription description, meant to be displayable to the customer.
            public var description: String?
            public var invoiceSettings: InvoiceSettings?
            /// The account (if any) the charge was made on behalf of for charges associated with the schedule's subscription.
            @Expandable<Stripe.Ref.Account> public var onBehalfOf: String?
            /// The account (if any) the associated subscription's payments will be attributed to for tax reporting, and where funds.
            public var transferData: Stripe.Shared.TransferData?

            public init(
                applicationFeePercent: Double? = nil,
                automaticTax: AutomaticTax? = nil,
                billingCycleAnchor: BillingCycleAnchor? = nil,
                billingThresholds: Stripe.Shared.BillingThresholds? = nil,
                collectionMethod: CollectionMethod? = nil,
                defaultPaymentMethod: String? = nil,
                description: String? = nil,
                invoiceSettings: InvoiceSettings? = nil,
                onBehalfOf: String? = nil,
                transferData: Stripe.Shared.TransferData? = nil
            ) {
                self.applicationFeePercent = applicationFeePercent
                self.automaticTax = automaticTax
                self.billingCycleAnchor = billingCycleAnchor
                self.billingThresholds = billingThresholds
                self.collectionMethod = collectionMethod
                self._defaultPaymentMethod = Expandable(id: defaultPaymentMethod)
                self.description = description
                self.invoiceSettings = invoiceSettings
                self._onBehalfOf = Expandable(id: onBehalfOf)
                self.transferData = transferData
            }

            /// Possible values are `phase_start` or `automatic`.
            public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                case automatic
                case phaseStart = "phase_start"
            }

            /// Either `charge_automatically`, or `send_invoice`.
            public enum CollectionMethod: String, Codable, Hashable, Sendable {
                case chargeAutomatically = "charge_automatically"
                case sendInvoice = "send_invoice"
            }

            public struct AutomaticTax: Codable, Hashable, Sendable {
                /// If Stripe disabled automatic tax, this enum describes why.
                public var disabledReason: String?
                /// Whether Stripe automatically computes tax on invoices created during this phase.
                public var enabled: Bool?
                /// The account that's liable for tax.
                public var liability: Stripe.Shared.ConnectAccountReference?

                public init(
                    disabledReason: String? = nil,
                    enabled: Bool? = nil,
                    liability: Stripe.Shared.ConnectAccountReference? = nil
                ) {
                    self.disabledReason = disabledReason
                    self.enabled = enabled
                    self.liability = liability
                }
            }

            public struct InvoiceSettings: Codable, Hashable, Sendable {
                /// The account tax IDs associated with the subscription schedule.
                @ExpandableCollection<Stripe.Ref.TaxId> public var accountTaxIds: [String]?
                /// A list of up to 4 custom fields to be displayed on the invoice.
                public var customFields: [Stripe.Shared.CustomFields]?
                /// Number of days within which a customer must pay invoices generated by this subscription schedule.
                public var daysUntilDue: Int?
                /// An arbitrary string attached to the object.
                public var description: String?
                /// Footer to be displayed on the invoice.
                public var footer: String?
                public var issuer: Stripe.Shared.ConnectAccountReference?

                public init(
                    accountTaxIds: [String]? = nil,
                    customFields: [Stripe.Shared.CustomFields]? = nil,
                    daysUntilDue: Int? = nil,
                    description: String? = nil,
                    footer: String? = nil,
                    issuer: Stripe.Shared.ConnectAccountReference? = nil
                ) {
                    self._accountTaxIds = ExpandableCollection(ids: accountTaxIds)
                    self.customFields = customFields
                    self.daysUntilDue = daysUntilDue
                    self.description = description
                    self.footer = footer
                    self.issuer = issuer
                }
            }
        }

        public struct PauseSchedules: Codable, Hashable, Sendable {
            /// A unique identifier for this pause schedule.
            public var key: String?
            public var pause: Pause?
            /// Details about when and how the subscription resumes.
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

            public struct Pause: Codable, Hashable, Sendable {
                /// Time at which the subscription pauses.
                public var pauseAt: Date?
                /// Settings controlling billing behavior during the pause.
                public var settings: Settings?
                public var status: Status?

                public init(
                    pauseAt: Date? = nil,
                    settings: Settings? = nil,
                    status: Status? = nil
                ) {
                    self.pauseAt = pauseAt
                    self.settings = settings
                    self.status = status
                }

                public struct Settings: Codable, Hashable, Sendable {
                    public var billFor: BillFor?
                    /// Determines how to handle debits and credits when pausing.
                    public var invoicingBehavior: InvoicingBehavior?
                    /// The type of pause settings.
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

                    /// Determines how to handle debits and credits when pausing.
                    public enum InvoicingBehavior: String, Codable, Hashable, Sendable {
                        case invoice
                        case pendingInvoiceItem = "pending_invoice_item"
                    }

                    public struct BillFor: Codable, Hashable, Sendable {
                        public var outstandingUsageThrough: OutstandingUsageThrough?
                        public var unusedTimeFrom: UnusedTimeFrom?

                        public init(
                            outstandingUsageThrough: OutstandingUsageThrough? = nil,
                            unusedTimeFrom: UnusedTimeFrom? = nil
                        ) {
                            self.outstandingUsageThrough = outstandingUsageThrough
                            self.unusedTimeFrom = unusedTimeFrom
                        }

                        public struct OutstandingUsageThrough: Codable, Hashable, Sendable {
                            /// The type of outstanding usage billing behavior.
                            public var `type`: Type?

                            public init(
                                `type`: Type? = nil
                            ) {
                                self.`type` = `type`
                            }

                            /// The type of outstanding usage billing behavior.
                            public enum `Type`: String, Codable, Hashable, Sendable {
                                case none
                                case pauseAt = "pause_at"
                            }
                        }

                        public struct UnusedTimeFrom: Codable, Hashable, Sendable {
                            /// The type of unused time credit behavior.
                            public var `type`: Type?

                            public init(
                                `type`: Type? = nil
                            ) {
                                self.`type` = `type`
                            }

                            /// The type of unused time credit behavior.
                            public enum `Type`: String, Codable, Hashable, Sendable {
                                case itemCurrentPeriodStart = "item_current_period_start"
                                case none
                                case pauseAt = "pause_at"
                            }
                        }
                    }
                }

                public struct Status: Codable, Hashable, Sendable {
                    public var error: Error?
                    /// The lifecycle state of the pause operation.
                    public var `type`: Type?

                    public init(
                        error: Error? = nil,
                        `type`: Type? = nil
                    ) {
                        self.error = error
                        self.`type` = `type`
                    }

                    /// The lifecycle state of the pause operation.
                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case error
                        case scheduled
                        case succeeded
                    }

                    public struct Error: Codable, Hashable, Sendable {
                        /// A machine-readable error code.
                        public var code: String?
                        /// A description of the error.
                        public var message: String?

                        public init(
                            code: String? = nil,
                            message: String? = nil
                        ) {
                            self.code = code
                            self.message = message
                        }
                    }
                }
            }

            public struct Resume: Codable, Hashable, Sendable {
                /// Time at which the subscription resumes.
                public var resumeAt: Date?
                public var settings: Settings?
                public var status: Status?

                public init(
                    resumeAt: Date? = nil,
                    settings: Settings? = nil,
                    status: Status? = nil
                ) {
                    self.resumeAt = resumeAt
                    self.settings = settings
                    self.status = status
                }

                public struct Settings: Codable, Hashable, Sendable {
                    /// The billing cycle anchor that applies when the subscription is resumed.
                    public var billingCycleAnchor: BillingCycleAnchor?
                    /// Controls whether Stripe attempts payment on the resumption invoice and how that affects the subscription's status.
                    public var paymentBehavior: PaymentBehavior?
                    /// Determines how to handle prorations resulting from the billing_cycle_anchor change on resume.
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

                    /// The billing cycle anchor that applies when the subscription is resumed.
                    public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                        case resumeAt = "resume_at"
                        case unchanged
                    }

                    /// Controls whether Stripe attempts payment on the resumption invoice and how that affects the subscription's status.
                    public enum PaymentBehavior: String, Codable, Hashable, Sendable {
                        case resumeOnPaymentAttempt = "resume_on_payment_attempt"
                        case resumeOnPaymentSuccess = "resume_on_payment_success"
                    }

                    /// Determines how to handle prorations resulting from the billing_cycle_anchor change on resume.
                    public enum ProrationBehavior: String, Codable, Hashable, Sendable {
                        case alwaysInvoice = "always_invoice"
                        case createProrations = "create_prorations"
                        case none
                    }
                }

                public struct Status: Codable, Hashable, Sendable {
                    public var error: Error?
                    /// The lifecycle state of the resume operation.
                    public var `type`: Type?

                    public init(
                        error: Error? = nil,
                        `type`: Type? = nil
                    ) {
                        self.error = error
                        self.`type` = `type`
                    }

                    /// The lifecycle state of the resume operation.
                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case error
                        case pending
                        case requiresAction = "requires_action"
                        case scheduled
                        case succeeded
                    }

                    public struct Error: Codable, Hashable, Sendable {
                        /// A machine-readable error code.
                        public var code: String?
                        /// A description of the error.
                        public var message: String?

                        public init(
                            code: String? = nil,
                            message: String? = nil
                        ) {
                            self.code = code
                            self.message = message
                        }
                    }
                }
            }
        }

        /// A phase describes the plans, coupon, and trialing status of a subscription for a predefined time period.
        public struct Phases: Codable, Hashable, Sendable {
            /// A list of prices and quantities that will generate invoice items appended to the next invoice for this phase.
            public var addInvoiceItems: [AddInvoiceItems]?
            /// A non-negative decimal between 0 and 100, with at most two decimal places.
            public var applicationFeePercent: Double?
            public var automaticTax: AutomaticTax?
            /// Possible values are `phase_start` or `automatic`.
            public var billingCycleAnchor: BillingCycleAnchor?
            /// Define thresholds at which an invoice will be sent, and the subscription advanced to a new billing period.
            public var billingThresholds: Stripe.Shared.BillingThresholds?
            /// Either `charge_automatically`, or `send_invoice`.
            public var collectionMethod: CollectionMethod?
            /// Three-letter ISO currency code, in lowercase.
            public var currency: Stripe.Currency?
            /// ID of the default payment method for the subscription schedule.
            @Expandable<Stripe.Ref.PaymentMethod> public var defaultPaymentMethod: String?
            /// The default tax rates to apply to the subscription during this phase of the subscription schedule.
            public var defaultTaxRates: [Stripe.Tax.Rate]?
            /// Subscription description, meant to be displayable to the customer.
            public var description: String?
            /// The stackable discounts that will be applied to the subscription on this phase.
            public var discounts: [Discounts]?
            /// The end of this phase of the subscription schedule.
            public var endDate: Date?
            /// The invoice settings applicable during this phase.
            public var invoiceSettings: InvoiceSettings?
            /// Subscription items to configure the subscription to during this phase of the subscription schedule.
            public var items: [Items]?
            /// Set of key-value pairs that you can attach to a phase.
            public var metadata: [String: String]?
            /// The account (if any) the charge was made on behalf of for charges associated with the schedule's subscription.
            @Expandable<Stripe.Ref.Account> public var onBehalfOf: String?
            /// When transitioning phases, controls how prorations are handled (if any).
            public var prorationBehavior: ProrationBehavior?
            /// The start of this phase of the subscription schedule.
            public var startDate: Date?
            /// The account (if any) the associated subscription's payments will be attributed to for tax reporting, and where funds.
            public var transferData: Stripe.Shared.TransferData?
            /// If set to true the entire phase is counted as a trial and the customer will not be charged for any fees.
            public var trial: Bool?
            /// When the trial ends within the phase.
            public var trialEnd: Date?

            public init(
                addInvoiceItems: [AddInvoiceItems]? = nil,
                applicationFeePercent: Double? = nil,
                automaticTax: AutomaticTax? = nil,
                billingCycleAnchor: BillingCycleAnchor? = nil,
                billingThresholds: Stripe.Shared.BillingThresholds? = nil,
                collectionMethod: CollectionMethod? = nil,
                currency: Stripe.Currency? = nil,
                defaultPaymentMethod: String? = nil,
                defaultTaxRates: [Stripe.Tax.Rate]? = nil,
                description: String? = nil,
                discounts: [Discounts]? = nil,
                endDate: Date? = nil,
                invoiceSettings: InvoiceSettings? = nil,
                items: [Items]? = nil,
                metadata: [String: String]? = nil,
                onBehalfOf: String? = nil,
                prorationBehavior: ProrationBehavior? = nil,
                startDate: Date? = nil,
                transferData: Stripe.Shared.TransferData? = nil,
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
                self._defaultPaymentMethod = Expandable(id: defaultPaymentMethod)
                self.defaultTaxRates = defaultTaxRates
                self.description = description
                self.discounts = discounts
                self.endDate = endDate
                self.invoiceSettings = invoiceSettings
                self.items = items
                self.metadata = metadata
                self._onBehalfOf = Expandable(id: onBehalfOf)
                self.prorationBehavior = prorationBehavior
                self.startDate = startDate
                self.transferData = transferData
                self.trial = trial
                self.trialEnd = trialEnd
            }

            /// Possible values are `phase_start` or `automatic`.
            public enum BillingCycleAnchor: String, Codable, Hashable, Sendable {
                case automatic
                case phaseStart = "phase_start"
            }

            /// Either `charge_automatically`, or `send_invoice`.
            public enum CollectionMethod: String, Codable, Hashable, Sendable {
                case chargeAutomatically = "charge_automatically"
                case sendInvoice = "send_invoice"
            }

            /// When transitioning phases, controls how prorations are handled (if any).
            public enum ProrationBehavior: String, Codable, Hashable, Sendable {
                case alwaysInvoice = "always_invoice"
                case createProrations = "create_prorations"
                case none
            }

            /// An Add Invoice Item describes the prices and quantities that will be added as pending invoice items when entering a.
            public struct AddInvoiceItems: Codable, Hashable, Sendable {
                /// Controls whether discounts apply to this invoice item.
                public var discountable: Bool?
                /// The stackable discounts that will be applied to the item.
                public var discounts: [Discounts]?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: [String: String]?
                public var period: Period?
                /// ID of the price used to generate the invoice item.
                @Expandable<Stripe.Ref.Price> public var price: String?
                /// The quantity of the invoice item.
                public var quantity: Int?
                /// The tax rates which apply to the item.
                public var taxRates: [Stripe.Tax.Rate]?

                public init(
                    discountable: Bool? = nil,
                    discounts: [Discounts]? = nil,
                    metadata: [String: String]? = nil,
                    period: Period? = nil,
                    price: String? = nil,
                    quantity: Int? = nil,
                    taxRates: [Stripe.Tax.Rate]? = nil
                ) {
                    self.discountable = discountable
                    self.discounts = discounts
                    self.metadata = metadata
                    self.period = period
                    self._price = Expandable(id: price)
                    self.quantity = quantity
                    self.taxRates = taxRates
                }

                public struct Discounts: Codable, Hashable, Sendable {
                    /// ID of the coupon to create a new discount for.
                    @Expandable<Stripe.Ref.Coupon> public var coupon: String?
                    /// ID of an existing discount on the object (or one of its ancestors) to reuse.
                    @Expandable<Stripe.Ref.Discount> public var discount: String?
                    /// ID of the promotion code to create a new discount for.
                    @Expandable<Stripe.Ref.PromotionCode> public var promotionCode: String?

                    public init(
                        coupon: String? = nil,
                        discount: String? = nil,
                        promotionCode: String? = nil
                    ) {
                        self._coupon = Expandable(id: coupon)
                        self._discount = Expandable(id: discount)
                        self._promotionCode = Expandable(id: promotionCode)
                    }
                }

                public struct Period: Codable, Hashable, Sendable {
                    public var end: End?
                    public var start: Start?

                    public init(
                        end: End? = nil,
                        start: Start? = nil
                    ) {
                        self.end = end
                        self.start = start
                    }

                    public struct End: Codable, Hashable, Sendable {
                        /// A precise Unix timestamp for the end of the invoice item period.
                        public var timestamp: Date?
                        /// Select how to calculate the end of the invoice item period.
                        public var `type`: Type?

                        public init(
                            timestamp: Date? = nil,
                            `type`: Type? = nil
                        ) {
                            self.timestamp = timestamp
                            self.`type` = `type`
                        }

                        /// Select how to calculate the end of the invoice item period.
                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case minItemPeriodEnd = "min_item_period_end"
                            case phaseEnd = "phase_end"
                            case timestamp
                        }
                    }

                    public struct Start: Codable, Hashable, Sendable {
                        /// A precise Unix timestamp for the start of the invoice item period.
                        public var timestamp: Date?
                        /// Select how to calculate the start of the invoice item period.
                        public var `type`: Type?

                        public init(
                            timestamp: Date? = nil,
                            `type`: Type? = nil
                        ) {
                            self.timestamp = timestamp
                            self.`type` = `type`
                        }

                        /// Select how to calculate the start of the invoice item period.
                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case maxItemPeriodStart = "max_item_period_start"
                            case phaseStart = "phase_start"
                            case timestamp
                        }
                    }
                }
            }

            public struct AutomaticTax: Codable, Hashable, Sendable {
                /// If Stripe disabled automatic tax, this enum describes why.
                public var disabledReason: String?
                /// Whether Stripe automatically computes tax on invoices created during this phase.
                public var enabled: Bool?
                /// The account that's liable for tax.
                public var liability: Stripe.Shared.ConnectAccountReference?

                public init(
                    disabledReason: String? = nil,
                    enabled: Bool? = nil,
                    liability: Stripe.Shared.ConnectAccountReference? = nil
                ) {
                    self.disabledReason = disabledReason
                    self.enabled = enabled
                    self.liability = liability
                }
            }

            public struct Discounts: Codable, Hashable, Sendable {
                /// ID of the coupon to create a new discount for.
                @Expandable<Stripe.Ref.Coupon> public var coupon: String?
                /// ID of an existing discount on the object (or one of its ancestors) to reuse.
                @Expandable<Stripe.Ref.Discount> public var discount: String?
                /// ID of the promotion code to create a new discount for.
                @Expandable<Stripe.Ref.PromotionCode> public var promotionCode: String?

                public init(
                    coupon: String? = nil,
                    discount: String? = nil,
                    promotionCode: String? = nil
                ) {
                    self._coupon = Expandable(id: coupon)
                    self._discount = Expandable(id: discount)
                    self._promotionCode = Expandable(id: promotionCode)
                }
            }

            public struct InvoiceSettings: Codable, Hashable, Sendable {
                /// The account tax IDs associated with this phase of the subscription schedule.
                @ExpandableCollection<Stripe.Ref.TaxId> public var accountTaxIds: [String]?
                /// A list of up to 4 custom fields to be displayed on the invoice.
                public var customFields: [Stripe.Shared.CustomFields]?
                /// Number of days within which a customer must pay invoices generated by this subscription schedule.
                public var daysUntilDue: Int?
                /// An arbitrary string attached to the object.
                public var description: String?
                /// Footer to be displayed on the invoice.
                public var footer: String?
                /// The connected account that issues the invoice.
                public var issuer: Stripe.Shared.ConnectAccountReference?

                public init(
                    accountTaxIds: [String]? = nil,
                    customFields: [Stripe.Shared.CustomFields]? = nil,
                    daysUntilDue: Int? = nil,
                    description: String? = nil,
                    footer: String? = nil,
                    issuer: Stripe.Shared.ConnectAccountReference? = nil
                ) {
                    self._accountTaxIds = ExpandableCollection(ids: accountTaxIds)
                    self.customFields = customFields
                    self.daysUntilDue = daysUntilDue
                    self.description = description
                    self.footer = footer
                    self.issuer = issuer
                }
            }

            /// A phase item describes the price and quantity of a phase.
            public struct Items: Codable, Hashable, Sendable {
                /// Define thresholds at which an invoice will be sent, and the related subscription advanced to a new billing period.
                public var billingThresholds: Stripe.Shared.SubscriptionItemBillingThresholds?
                /// The discounts applied to the subscription item.
                public var discounts: [Discounts]?
                /// Set of key-value pairs that you can attach to an item.
                public var metadata: [String: String]?
                /// ID of the plan to which the customer should be subscribed.
                @Expandable<Stripe.Ref.Plan> public var plan: String?
                /// ID of the price to which the customer should be subscribed.
                @Expandable<Stripe.Ref.Price> public var price: String?
                /// Quantity of the plan to which the customer should be subscribed.
                public var quantity: Int?
                /// The tax rates which apply to this `phase_item`.
                public var taxRates: [Stripe.Tax.Rate]?

                public init(
                    billingThresholds: Stripe.Shared.SubscriptionItemBillingThresholds? = nil,
                    discounts: [Discounts]? = nil,
                    metadata: [String: String]? = nil,
                    plan: String? = nil,
                    price: String? = nil,
                    quantity: Int? = nil,
                    taxRates: [Stripe.Tax.Rate]? = nil
                ) {
                    self.billingThresholds = billingThresholds
                    self.discounts = discounts
                    self.metadata = metadata
                    self._plan = Expandable(id: plan)
                    self._price = Expandable(id: price)
                    self.quantity = quantity
                    self.taxRates = taxRates
                }

                public struct Discounts: Codable, Hashable, Sendable {
                    /// ID of the coupon to create a new discount for.
                    @Expandable<Stripe.Ref.Coupon> public var coupon: String?
                    /// ID of an existing discount on the object (or one of its ancestors) to reuse.
                    @Expandable<Stripe.Ref.Discount> public var discount: String?
                    /// ID of the promotion code to create a new discount for.
                    @Expandable<Stripe.Ref.PromotionCode> public var promotionCode: String?

                    public init(
                        coupon: String? = nil,
                        discount: String? = nil,
                        promotionCode: String? = nil
                    ) {
                        self._coupon = Expandable(id: coupon)
                        self._discount = Expandable(id: discount)
                        self._promotionCode = Expandable(id: promotionCode)
                    }
                }
            }
        }
    }
}

extension Stripe.Ref.SubscriptionSchedule: Stripe.ResourceReference {
    public typealias Model = Stripe.Billing.Subscription.Schedule
}
