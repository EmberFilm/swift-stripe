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
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Customers {
    /// This object represents a customer of your business.
    public struct Customer: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The customer's billing address.
        public var address: Address?
        /// The current balance, if any, that's stored on the customer in their default currency.
        public var balance: Int?
        /// The customer's business name.
        public var businessName: String?
        /// The current funds being held by Stripe on behalf of the customer.
        @Boxed public var cashBalance: Stripe.Customers.CustomerCashBalance?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO code for the currency the customer can be charged in for recurring billing purposes.
        public var currency: String?
        /// The ID of an Account representing a customer.
        public var customerAccount: String?
        /// ID of the default payment source for the customer.
        @Expandable<Stripe.Ref.PaymentSource> public var defaultSource: String?
        /// Tracks the most recent state change on any invoice belonging to the customer.
        public var delinquent: Bool?
        /// An arbitrary string attached to the object.
        public var description: String?
        /// Describes the current discount active on the customer, if there is one.
        @Boxed public var discount: Stripe.Products.Discount?
        /// The customer's email address.
        public var email: String?
        /// The customer's individual name.
        public var individualName: String?
        /// The current multi-currency balances, if any, that's stored on the customer.
        public var invoiceCreditBalance: [String: Int]?
        /// The prefix for the customer used to generate unique invoice numbers.
        public var invoicePrefix: String?
        public var invoiceSettings: InvoiceSettings?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The customer's full name or business name.
        public var name: String?
        /// The suffix of the customer's next invoice number (for example, 0001).
        public var nextInvoiceSequence: Int?
        /// The customer's phone number.
        public var phone: String?
        /// The customer's preferred locales (languages), ordered by preference.
        public var preferredLocales: [String]?
        /// Mailing and shipping address for the customer.
        public var shipping: ShippingLabel?
        /// The customer's payment sources, if any.
        public var sources: Sources?
        /// The customer's current subscriptions, if any.
        public var subscriptions: Subscriptions?
        public var tax: Tax?
        /// Describes the customer's tax exemption status, which is `none`, `exempt`, or `reverse`.
        public var taxExempt: TaxExempt?
        /// The customer's tax IDs.
        public var taxIds: TaxIds?
        /// ID of the test clock that this customer belongs to.
        @Expandable<Stripe.Ref.TestHelpersTestClock> public var testClock: String?

        public init(
            id: ID,
            object: String,
            address: Address? = nil,
            balance: Int? = nil,
            businessName: String? = nil,
            cashBalance: Stripe.Customers.CustomerCashBalance? = nil,
            created: Date? = nil,
            currency: String? = nil,
            customerAccount: String? = nil,
            defaultSource: String? = nil,
            delinquent: Bool? = nil,
            description: String? = nil,
            discount: Stripe.Products.Discount? = nil,
            email: String? = nil,
            individualName: String? = nil,
            invoiceCreditBalance: [String: Int]? = nil,
            invoicePrefix: String? = nil,
            invoiceSettings: InvoiceSettings? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            nextInvoiceSequence: Int? = nil,
            phone: String? = nil,
            preferredLocales: [String]? = nil,
            shipping: ShippingLabel? = nil,
            sources: Sources? = nil,
            subscriptions: Subscriptions? = nil,
            tax: Tax? = nil,
            taxExempt: TaxExempt? = nil,
            taxIds: TaxIds? = nil,
            testClock: String? = nil
        ) {
            self.id = id
            self.object = object
            self.address = address
            self.balance = balance
            self.businessName = businessName
            self._cashBalance = Boxed(wrappedValue: cashBalance)
            self.created = created
            self.currency = currency
            self.customerAccount = customerAccount
            self._defaultSource = Expandable(id: defaultSource)
            self.delinquent = delinquent
            self.description = description
            self._discount = Boxed(wrappedValue: discount)
            self.email = email
            self.individualName = individualName
            self.invoiceCreditBalance = invoiceCreditBalance
            self.invoicePrefix = invoicePrefix
            self.invoiceSettings = invoiceSettings
            self.livemode = livemode
            self.metadata = metadata
            self.name = name
            self.nextInvoiceSequence = nextInvoiceSequence
            self.phone = phone
            self.preferredLocales = preferredLocales
            self.shipping = shipping
            self.sources = sources
            self.subscriptions = subscriptions
            self.tax = tax
            self.taxExempt = taxExempt
            self.taxIds = taxIds
            self._testClock = Expandable(id: testClock)
        }

        /// Describes the customer's tax exemption status, which is `none`, `exempt`, or `reverse`.
        public enum TaxExempt: String, Codable, Hashable, Sendable {
            case exempt
            case none
            case reverse
        }

        public struct InvoiceSettings: Codable, Hashable, Sendable {
            /// Default custom fields to be displayed on invoices for this customer.
            public var customFields: [Stripe.Shared.CustomFields]?
            /// ID of a payment method that's attached to the customer, to be used as the customer's default payment method for.
            @Expandable<Stripe.Ref.PaymentMethod> public var defaultPaymentMethod: String?
            /// Default footer to be displayed on invoices for this customer.
            public var footer: String?
            /// Default options for invoice PDF rendering for this customer.
            public var renderingOptions: RenderingOptions?

            public init(
                customFields: [Stripe.Shared.CustomFields]? = nil,
                defaultPaymentMethod: String? = nil,
                footer: String? = nil,
                renderingOptions: RenderingOptions? = nil
            ) {
                self.customFields = customFields
                self._defaultPaymentMethod = Expandable(id: defaultPaymentMethod)
                self.footer = footer
                self.renderingOptions = renderingOptions
            }

            public struct RenderingOptions: Codable, Hashable, Sendable {
                /// How line-item prices and amounts will be displayed with respect to tax on invoice PDFs.
                public var amountTaxDisplay: String?
                /// ID of the invoice rendering template to be used for this customer's invoices.
                public var template: String?

                public init(
                    amountTaxDisplay: String? = nil,
                    template: String? = nil
                ) {
                    self.amountTaxDisplay = amountTaxDisplay
                    self.template = template
                }
            }
        }

        /// The customer's payment sources, if any.
        public struct Sources: Codable, Hashable, Sendable {
            /// String representing the object's type.
            public let object: String
            /// Details about each object.
            public var data: [Stripe.PaymentSource]?
            /// True if this list has another page of items after this one that can be fetched.
            public var hasMore: Bool?
            /// The URL where this list can be accessed.
            public var url: String?

            public init(
                object: String,
                data: [Stripe.PaymentSource]? = nil,
                hasMore: Bool? = nil,
                url: String? = nil
            ) {
                self.object = object
                self.data = data
                self.hasMore = hasMore
                self.url = url
            }
        }

        /// The customer's current subscriptions, if any.
        public struct Subscriptions: Codable, Hashable, Sendable {
            /// String representing the object's type.
            public let object: String
            /// Details about each object.
            public var data: [Stripe.Resource<Stripe.Ref.Subscription>]?
            /// True if this list has another page of items after this one that can be fetched.
            public var hasMore: Bool?
            /// The URL where this list can be accessed.
            public var url: String?

            public init(
                object: String,
                data: [Stripe.Resource<Stripe.Ref.Subscription>]? = nil,
                hasMore: Bool? = nil,
                url: String? = nil
            ) {
                self.object = object
                self.data = data
                self.hasMore = hasMore
                self.url = url
            }
        }

        public struct Tax: Codable, Hashable, Sendable {
            /// Surfaces if automatic tax computation is possible given the current customer location information.
            public var automaticTax: AutomaticTax?
            /// A recent IP address of the customer used for tax reporting and tax location inference.
            public var ipAddress: String?
            /// The identified tax location of the customer.
            public var location: Location?
            /// The tax calculation provider used for location resolution.
            public var provider: Provider?

            public init(
                automaticTax: AutomaticTax? = nil,
                ipAddress: String? = nil,
                location: Location? = nil,
                provider: Provider? = nil
            ) {
                self.automaticTax = automaticTax
                self.ipAddress = ipAddress
                self.location = location
                self.provider = provider
            }

            /// Surfaces if automatic tax computation is possible given the current customer location information.
            public enum AutomaticTax: String, Codable, Hashable, Sendable {
                case failed
                case notCollecting = "not_collecting"
                case supported
                case unrecognizedLocation = "unrecognized_location"
            }

            /// The tax calculation provider used for location resolution.
            public enum Provider: String, Codable, Hashable, Sendable {
                case anrok
                case avalara
                case sphere
                case stripe
            }

            public struct Location: Codable, Hashable, Sendable {
                /// The identified tax country of the customer.
                public var country: String?
                /// The data source used to infer the customer's location.
                @Boxed public var source: Source?
                /// The identified tax state, county, province, or region of the customer.
                public var state: String?

                public init(
                    country: String? = nil,
                    source: Source? = nil,
                    state: String? = nil
                ) {
                    self.country = country
                    self._source = Boxed(wrappedValue: source)
                    self.state = state
                }

                /// The data source used to infer the customer's location.
                public enum Source: String, Codable, Hashable, Sendable {
                    case billingAddress = "billing_address"
                    case ipAddress = "ip_address"
                    case paymentMethod = "payment_method"
                    case shippingDestination = "shipping_destination"
                }
            }
        }

        /// The customer's tax IDs.
        public struct TaxIds: Codable, Hashable, Sendable {
            /// String representing the object's type.
            public let object: String
            /// Details about each object.
            public var data: [Stripe.Tax.ID]?
            /// True if this list has another page of items after this one that can be fetched.
            public var hasMore: Bool?
            /// The URL where this list can be accessed.
            public var url: String?

            public init(
                object: String,
                data: [Stripe.Tax.ID]? = nil,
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
}

extension Stripe.Ref.Customer: Stripe.ResourceReference {
    public typealias Model = Stripe.Customers.Customer
}
