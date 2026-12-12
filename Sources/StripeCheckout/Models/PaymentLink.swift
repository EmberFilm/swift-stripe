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
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe {
    /// A payment link is a shareable URL that will take your customers to a hosted payment page.
    public struct PaymentLink: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Whether the payment link's `url` is active.
        public var active: Bool?
        public var afterCompletion: AfterCompletion?
        /// Whether user redeemable promotion codes are enabled.
        public var allowPromotionCodes: Bool?
        /// The ID of the Connect application that created the Payment Link.
        @Expandable<Stripe.Ref.Application> public var application: String?
        /// The amount of the application fee (if any) that will be requested to be applied to the payment and transferred to the.
        public var applicationFeeAmount: Int?
        /// This represents the percentage of the subscription invoice total that will be transferred to the application owner's.
        public var applicationFeePercent: Double?
        public var automaticTax: AutomaticTax?
        /// Configuration for collecting the customer's billing address.
        public var billingAddressCollection: BillingAddressCollection?
        /// When set, provides configuration to gather active consent from customers.
        public var consentCollection: ConsentCollection?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// Collect additional information from your customer using custom fields.
        public var customFields: [CustomFields]?
        public var customText: CustomText?
        /// Configuration for Customer creation during checkout.
        public var customerCreation: CustomerCreation?
        /// The custom message to be displayed to a customer when a payment link is no longer active.
        public var inactiveMessage: String?
        /// Configuration for creating invoice for payment mode payment links.
        public var invoiceCreation: InvoiceCreation?
        /// The line items representing what is being sold.
        public var lineItems: LineItems?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Settings for Managed Payments for this Payment Link and resulting CheckoutSessions, PaymentIntents, Invoices, and.
        public var managedPayments: Stripe.Shared.ManagedPayments?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        public var nameCollection: NameCollection?
        /// The account on behalf of which to charge.
        @Expandable<Stripe.Ref.Account> public var onBehalfOf: String?
        /// The optional items presented to the customer at checkout.
        public var optionalItems: [OptionalItems]?
        /// Indicates the parameters to be passed to PaymentIntent creation during checkout.
        public var paymentIntentData: PaymentIntentData?
        /// Configuration for collecting a payment method during checkout.
        public var paymentMethodCollection: PaymentMethodCollection?
        /// Payment-method-specific configuration.
        public var paymentMethodOptions: PaymentMethodOptions?
        /// The list of payment method types that customers can use.
        public var paymentMethodTypes: [PaymentMethodTypes]?
        public var phoneNumberCollection: PhoneNumberCollection?
        /// Settings that restrict the usage of a payment link.
        public var restrictions: Restrictions?
        /// Configuration for collecting the customer's shipping address.
        public var shippingAddressCollection: ShippingAddressCollection?
        /// The shipping rate options applied to the session.
        public var shippingOptions: [ShippingOptions]?
        /// Indicates the type of transaction being performed which customizes relevant text on the page, such as the submit.
        public var submitType: SubmitType?
        /// When creating a subscription, the specified configuration data will be used.
        public var subscriptionData: SubscriptionData?
        public var taxIdCollection: TaxIdCollection?
        /// The account (if any) the payments will be attributed to for tax reporting, and where funds from each payment will be.
        public var transferData: TransferData?
        /// The public URL that can be shared with customers.
        public var url: String?

        public init(
            id: ID,
            object: String,
            active: Bool? = nil,
            afterCompletion: AfterCompletion? = nil,
            allowPromotionCodes: Bool? = nil,
            application: String? = nil,
            applicationFeeAmount: Int? = nil,
            applicationFeePercent: Double? = nil,
            automaticTax: AutomaticTax? = nil,
            billingAddressCollection: BillingAddressCollection? = nil,
            consentCollection: ConsentCollection? = nil,
            currency: Stripe.Currency? = nil,
            customFields: [CustomFields]? = nil,
            customText: CustomText? = nil,
            customerCreation: CustomerCreation? = nil,
            inactiveMessage: String? = nil,
            invoiceCreation: InvoiceCreation? = nil,
            lineItems: LineItems? = nil,
            livemode: Bool? = nil,
            managedPayments: Stripe.Shared.ManagedPayments? = nil,
            metadata: [String: String]? = nil,
            nameCollection: NameCollection? = nil,
            onBehalfOf: String? = nil,
            optionalItems: [OptionalItems]? = nil,
            paymentIntentData: PaymentIntentData? = nil,
            paymentMethodCollection: PaymentMethodCollection? = nil,
            paymentMethodOptions: PaymentMethodOptions? = nil,
            paymentMethodTypes: [PaymentMethodTypes]? = nil,
            phoneNumberCollection: PhoneNumberCollection? = nil,
            restrictions: Restrictions? = nil,
            shippingAddressCollection: ShippingAddressCollection? = nil,
            shippingOptions: [ShippingOptions]? = nil,
            submitType: SubmitType? = nil,
            subscriptionData: SubscriptionData? = nil,
            taxIdCollection: TaxIdCollection? = nil,
            transferData: TransferData? = nil,
            url: String? = nil
        ) {
            self.id = id
            self.object = object
            self.active = active
            self.afterCompletion = afterCompletion
            self.allowPromotionCodes = allowPromotionCodes
            self._application = Expandable(id: application)
            self.applicationFeeAmount = applicationFeeAmount
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingAddressCollection = billingAddressCollection
            self.consentCollection = consentCollection
            self.currency = currency
            self.customFields = customFields
            self.customText = customText
            self.customerCreation = customerCreation
            self.inactiveMessage = inactiveMessage
            self.invoiceCreation = invoiceCreation
            self.lineItems = lineItems
            self.livemode = livemode
            self.managedPayments = managedPayments
            self.metadata = metadata
            self.nameCollection = nameCollection
            self._onBehalfOf = Expandable(id: onBehalfOf)
            self.optionalItems = optionalItems
            self.paymentIntentData = paymentIntentData
            self.paymentMethodCollection = paymentMethodCollection
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
            self.phoneNumberCollection = phoneNumberCollection
            self.restrictions = restrictions
            self.shippingAddressCollection = shippingAddressCollection
            self.shippingOptions = shippingOptions
            self.submitType = submitType
            self.subscriptionData = subscriptionData
            self.taxIdCollection = taxIdCollection
            self.transferData = transferData
            self.url = url
        }

        /// Configuration for collecting the customer's billing address.
        public enum BillingAddressCollection: String, Codable, Hashable, Sendable {
            case auto
            case required
        }

        /// Configuration for Customer creation during checkout.
        public enum CustomerCreation: String, Codable, Hashable, Sendable {
            case always
            case ifRequired = "if_required"
        }

        /// Configuration for collecting a payment method during checkout.
        public enum PaymentMethodCollection: String, Codable, Hashable, Sendable {
            case always
            case ifRequired = "if_required"
        }

        public enum PaymentMethodTypes: String, Codable, Hashable, Sendable {
            case affirm
            case afterpayClearpay = "afterpay_clearpay"
            case alipay
            case alma
            case auBecsDebit = "au_becs_debit"
            case bacsDebit = "bacs_debit"
            case bancontact
            case billie
            case bizum
            case blik
            case boleto
            case card
            case cashapp
            case eps
            case fpx
            case giropay
            case grabpay
            case ideal
            case klarna
            case konbini
            case link
            case mbWay = "mb_way"
            case mobilepay
            case multibanco
            case oxxo
            case p24
            case payByBank = "pay_by_bank"
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case satispay
            case scalapay
            case sepaDebit = "sepa_debit"
            case sequra
            case sofort
            case sunbit
            case swish
            case twint
            case upi
            case usBankAccount = "us_bank_account"
            case wechatPay = "wechat_pay"
            case zip
        }

        /// Indicates the type of transaction being performed which customizes relevant text on the page, such as the submit.
        public enum SubmitType: String, Codable, Hashable, Sendable {
            case auto
            case book
            case donate
            case pay
            case subscribe
        }

        public struct AfterCompletion: Codable, Hashable, Sendable {
            public var hostedConfirmation: HostedConfirmation?
            public var redirect: Redirect?
            /// The specified behavior after the purchase is complete.
            public var `type`: Type?

            public init(
                hostedConfirmation: HostedConfirmation? = nil,
                redirect: Redirect? = nil,
                `type`: Type? = nil
            ) {
                self.hostedConfirmation = hostedConfirmation
                self.redirect = redirect
                self.`type` = `type`
            }

            /// The specified behavior after the purchase is complete.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case hostedConfirmation = "hosted_confirmation"
                case redirect
            }

            public struct HostedConfirmation: Codable, Hashable, Sendable {
                /// The custom message that is displayed to the customer after the purchase is complete.
                public var customMessage: String?

                public init(
                    customMessage: String? = nil
                ) {
                    self.customMessage = customMessage
                }
            }

            public struct Redirect: Codable, Hashable, Sendable {
                /// The URL the customer will be redirected to after the purchase is complete.
                public var url: String?

                public init(
                    url: String? = nil
                ) {
                    self.url = url
                }
            }
        }

        public struct AutomaticTax: Codable, Hashable, Sendable {
            /// If `true`, tax will be calculated automatically using the customer's location.
            public var enabled: Bool?
            /// The account that's liable for tax.
            public var liability: Stripe.Shared.ConnectAccountReference?

            public init(
                enabled: Bool? = nil,
                liability: Stripe.Shared.ConnectAccountReference? = nil
            ) {
                self.enabled = enabled
                self.liability = liability
            }
        }

        public struct ConsentCollection: Codable, Hashable, Sendable {
            /// Settings related to the payment method reuse text shown in the Checkout UI.
            public var paymentMethodReuseAgreement: PaymentMethodReuseAgreement?
            /// If set to `auto`, enables the collection of customer consent for promotional communications.
            public var promotions: Promotions?
            /// If set to `required`, it requires cutomers to accept the terms of service before being able to pay.
            public var termsOfService: TermsOfService?

            public init(
                paymentMethodReuseAgreement: PaymentMethodReuseAgreement? = nil,
                promotions: Promotions? = nil,
                termsOfService: TermsOfService? = nil
            ) {
                self.paymentMethodReuseAgreement = paymentMethodReuseAgreement
                self.promotions = promotions
                self.termsOfService = termsOfService
            }

            /// If set to `auto`, enables the collection of customer consent for promotional communications.
            public enum Promotions: String, Codable, Hashable, Sendable {
                case auto
                case none
            }

            /// If set to `required`, it requires cutomers to accept the terms of service before being able to pay.
            public enum TermsOfService: String, Codable, Hashable, Sendable {
                case none
                case required
            }

            public struct PaymentMethodReuseAgreement: Codable, Hashable, Sendable {
                /// Determines the position and visibility of the payment method reuse agreement in the UI.
                public var position: Position?

                public init(
                    position: Position? = nil
                ) {
                    self.position = position
                }

                /// Determines the position and visibility of the payment method reuse agreement in the UI.
                public enum Position: String, Codable, Hashable, Sendable {
                    case auto
                    case hidden
                }
            }
        }

        public struct CustomFields: Codable, Hashable, Sendable {
            /// String of your choice that your integration can use to reconcile this field.
            public var key: String?
            public var label: Label?
            /// Whether the customer is required to complete the field before completing the Checkout Session.
            public var optional: Bool?
            /// The type of the field.
            public var `type`: Type?
            /// The payload `type` selects.
            public var details: Details

            fileprivate enum CodingKeys: String, CodingKey {
                case key
                case label
                case optional
                case `type`
                case dropdown
                case numeric
                case text
            }

            public init(
                key: String? = nil,
                label: Label? = nil,
                optional: Bool? = nil,
                `type`: Type? = nil,
                details: Details
            ) {
                self.key = key
                self.label = label
                self.optional = optional
                self.`type` = `type`
                self.details = details
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.key = try container.decodeIfPresent(String.self, forKey: .key)
                self.label = try container.decodeIfPresent(Label.self, forKey: .label)
                self.optional = try container.decodeIfPresent(Bool.self, forKey: .optional)
                self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
                self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encodeIfPresent(key, forKey: .key)
                try container.encodeIfPresent(label, forKey: .label)
                try container.encodeIfPresent(optional, forKey: .optional)
                try container.encodeIfPresent(`type`, forKey: .`type`)
                try details.encode(into: &container)
            }

            /// The type of the field.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case dropdown
                case numeric
                case text
            }

            public struct Dropdown: Codable, Hashable, Sendable {
                /// The value that pre-fills on the payment page.
                public var defaultValue: String?
                /// The options available for the customer to select.
                public var options: [Options]?

                public init(
                    defaultValue: String? = nil,
                    options: [Options]? = nil
                ) {
                    self.defaultValue = defaultValue
                    self.options = options
                }

                public struct Options: Codable, Hashable, Sendable {
                    /// The label for the option, displayed to the customer.
                    public var label: String?
                    /// The value for this option, not displayed to the customer, used by your integration to reconcile the option selected.
                    public var value: String?

                    public init(
                        label: String? = nil,
                        value: String? = nil
                    ) {
                        self.label = label
                        self.value = value
                    }
                }
            }

            public struct Label: Codable, Hashable, Sendable {
                /// Custom text for the label, displayed to the customer.
                public var custom: String?
                /// The type of the label.
                public var `type`: String?

                public init(
                    custom: String? = nil,
                    `type`: String? = nil
                ) {
                    self.custom = custom
                    self.`type` = `type`
                }
            }

            public struct Numeric: Codable, Hashable, Sendable {
                /// The value that pre-fills the field on the payment page.
                public var defaultValue: String?
                /// The maximum character length constraint for the customer's input.
                public var maximumLength: Int?
                /// The minimum character length requirement for the customer's input.
                public var minimumLength: Int?

                public init(
                    defaultValue: String? = nil,
                    maximumLength: Int? = nil,
                    minimumLength: Int? = nil
                ) {
                    self.defaultValue = defaultValue
                    self.maximumLength = maximumLength
                    self.minimumLength = minimumLength
                }
            }

            public struct Text: Codable, Hashable, Sendable {
                /// The value that pre-fills the field on the payment page.
                public var defaultValue: String?
                /// The maximum character length constraint for the customer's input.
                public var maximumLength: Int?
                /// The minimum character length requirement for the customer's input.
                public var minimumLength: Int?

                public init(
                    defaultValue: String? = nil,
                    maximumLength: Int? = nil,
                    minimumLength: Int? = nil
                ) {
                    self.defaultValue = defaultValue
                    self.maximumLength = maximumLength
                    self.minimumLength = minimumLength
                }
            }

            /// The payload `type` selects; `unknown` carries a type this package does not model.
            public indirect enum Details: Hashable, Sendable {
                case dropdown(Dropdown)
                case numeric(Numeric)
                case text(Text)
                case unknown(type: String)

                public var dropdown: Dropdown? {
                    if case .dropdown(let value) = self { return value }
                    return nil
                }
                public var numeric: Numeric? {
                    if case .numeric(let value) = self { return value }
                    return nil
                }
                public var text: Text? {
                    if case .text(let value) = self { return value }
                    return nil
                }

                fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                    switch type {
                    case "dropdown":
                        if let value = try container.decodeIfPresent(Dropdown.self, forKey: .dropdown) {
                            self = .dropdown(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "numeric":
                        if let value = try container.decodeIfPresent(Numeric.self, forKey: .numeric) {
                            self = .numeric(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "text":
                        if let value = try container.decodeIfPresent(Text.self, forKey: .text) {
                            self = .text(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    default: self = .unknown(type: type)
                    }
                }

                fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                    switch self {
                    case .dropdown(let value): try container.encode(value, forKey: .dropdown)
                    case .numeric(let value): try container.encode(value, forKey: .numeric)
                    case .text(let value): try container.encode(value, forKey: .text)
                    default: break
                    }
                }
            }
        }

        public struct CustomText: Codable, Hashable, Sendable {
            /// Custom text that should be displayed after the payment confirmation button.
            public var afterSubmit: AfterSubmit?
            /// Custom text that should be displayed alongside shipping address collection.
            public var shippingAddress: ShippingAddress?
            /// Custom text that should be displayed alongside the payment confirmation button.
            public var submit: Submit?
            /// Custom text that should be displayed in place of the default terms of service agreement text.
            public var termsOfServiceAcceptance: TermsOfServiceAcceptance?

            public init(
                afterSubmit: AfterSubmit? = nil,
                shippingAddress: ShippingAddress? = nil,
                submit: Submit? = nil,
                termsOfServiceAcceptance: TermsOfServiceAcceptance? = nil
            ) {
                self.afterSubmit = afterSubmit
                self.shippingAddress = shippingAddress
                self.submit = submit
                self.termsOfServiceAcceptance = termsOfServiceAcceptance
            }

            public struct AfterSubmit: Codable, Hashable, Sendable {
                /// Text can be up to 1200 characters in length.
                public var message: String?

                public init(
                    message: String? = nil
                ) {
                    self.message = message
                }
            }

            public struct ShippingAddress: Codable, Hashable, Sendable {
                /// Text can be up to 1200 characters in length.
                public var message: String?

                public init(
                    message: String? = nil
                ) {
                    self.message = message
                }
            }

            public struct Submit: Codable, Hashable, Sendable {
                /// Text can be up to 1200 characters in length.
                public var message: String?

                public init(
                    message: String? = nil
                ) {
                    self.message = message
                }
            }

            public struct TermsOfServiceAcceptance: Codable, Hashable, Sendable {
                /// Text can be up to 1200 characters in length.
                public var message: String?

                public init(
                    message: String? = nil
                ) {
                    self.message = message
                }
            }
        }

        public struct InvoiceCreation: Codable, Hashable, Sendable {
            /// Enable creating an invoice on successful payment.
            public var enabled: Bool?
            /// Configuration for the invoice.
            public var invoiceData: InvoiceData?

            public init(
                enabled: Bool? = nil,
                invoiceData: InvoiceData? = nil
            ) {
                self.enabled = enabled
                self.invoiceData = invoiceData
            }

            public struct InvoiceData: Codable, Hashable, Sendable {
                /// The account tax IDs associated with the invoice.
                @ExpandableCollection<Stripe.Ref.TaxId> public var accountTaxIds: [String]?
                /// A list of up to 4 custom fields to be displayed on the invoice.
                public var customFields: [Stripe.Shared.CustomFields]?
                /// An arbitrary string attached to the object.
                public var description: String?
                /// Footer to be displayed on the invoice.
                public var footer: String?
                /// The connected account that issues the invoice.
                public var issuer: Stripe.Shared.ConnectAccountReference?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: [String: String]?
                /// Options for invoice PDF rendering.
                public var renderingOptions: Stripe.Shared.RenderingOptions?

                public init(
                    accountTaxIds: [String]? = nil,
                    customFields: [Stripe.Shared.CustomFields]? = nil,
                    description: String? = nil,
                    footer: String? = nil,
                    issuer: Stripe.Shared.ConnectAccountReference? = nil,
                    metadata: [String: String]? = nil,
                    renderingOptions: Stripe.Shared.RenderingOptions? = nil
                ) {
                    self._accountTaxIds = ExpandableCollection(ids: accountTaxIds)
                    self.customFields = customFields
                    self.description = description
                    self.footer = footer
                    self.issuer = issuer
                    self.metadata = metadata
                    self.renderingOptions = renderingOptions
                }
            }
        }

        /// The line items representing what is being sold.
        public struct LineItems: Codable, Hashable, Sendable {
            /// String representing the object's type.
            public let object: String
            /// Details about each object.
            public var data: [Stripe.Checkout.Session.LineItem]?
            /// True if this list has another page of items after this one that can be fetched.
            public var hasMore: Bool?
            /// The URL where this list can be accessed.
            public var url: String?

            public init(
                object: String,
                data: [Stripe.Checkout.Session.LineItem]? = nil,
                hasMore: Bool? = nil,
                url: String? = nil
            ) {
                self.object = object
                self.data = data
                self.hasMore = hasMore
                self.url = url
            }
        }

        public struct NameCollection: Codable, Hashable, Sendable {
            public var business: Business?
            public var individual: Individual?

            public init(
                business: Business? = nil,
                individual: Individual? = nil
            ) {
                self.business = business
                self.individual = individual
            }

            public struct Business: Codable, Hashable, Sendable {
                /// Indicates whether business name collection is enabled for the payment link.
                public var enabled: Bool?
                /// Whether the customer is required to complete the field before checking out.
                public var optional: Bool?

                public init(
                    enabled: Bool? = nil,
                    optional: Bool? = nil
                ) {
                    self.enabled = enabled
                    self.optional = optional
                }
            }

            public struct Individual: Codable, Hashable, Sendable {
                /// Indicates whether individual name collection is enabled for the payment link.
                public var enabled: Bool?
                /// Whether the customer is required to complete the field before checking out.
                public var optional: Bool?

                public init(
                    enabled: Bool? = nil,
                    optional: Bool? = nil
                ) {
                    self.enabled = enabled
                    self.optional = optional
                }
            }
        }

        public struct OptionalItems: Codable, Hashable, Sendable {
            public var adjustableQuantity: AdjustableQuantity?
            public var price: String?
            public var quantity: Int?

            public init(
                adjustableQuantity: AdjustableQuantity? = nil,
                price: String? = nil,
                quantity: Int? = nil
            ) {
                self.adjustableQuantity = adjustableQuantity
                self.price = price
                self.quantity = quantity
            }

            public struct AdjustableQuantity: Codable, Hashable, Sendable {
                /// Set to true if the quantity can be adjusted to any non-negative integer.
                public var enabled: Bool?
                /// The maximum quantity of this item the customer can purchase.
                public var maximum: Int?
                /// The minimum quantity of this item the customer must purchase, if they choose to purchase it.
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

        public struct PaymentIntentData: Codable, Hashable, Sendable {
            /// Indicates when the funds will be captured from the customer's account.
            public var captureMethod: CaptureMethod?
            /// An arbitrary string attached to the object.
            public var description: String?
            /// Set of key-value pairs that will set metadata on Payment Intents generated from this payment link.
            public var metadata: [String: String]?
            /// Indicates that you intend to make future payments with the payment method collected during checkout.
            public var setupFutureUsage: SetupFutureUsage?
            /// For a non-card payment, information about the charge that appears on the customer's statement when this payment.
            public var statementDescriptor: String?
            /// For a card payment, information about the charge that appears on the customer's statement when this payment succeeds.
            public var statementDescriptorSuffix: String?
            /// A string that identifies the resulting payment as part of a group.
            public var transferGroup: String?

            public init(
                captureMethod: CaptureMethod? = nil,
                description: String? = nil,
                metadata: [String: String]? = nil,
                setupFutureUsage: SetupFutureUsage? = nil,
                statementDescriptor: String? = nil,
                statementDescriptorSuffix: String? = nil,
                transferGroup: String? = nil
            ) {
                self.captureMethod = captureMethod
                self.description = description
                self.metadata = metadata
                self.setupFutureUsage = setupFutureUsage
                self.statementDescriptor = statementDescriptor
                self.statementDescriptorSuffix = statementDescriptorSuffix
                self.transferGroup = transferGroup
            }

            /// Indicates when the funds will be captured from the customer's account.
            public enum CaptureMethod: String, Codable, Hashable, Sendable {
                case automatic
                case automaticAsync = "automatic_async"
                case manual
            }

            /// Indicates that you intend to make future payments with the payment method collected during checkout.
            public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                case offSession = "off_session"
                case onSession = "on_session"
            }
        }

        public struct PaymentMethodOptions: Codable, Hashable, Sendable {
            /// Configuration for `card` payment methods.
            @Boxed public var card: Card?

            public init(
                card: Card? = nil
            ) {
                self._card = Boxed(wrappedValue: card)
            }

            public struct Card: Codable, Hashable, Sendable {
                /// Restrictions to apply to the card payment method.
                public var restrictions: Restrictions?

                public init(
                    restrictions: Restrictions? = nil
                ) {
                    self.restrictions = restrictions
                }

                public struct Restrictions: Codable, Hashable, Sendable {
                    /// The card brands to block.
                    public var brandsBlocked: [BrandsBlocked]?

                    public init(
                        brandsBlocked: [BrandsBlocked]? = nil
                    ) {
                        self.brandsBlocked = brandsBlocked
                    }

                    public enum BrandsBlocked: String, Codable, Hashable, Sendable {
                        case americanExpress = "american_express"
                        case discoverGlobalNetwork = "discover_global_network"
                        case mastercard
                        case visa
                    }
                }
            }
        }

        public struct PhoneNumberCollection: Codable, Hashable, Sendable {
            /// If `true`, a phone number will be collected during checkout.
            public var enabled: Bool?

            public init(
                enabled: Bool? = nil
            ) {
                self.enabled = enabled
            }
        }

        public struct Restrictions: Codable, Hashable, Sendable {
            public var completedSessions: CompletedSessions?

            public init(
                completedSessions: CompletedSessions? = nil
            ) {
                self.completedSessions = completedSessions
            }

            public struct CompletedSessions: Codable, Hashable, Sendable {
                /// The current number of checkout sessions that have been completed on the payment link which count towards the.
                public var count: Int?
                /// The maximum number of checkout sessions that can be completed for the `completed_sessions` restriction to be met.
                public var limit: Int?

                public init(
                    count: Int? = nil,
                    limit: Int? = nil
                ) {
                    self.count = count
                    self.limit = limit
                }
            }
        }

        public struct ShippingAddressCollection: Codable, Hashable, Sendable {
            /// An array of two-letter ISO country codes representing which countries Checkout should provide as options for shipping.
            public var allowedCountries: [AllowedCountries]?

            public init(
                allowedCountries: [AllowedCountries]? = nil
            ) {
                self.allowedCountries = allowedCountries
            }

            public enum AllowedCountries: String, Codable, Hashable, Sendable {
                case AC
                case AD
                case AE
                case AF
                case AG
                case AI
                case AL
                case AM
                case AO
                case AQ
                case AR
                case AT
                case AU
                case AW
                case AX
                case AZ
                case BA
                case BB
                case BD
                case BE
                case BF
                case BG
                case BH
                case BI
                case BJ
                case BL
                case BM
                case BN
                case BO
                case BQ
                case BR
                case BS
                case BT
                case BV
                case BW
                case BY
                case BZ
                case CA
                case CD
                case CF
                case CG
                case CH
                case CI
                case CK
                case CL
                case CM
                case CN
                case CO
                case CR
                case CV
                case CW
                case CY
                case CZ
                case DE
                case DJ
                case DK
                case DM
                case DO
                case DZ
                case EC
                case EE
                case EG
                case EH
                case ER
                case ES
                case ET
                case FI
                case FJ
                case FK
                case FO
                case FR
                case GA
                case GB
                case GD
                case GE
                case GF
                case GG
                case GH
                case GI
                case GL
                case GM
                case GN
                case GP
                case GQ
                case GR
                case GS
                case GT
                case GU
                case GW
                case GY
                case HK
                case HN
                case HR
                case HT
                case HU
                case ID
                case IE
                case IL
                case IM
                case IN
                case IO
                case IQ
                case IS
                case IT
                case JE
                case JM
                case JO
                case JP
                case KE
                case KG
                case KH
                case KI
                case KM
                case KN
                case KR
                case KW
                case KY
                case KZ
                case LA
                case LB
                case LC
                case LI
                case LK
                case LR
                case LS
                case LT
                case LU
                case LV
                case LY
                case MA
                case MC
                case MD
                case ME
                case MF
                case MG
                case MK
                case ML
                case MM
                case MN
                case MO
                case MQ
                case MR
                case MS
                case MT
                case MU
                case MV
                case MW
                case MX
                case MY
                case MZ
                case NA
                case NC
                case NE
                case NG
                case NI
                case NL
                case NO
                case NP
                case NR
                case NU
                case NZ
                case OM
                case PA
                case PE
                case PF
                case PG
                case PH
                case PK
                case PL
                case PM
                case PN
                case PR
                case PS
                case PT
                case PY
                case QA
                case RE
                case RO
                case RS
                case RU
                case RW
                case SA
                case SB
                case SC
                case SD
                case SE
                case SG
                case SH
                case SI
                case SJ
                case SK
                case SL
                case SM
                case SN
                case SO
                case SR
                case SS
                case ST
                case SV
                case SX
                case SZ
                case TA
                case TC
                case TD
                case TF
                case TG
                case TH
                case TJ
                case TK
                case TL
                case TM
                case TN
                case TO
                case TR
                case TT
                case TV
                case TW
                case TZ
                case UA
                case UG
                case US
                case UY
                case UZ
                case VA
                case VC
                case VE
                case VG
                case VN
                case VU
                case WF
                case WS
                case XK
                case YE
                case YT
                case ZA
                case ZM
                case ZW
                case ZZ
            }
        }

        public struct ShippingOptions: Codable, Hashable, Sendable {
            /// A non-negative integer in cents representing how much to charge.
            public var shippingAmount: Int?
            /// The ID of the Shipping Rate to use for this shipping option.
            @Expandable<Stripe.Ref.ShippingRate> public var shippingRate: String?

            public init(
                shippingAmount: Int? = nil,
                shippingRate: String? = nil
            ) {
                self.shippingAmount = shippingAmount
                self._shippingRate = Expandable(id: shippingRate)
            }
        }

        public struct SubscriptionData: Codable, Hashable, Sendable {
            /// The subscription's description, meant to be displayable to the customer.
            public var description: String?
            public var invoiceSettings: InvoiceSettings?
            /// Set of key-value pairs that will set metadata on Subscriptions generated from this payment link.
            public var metadata: [String: String]?
            /// Integer representing the number of trial period days before the customer is charged for the first time.
            public var trialPeriodDays: Int?
            /// Settings related to subscription trials.
            public var trialSettings: TrialSettings?

            public init(
                description: String? = nil,
                invoiceSettings: InvoiceSettings? = nil,
                metadata: [String: String]? = nil,
                trialPeriodDays: Int? = nil,
                trialSettings: TrialSettings? = nil
            ) {
                self.description = description
                self.invoiceSettings = invoiceSettings
                self.metadata = metadata
                self.trialPeriodDays = trialPeriodDays
                self.trialSettings = trialSettings
            }

            public struct InvoiceSettings: Codable, Hashable, Sendable {
                /// The account tax IDs associated with the subscription.
                @ExpandableCollection<Stripe.Ref.TaxId> public var accountTaxIds: [String]?
                /// A list of up to 4 custom fields to be displayed on the invoice.
                public var customFields: [Stripe.Shared.CustomFields]?
                /// An arbitrary string attached to the object.
                public var description: String?
                /// Footer to be displayed on the invoice.
                public var footer: String?
                public var issuer: Stripe.Shared.ConnectAccountReference?

                public init(
                    accountTaxIds: [String]? = nil,
                    customFields: [Stripe.Shared.CustomFields]? = nil,
                    description: String? = nil,
                    footer: String? = nil,
                    issuer: Stripe.Shared.ConnectAccountReference? = nil
                ) {
                    self._accountTaxIds = ExpandableCollection(ids: accountTaxIds)
                    self.customFields = customFields
                    self.description = description
                    self.footer = footer
                    self.issuer = issuer
                }
            }

            /// Configures how this subscription behaves during the trial period.
            public struct TrialSettings: Codable, Hashable, Sendable {
                public var endBehavior: EndBehavior?

                public init(
                    endBehavior: EndBehavior? = nil
                ) {
                    self.endBehavior = endBehavior
                }

                /// Defines how a subscription behaves when a free trial ends.
                public struct EndBehavior: Codable, Hashable, Sendable {
                    /// Indicates how the subscription should change when the trial ends if the user did not provide a payment method.
                    public var missingPaymentMethod: MissingPaymentMethod?

                    public init(
                        missingPaymentMethod: MissingPaymentMethod? = nil
                    ) {
                        self.missingPaymentMethod = missingPaymentMethod
                    }

                    /// Indicates how the subscription should change when the trial ends if the user did not provide a payment method.
                    public enum MissingPaymentMethod: String, Codable, Hashable, Sendable {
                        case cancel
                        case createInvoice = "create_invoice"
                        case pause
                    }
                }
            }
        }

        public struct TaxIdCollection: Codable, Hashable, Sendable {
            /// Indicates whether tax ID collection is enabled for the session.
            public var enabled: Bool?
            public var required: Required?

            public init(
                enabled: Bool? = nil,
                required: Required? = nil
            ) {
                self.enabled = enabled
                self.required = required
            }

            public enum Required: String, Codable, Hashable, Sendable {
                case ifSupported = "if_supported"
                case never
            }
        }

        public struct TransferData: Codable, Hashable, Sendable {
            /// The amount in cents (or local equivalent) that will be transferred to the destination account.
            public var amount: Int?
            /// The connected account receiving the transfer.
            @Expandable<Stripe.Ref.Account> public var destination: String?

            public init(
                amount: Int? = nil,
                destination: String? = nil
            ) {
                self.amount = amount
                self._destination = Expandable(id: destination)
            }
        }
    }
}

extension Stripe.Ref.PaymentLink: Stripe.ResourceReference {
    public typealias Model = Stripe.PaymentLink
}
