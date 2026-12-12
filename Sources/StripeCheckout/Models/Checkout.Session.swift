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

extension Stripe.Checkout {
    /// A Checkout Session represents your customer's session as they pay for one-time purchases or subscriptions through.
    public struct Session: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Settings for price localization with Adaptive Pricing.
        public var adaptivePricing: AdaptivePricing?
        /// When set, provides configuration for actions to take if this Checkout Session expires.
        public var afterExpiration: AfterExpiration?
        /// Enables user redeemable promotion codes.
        public var allowPromotionCodes: Bool?
        /// A list of the types of payment methods (e.g., `card`) this Checkout Session can accept.
        public var allowedPaymentMethodTypes: [String]?
        /// Total of all items before discounts or taxes are applied.
        public var amountSubtotal: Int?
        /// Total of all items after discounts and taxes are applied.
        public var amountTotal: Int?
        public var automaticTax: AutomaticTax?
        /// Describes whether Checkout should collect the customer's billing address.
        public var billingAddressCollection: BillingAddressCollection?
        public var brandingSettings: BrandingSettings?
        /// If set, Checkout displays a back button and customers will be directed to this URL if they decide to cancel payment.
        public var cancelUrl: String?
        /// A unique string to reference the Checkout Session.
        public var clientReferenceId: String?
        /// The client secret of your Checkout Session.
        public var clientSecret: String?
        /// Information about the customer collected within the Checkout Session.
        public var collectedInformation: CollectedInformation?
        /// Results of `consent_collection` for this session.
        public var consent: Consent?
        /// When set, provides configuration for the Checkout Session to gather active consent from customers.
        public var consentCollection: ConsentCollection?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// Currency conversion details for Adaptive Pricing sessions created before 2025-03-31.
        public var currencyConversion: CurrencyConversion?
        /// Collect additional information from your customer using custom fields.
        public var customFields: [CustomFields]?
        public var customText: CustomText?
        /// The ID of the customer for this Session.
        @Expandable<Stripe.Ref.Customer> public var customer: String?
        /// The ID of the account for this Session.
        public var customerAccount: String?
        /// Configure whether a Checkout Session creates a Customer when the Checkout Session completes.
        public var customerCreation: CustomerCreation?
        /// The customer details including the customer's tax exempt status and the customer's tax IDs.
        public var customerDetails: CustomerDetails?
        /// If provided, this value will be used when the Customer object is created.
        public var customerEmail: String?
        /// List of coupons and promotion codes attached to the Checkout Session.
        public var discounts: [Discounts]?
        /// A list of the types of payment methods (e.g., `card`) that should be excluded from this Checkout Session.
        public var excludedPaymentMethodTypes: [String]?
        /// The timestamp at which the Checkout Session will expire.
        public var expiresAt: Date?
        /// The integration identifier for this Checkout Session.
        public var integrationIdentifier: String?
        /// ID of the invoice created by the Checkout Session, if it exists.
        @Expandable<Stripe.Ref.Invoice> public var invoice: String?
        /// Details on the state of invoice creation for the Checkout Session.
        public var invoiceCreation: InvoiceCreation?
        /// The line items purchased by the customer.
        public var lineItems: LineItems?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The IETF language tag of the locale Checkout is displayed in.
        public var locale: Locale?
        /// Settings for Managed Payments for this Checkout Session and resulting PaymentIntents, Invoices, and Subscriptions.
        public var managedPayments: Stripe.Shared.ManagedPayments?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The mode of the Checkout Session.
        public var mode: Mode?
        public var nameCollection: NameCollection?
        /// The optional items presented to the customer at checkout.
        public var optionalItems: [OptionalItems]?
        /// Where the user is coming from.
        public var originContext: OriginContext?
        /// The ID of the PaymentIntent for Checkout Sessions in `payment` mode.
        @Expandable<Stripe.Ref.PaymentIntent> public var paymentIntent: String?
        /// The ID of the Payment Link that created this Session.
        @Expandable<Stripe.Ref.PaymentLink> public var paymentLink: String?
        /// Configure whether a Checkout Session should collect a payment method.
        public var paymentMethodCollection: PaymentMethodCollection?
        /// Information about the payment method configuration used for this Checkout session if using dynamic payment methods.
        public var paymentMethodConfigurationDetails: Stripe.Shared.PaymentMethodConfigurationDetails?
        /// Payment-method-specific configuration for the PaymentIntent or SetupIntent of this CheckoutSession.
        public var paymentMethodOptions: PaymentMethodOptions?
        /// A list of the types of payment methods (e.g.
        public var paymentMethodTypes: [String]?
        /// The payment status of the Checkout Session, one of `paid`, `unpaid`, or `no_payment_required`.
        public var paymentStatus: PaymentStatus?
        /// This property is used to set up permissions for various actions (e.g., update) on the CheckoutSession object.
        public var permissions: Permissions?
        public var phoneNumberCollection: PhoneNumberCollection?
        public var presentmentDetails: Stripe.Shared.PresentmentDetails?
        /// The ID of the original expired Checkout Session that triggered the recovery flow.
        public var recoveredFrom: String?
        /// This parameter applies to `ui_mode: embedded_page`.
        public var redirectOnCompletion: RedirectOnCompletion?
        /// Applies to Checkout Sessions with `ui_mode: embedded_page` or `ui_mode: elements`.
        public var returnUrl: String?
        /// Controls saved payment method settings for the session.
        public var savedPaymentMethodOptions: SavedPaymentMethodOptions?
        /// The ID of the SetupIntent for Checkout Sessions in `setup` mode.
        @Expandable<Stripe.Ref.SetupIntent> public var setupIntent: String?
        /// When set, provides configuration for Checkout to collect a shipping address from a customer.
        public var shippingAddressCollection: ShippingAddressCollection?
        /// The details of the customer cost of shipping, including the customer chosen ShippingRate.
        public var shippingCost: ShippingCost?
        /// The shipping rate options applied to this Session.
        public var shippingOptions: [ShippingOptions]?
        /// The status of the Checkout Session, one of `open`, `complete`, or `expired`.
        public var status: Status?
        /// Describes the type of transaction being performed by Checkout in order to customize relevant text on the page, such.
        public var submitType: SubmitType?
        /// The ID of the Subscription for Checkout Sessions in `subscription` mode.
        @Expandable<Stripe.Ref.Subscription> public var subscription: String?
        /// The URL the customer will be directed to after the payment or subscription creation is successful.
        public var successUrl: String?
        public var taxIdCollection: TaxIdCollection?
        /// Tax and discount details for the computed total amount.
        public var totalDetails: TotalDetails?
        /// The UI mode of the Session.
        public var uiMode: UiMode?
        /// The URL to the Checkout Session.
        public var url: String?
        /// Wallet-specific configuration for this Checkout Session.
        public var walletOptions: WalletOptions?

        public init(
            id: ID,
            object: String,
            adaptivePricing: AdaptivePricing? = nil,
            afterExpiration: AfterExpiration? = nil,
            allowPromotionCodes: Bool? = nil,
            allowedPaymentMethodTypes: [String]? = nil,
            amountSubtotal: Int? = nil,
            amountTotal: Int? = nil,
            automaticTax: AutomaticTax? = nil,
            billingAddressCollection: BillingAddressCollection? = nil,
            brandingSettings: BrandingSettings? = nil,
            cancelUrl: String? = nil,
            clientReferenceId: String? = nil,
            clientSecret: String? = nil,
            collectedInformation: CollectedInformation? = nil,
            consent: Consent? = nil,
            consentCollection: ConsentCollection? = nil,
            created: Date? = nil,
            currency: Stripe.Currency? = nil,
            currencyConversion: CurrencyConversion? = nil,
            customFields: [CustomFields]? = nil,
            customText: CustomText? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            customerCreation: CustomerCreation? = nil,
            customerDetails: CustomerDetails? = nil,
            customerEmail: String? = nil,
            discounts: [Discounts]? = nil,
            excludedPaymentMethodTypes: [String]? = nil,
            expiresAt: Date? = nil,
            integrationIdentifier: String? = nil,
            invoice: String? = nil,
            invoiceCreation: InvoiceCreation? = nil,
            lineItems: LineItems? = nil,
            livemode: Bool? = nil,
            locale: Locale? = nil,
            managedPayments: Stripe.Shared.ManagedPayments? = nil,
            metadata: [String: String]? = nil,
            mode: Mode? = nil,
            nameCollection: NameCollection? = nil,
            optionalItems: [OptionalItems]? = nil,
            originContext: OriginContext? = nil,
            paymentIntent: String? = nil,
            paymentLink: String? = nil,
            paymentMethodCollection: PaymentMethodCollection? = nil,
            paymentMethodConfigurationDetails: Stripe.Shared.PaymentMethodConfigurationDetails? = nil,
            paymentMethodOptions: PaymentMethodOptions? = nil,
            paymentMethodTypes: [String]? = nil,
            paymentStatus: PaymentStatus? = nil,
            permissions: Permissions? = nil,
            phoneNumberCollection: PhoneNumberCollection? = nil,
            presentmentDetails: Stripe.Shared.PresentmentDetails? = nil,
            recoveredFrom: String? = nil,
            redirectOnCompletion: RedirectOnCompletion? = nil,
            returnUrl: String? = nil,
            savedPaymentMethodOptions: SavedPaymentMethodOptions? = nil,
            setupIntent: String? = nil,
            shippingAddressCollection: ShippingAddressCollection? = nil,
            shippingCost: ShippingCost? = nil,
            shippingOptions: [ShippingOptions]? = nil,
            status: Status? = nil,
            submitType: SubmitType? = nil,
            subscription: String? = nil,
            successUrl: String? = nil,
            taxIdCollection: TaxIdCollection? = nil,
            totalDetails: TotalDetails? = nil,
            uiMode: UiMode? = nil,
            url: String? = nil,
            walletOptions: WalletOptions? = nil
        ) {
            self.id = id
            self.object = object
            self.adaptivePricing = adaptivePricing
            self.afterExpiration = afterExpiration
            self.allowPromotionCodes = allowPromotionCodes
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
            self.automaticTax = automaticTax
            self.billingAddressCollection = billingAddressCollection
            self.brandingSettings = brandingSettings
            self.cancelUrl = cancelUrl
            self.clientReferenceId = clientReferenceId
            self.clientSecret = clientSecret
            self.collectedInformation = collectedInformation
            self.consent = consent
            self.consentCollection = consentCollection
            self.created = created
            self.currency = currency
            self.currencyConversion = currencyConversion
            self.customFields = customFields
            self.customText = customText
            self._customer = Expandable(id: customer)
            self.customerAccount = customerAccount
            self.customerCreation = customerCreation
            self.customerDetails = customerDetails
            self.customerEmail = customerEmail
            self.discounts = discounts
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expiresAt = expiresAt
            self.integrationIdentifier = integrationIdentifier
            self._invoice = Expandable(id: invoice)
            self.invoiceCreation = invoiceCreation
            self.lineItems = lineItems
            self.livemode = livemode
            self.locale = locale
            self.managedPayments = managedPayments
            self.metadata = metadata
            self.mode = mode
            self.nameCollection = nameCollection
            self.optionalItems = optionalItems
            self.originContext = originContext
            self._paymentIntent = Expandable(id: paymentIntent)
            self._paymentLink = Expandable(id: paymentLink)
            self.paymentMethodCollection = paymentMethodCollection
            self.paymentMethodConfigurationDetails = paymentMethodConfigurationDetails
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
            self.paymentStatus = paymentStatus
            self.permissions = permissions
            self.phoneNumberCollection = phoneNumberCollection
            self.presentmentDetails = presentmentDetails
            self.recoveredFrom = recoveredFrom
            self.redirectOnCompletion = redirectOnCompletion
            self.returnUrl = returnUrl
            self.savedPaymentMethodOptions = savedPaymentMethodOptions
            self._setupIntent = Expandable(id: setupIntent)
            self.shippingAddressCollection = shippingAddressCollection
            self.shippingCost = shippingCost
            self.shippingOptions = shippingOptions
            self.status = status
            self.submitType = submitType
            self._subscription = Expandable(id: subscription)
            self.successUrl = successUrl
            self.taxIdCollection = taxIdCollection
            self.totalDetails = totalDetails
            self.uiMode = uiMode
            self.url = url
            self.walletOptions = walletOptions
        }

        /// Describes whether Checkout should collect the customer's billing address.
        public enum BillingAddressCollection: String, Codable, Hashable, Sendable {
            case auto
            case required
        }

        /// Configure whether a Checkout Session creates a Customer when the Checkout Session completes.
        public enum CustomerCreation: String, Codable, Hashable, Sendable {
            case always
            case ifRequired = "if_required"
        }

        /// The IETF language tag of the locale Checkout is displayed in.
        public enum Locale: String, Codable, Hashable, Sendable {
            case auto
            case bg
            case cs
            case da
            case de
            case el
            case en
            case enGB = "en-GB"
            case es
            case es419 = "es-419"
            case et
            case fi
            case fil
            case fr
            case frCA = "fr-CA"
            case hiIN = "hi-IN"
            case hr
            case hu
            case id
            case it
            case ja
            case ko
            case lt
            case lv
            case ms
            case mt
            case nb
            case nl
            case pl
            case pt
            case ptBR = "pt-BR"
            case ro
            case ru
            case sk
            case sl
            case sv
            case th
            case tr
            case vi
            case zh
            case zhHK = "zh-HK"
            case zhTW = "zh-TW"
        }

        /// The mode of the Checkout Session.
        public enum Mode: String, Codable, Hashable, Sendable {
            case payment
            case setup
            case subscription
        }

        /// Where the user is coming from.
        public enum OriginContext: String, Codable, Hashable, Sendable {
            case mobileApp = "mobile_app"
            case web
        }

        /// Configure whether a Checkout Session should collect a payment method.
        public enum PaymentMethodCollection: String, Codable, Hashable, Sendable {
            case always
            case ifRequired = "if_required"
        }

        /// The payment status of the Checkout Session, one of `paid`, `unpaid`, or `no_payment_required`.
        public enum PaymentStatus: String, Codable, Hashable, Sendable {
            case noPaymentRequired = "no_payment_required"
            case paid
            case unpaid
        }

        /// This parameter applies to `ui_mode: embedded_page`.
        public enum RedirectOnCompletion: String, Codable, Hashable, Sendable {
            case always
            case ifRequired = "if_required"
            case never
        }

        /// The status of the Checkout Session, one of `open`, `complete`, or `expired`.
        public enum Status: String, Codable, Hashable, Sendable {
            case complete
            case expired
            case open
        }

        /// Describes the type of transaction being performed by Checkout in order to customize relevant text on the page, such.
        public enum SubmitType: String, Codable, Hashable, Sendable {
            case auto
            case book
            case donate
            case pay
            case subscribe
        }

        /// The UI mode of the Session.
        public enum UiMode: String, Codable, Hashable, Sendable {
            case elements
            case embeddedPage = "embedded_page"
            case form
            case hostedPage = "hosted_page"
        }

        public struct AdaptivePricing: Codable, Hashable, Sendable {
            /// If enabled, Adaptive Pricing is available on eligible sessions.
            public var enabled: Bool?

            public init(
                enabled: Bool? = nil
            ) {
                self.enabled = enabled
            }
        }

        public struct AfterExpiration: Codable, Hashable, Sendable {
            /// When set, configuration used to recover the Checkout Session on expiry.
            public var recovery: Recovery?

            public init(
                recovery: Recovery? = nil
            ) {
                self.recovery = recovery
            }

            public struct Recovery: Codable, Hashable, Sendable {
                /// Enables user redeemable promotion codes on the recovered Checkout Sessions.
                public var allowPromotionCodes: Bool?
                /// If `true`, a recovery url will be generated to recover this Checkout Session if it expires before a transaction is.
                public var enabled: Bool?
                /// The timestamp at which the recovery URL will expire.
                public var expiresAt: Date?
                /// URL that creates a new Checkout Session when clicked that is a copy of this expired Checkout Session.
                public var url: String?

                public init(
                    allowPromotionCodes: Bool? = nil,
                    enabled: Bool? = nil,
                    expiresAt: Date? = nil,
                    url: String? = nil
                ) {
                    self.allowPromotionCodes = allowPromotionCodes
                    self.enabled = enabled
                    self.expiresAt = expiresAt
                    self.url = url
                }
            }
        }

        public struct AutomaticTax: Codable, Hashable, Sendable {
            /// Controls how much address information Checkout collects when automatic tax is enabled.
            public var addressCollectionPrecision: AddressCollectionPrecision?
            /// Indicates whether automatic tax is enabled for the session.
            public var enabled: Bool?
            /// The account that's liable for tax.
            public var liability: Stripe.Shared.ConnectAccountReference?
            /// The tax provider powering automatic tax.
            public var provider: String?
            /// The status of the most recent automated tax calculation for this session.
            public var status: Status?

            public init(
                addressCollectionPrecision: AddressCollectionPrecision? = nil,
                enabled: Bool? = nil,
                liability: Stripe.Shared.ConnectAccountReference? = nil,
                provider: String? = nil,
                status: Status? = nil
            ) {
                self.addressCollectionPrecision = addressCollectionPrecision
                self.enabled = enabled
                self.liability = liability
                self.provider = provider
                self.status = status
            }

            /// Controls how much address information Checkout collects when automatic tax is enabled.
            public enum AddressCollectionPrecision: String, Codable, Hashable, Sendable {
                case full
                case minimal
            }

            /// The status of the most recent automated tax calculation for this session.
            public enum Status: String, Codable, Hashable, Sendable {
                case complete
                case failed
                case requiresLocationInputs = "requires_location_inputs"
            }
        }

        public struct BrandingSettings: Codable, Hashable, Sendable {
            /// A hex color value starting with `#` representing the background color for the Checkout Session.
            public var backgroundColor: String?
            /// The border style for the Checkout Session.
            public var borderStyle: BorderStyle?
            /// A hex color value starting with `#` representing the button color for the Checkout Session.
            public var buttonColor: String?
            /// The display name shown on the Checkout Session.
            public var displayName: String?
            /// The font family for the Checkout Session.
            public var fontFamily: String?
            /// The icon for the Checkout Session.
            public var icon: Icon?
            /// The logo for the Checkout Session.
            public var logo: Logo?

            public init(
                backgroundColor: String? = nil,
                borderStyle: BorderStyle? = nil,
                buttonColor: String? = nil,
                displayName: String? = nil,
                fontFamily: String? = nil,
                icon: Icon? = nil,
                logo: Logo? = nil
            ) {
                self.backgroundColor = backgroundColor
                self.borderStyle = borderStyle
                self.buttonColor = buttonColor
                self.displayName = displayName
                self.fontFamily = fontFamily
                self.icon = icon
                self.logo = logo
            }

            /// The border style for the Checkout Session.
            public enum BorderStyle: String, Codable, Hashable, Sendable {
                case pill
                case rectangular
                case rounded
            }

            public struct Icon: Codable, Hashable, Sendable {
                /// The ID of a File upload representing the icon.
                public var file: String?
                /// The type of image for the icon.
                public var `type`: Type?
                /// The URL of the image.
                public var url: String?

                public init(
                    file: String? = nil,
                    `type`: Type? = nil,
                    url: String? = nil
                ) {
                    self.file = file
                    self.`type` = `type`
                    self.url = url
                }

                /// The type of image for the icon.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case file
                    case url
                }
            }

            public struct Logo: Codable, Hashable, Sendable {
                /// The ID of a File upload representing the logo.
                public var file: String?
                /// The type of image for the logo.
                public var `type`: Type?
                /// The URL of the image.
                public var url: String?

                public init(
                    file: String? = nil,
                    `type`: Type? = nil,
                    url: String? = nil
                ) {
                    self.file = file
                    self.`type` = `type`
                    self.url = url
                }

                /// The type of image for the logo.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case file
                    case url
                }
            }
        }

        public struct CollectedInformation: Codable, Hashable, Sendable {
            /// Customer’s business name for this Checkout Session.
            public var businessName: String?
            /// Customer’s individual name for this Checkout Session.
            public var individualName: String?
            /// Shipping information for this Checkout Session.
            public var shippingDetails: ShippingDetails?

            public init(
                businessName: String? = nil,
                individualName: String? = nil,
                shippingDetails: ShippingDetails? = nil
            ) {
                self.businessName = businessName
                self.individualName = individualName
                self.shippingDetails = shippingDetails
            }

            public struct ShippingDetails: Codable, Hashable, Sendable {
                public var address: Address?
                /// Customer name.
                public var name: String?

                public init(
                    address: Address? = nil,
                    name: String? = nil
                ) {
                    self.address = address
                    self.name = name
                }
            }
        }

        public struct Consent: Codable, Hashable, Sendable {
            /// If `opt_in`, the customer consents to receiving promotional communications from the merchant about this Checkout.
            public var promotions: Promotions?
            /// If `accepted`, the customer in this Checkout Session has agreed to the merchant's terms of service.
            public var termsOfService: String?

            public init(
                promotions: Promotions? = nil,
                termsOfService: String? = nil
            ) {
                self.promotions = promotions
                self.termsOfService = termsOfService
            }

            /// If `opt_in`, the customer consents to receiving promotional communications from the merchant about this Checkout.
            public enum Promotions: String, Codable, Hashable, Sendable {
                case optIn = "opt_in"
                case optOut = "opt_out"
            }
        }

        public struct ConsentCollection: Codable, Hashable, Sendable {
            /// If set to `hidden`, it will hide legal text related to the reuse of a payment method.
            public var paymentMethodReuseAgreement: PaymentMethodReuseAgreement?
            /// If set to `auto`, enables the collection of customer consent for promotional communications.
            public var promotions: Promotions?
            /// If set to `required`, it requires customers to accept the terms of service before being able to pay.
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

            /// If set to `required`, it requires customers to accept the terms of service before being able to pay.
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

        public struct CurrencyConversion: Codable, Hashable, Sendable {
            /// Total of all items in source currency before discounts or taxes are applied.
            public var amountSubtotal: Int?
            /// Total of all items in source currency after discounts and taxes are applied.
            public var amountTotal: Int?
            /// Exchange rate used to convert source currency amounts to customer currency amounts.
            public var fxRate: String?
            /// Creation currency of the CheckoutSession before localization.
            public var sourceCurrency: String?

            public init(
                amountSubtotal: Int? = nil,
                amountTotal: Int? = nil,
                fxRate: String? = nil,
                sourceCurrency: String? = nil
            ) {
                self.amountSubtotal = amountSubtotal
                self.amountTotal = amountTotal
                self.fxRate = fxRate
                self.sourceCurrency = sourceCurrency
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
                /// The option selected by the customer.
                public var value: String?

                public init(
                    defaultValue: String? = nil,
                    options: [Options]? = nil,
                    value: String? = nil
                ) {
                    self.defaultValue = defaultValue
                    self.options = options
                    self.value = value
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
                /// The value entered by the customer, containing only digits.
                public var value: String?

                public init(
                    defaultValue: String? = nil,
                    maximumLength: Int? = nil,
                    minimumLength: Int? = nil,
                    value: String? = nil
                ) {
                    self.defaultValue = defaultValue
                    self.maximumLength = maximumLength
                    self.minimumLength = minimumLength
                    self.value = value
                }
            }

            public struct Text: Codable, Hashable, Sendable {
                /// The value that pre-fills the field on the payment page.
                public var defaultValue: String?
                /// The maximum character length constraint for the customer's input.
                public var maximumLength: Int?
                /// The minimum character length requirement for the customer's input.
                public var minimumLength: Int?
                /// The value entered by the customer.
                public var value: String?

                public init(
                    defaultValue: String? = nil,
                    maximumLength: Int? = nil,
                    minimumLength: Int? = nil,
                    value: String? = nil
                ) {
                    self.defaultValue = defaultValue
                    self.maximumLength = maximumLength
                    self.minimumLength = minimumLength
                    self.value = value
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

        public struct CustomerDetails: Codable, Hashable, Sendable {
            /// The customer's address after a completed Checkout Session.
            public var address: Address?
            /// The customer's business name after a completed Checkout Session.
            public var businessName: String?
            /// The email associated with the Customer, if one exists, on the Checkout Session after a completed Checkout Session or.
            public var email: String?
            /// The customer's individual name after a completed Checkout Session.
            public var individualName: String?
            /// The customer's name after a completed Checkout Session.
            public var name: String?
            /// The customer's phone number after a completed Checkout Session.
            public var phone: String?
            /// The customer’s tax exempt status after a completed Checkout Session.
            public var taxExempt: TaxExempt?
            /// The customer’s tax IDs after a completed Checkout Session.
            public var taxIds: [TaxIds]?

            public init(
                address: Address? = nil,
                businessName: String? = nil,
                email: String? = nil,
                individualName: String? = nil,
                name: String? = nil,
                phone: String? = nil,
                taxExempt: TaxExempt? = nil,
                taxIds: [TaxIds]? = nil
            ) {
                self.address = address
                self.businessName = businessName
                self.email = email
                self.individualName = individualName
                self.name = name
                self.phone = phone
                self.taxExempt = taxExempt
                self.taxIds = taxIds
            }

            /// The customer’s tax exempt status after a completed Checkout Session.
            public enum TaxExempt: String, Codable, Hashable, Sendable {
                case exempt
                case none
                case reverse
            }

            public struct TaxIds: Codable, Hashable, Sendable {
                /// The type of the tax ID, one of `ad_nrt`, `ar_cuit`, `eu_vat`, `bo_tin`, `br_cnpj`, `br_cpf`, `cn_tin`, `co_nit`.
                public var `type`: Type?
                /// The value of the tax ID.
                public var value: String?

                public init(
                    `type`: Type? = nil,
                    value: String? = nil
                ) {
                    self.`type` = `type`
                    self.value = value
                }

                /// The type of the tax ID, one of `ad_nrt`, `ar_cuit`, `eu_vat`, `bo_tin`, `br_cnpj`, `br_cpf`, `cn_tin`, `co_nit`.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case adNrt = "ad_nrt"
                    case aeTrn = "ae_trn"
                    case alTin = "al_tin"
                    case amTin = "am_tin"
                    case aoTin = "ao_tin"
                    case arCuit = "ar_cuit"
                    case auAbn = "au_abn"
                    case auAcn = "au_acn"
                    case auArn = "au_arn"
                    case auWpn = "au_wpn"
                    case awTin = "aw_tin"
                    case azTin = "az_tin"
                    case baTin = "ba_tin"
                    case bbTin = "bb_tin"
                    case bdBin = "bd_bin"
                    case bfIfu = "bf_ifu"
                    case bgUic = "bg_uic"
                    case bhVat = "bh_vat"
                    case bjIfu = "bj_ifu"
                    case boTin = "bo_tin"
                    case brCnpj = "br_cnpj"
                    case brCpf = "br_cpf"
                    case bsTin = "bs_tin"
                    case bwVat = "bw_vat"
                    case byTin = "by_tin"
                    case caBn = "ca_bn"
                    case caGstHst = "ca_gst_hst"
                    case caPstBc = "ca_pst_bc"
                    case caPstMb = "ca_pst_mb"
                    case caPstSk = "ca_pst_sk"
                    case caQst = "ca_qst"
                    case cdNif = "cd_nif"
                    case chUid = "ch_uid"
                    case chVat = "ch_vat"
                    case ciVat = "ci_vat"
                    case clTin = "cl_tin"
                    case cmNiu = "cm_niu"
                    case cnTin = "cn_tin"
                    case coNit = "co_nit"
                    case crTin = "cr_tin"
                    case cvNif = "cv_nif"
                    case czDic = "cz_dic"
                    case deStn = "de_stn"
                    case doRcn = "do_rcn"
                    case ecRuc = "ec_ruc"
                    case egTin = "eg_tin"
                    case esCif = "es_cif"
                    case etTin = "et_tin"
                    case euOssVat = "eu_oss_vat"
                    case euVat = "eu_vat"
                    case foVat = "fo_vat"
                    case frSiren = "fr_siren"
                    case frSiret = "fr_siret"
                    case frSpi = "fr_spi"
                    case gbVat = "gb_vat"
                    case geVat = "ge_vat"
                    case ghTin = "gh_tin"
                    case giTin = "gi_tin"
                    case gnNif = "gn_nif"
                    case hkBr = "hk_br"
                    case hrOib = "hr_oib"
                    case huTin = "hu_tin"
                    case icNif = "ic_nif"
                    case idNpwp = "id_npwp"
                    case ilVat = "il_vat"
                    case inGst = "in_gst"
                    case isKt = "is_kt"
                    case isVat = "is_vat"
                    case itCf = "it_cf"
                    case jpCn = "jp_cn"
                    case jpRn = "jp_rn"
                    case jpTrn = "jp_trn"
                    case kePin = "ke_pin"
                    case kgTin = "kg_tin"
                    case khTin = "kh_tin"
                    case krBrn = "kr_brn"
                    case kzBin = "kz_bin"
                    case laTin = "la_tin"
                    case liUid = "li_uid"
                    case liVat = "li_vat"
                    case lkVat = "lk_vat"
                    case maVat = "ma_vat"
                    case mdCf = "md_cf"
                    case mdVat = "md_vat"
                    case mePib = "me_pib"
                    case mkVat = "mk_vat"
                    case mrNif = "mr_nif"
                    case muVat = "mu_vat"
                    case mxRfc = "mx_rfc"
                    case myFrp = "my_frp"
                    case myItn = "my_itn"
                    case mySst = "my_sst"
                    case mzNuit = "mz_nuit"
                    case ngTin = "ng_tin"
                    case noVat = "no_vat"
                    case noVoec = "no_voec"
                    case npPan = "np_pan"
                    case nzBn = "nz_bn"
                    case nzGst = "nz_gst"
                    case omVat = "om_vat"
                    case peRuc = "pe_ruc"
                    case phTin = "ph_tin"
                    case plNip = "pl_nip"
                    case ptNif = "pt_nif"
                    case pyRuc = "py_ruc"
                    case roTin = "ro_tin"
                    case rsPib = "rs_pib"
                    case ruInn = "ru_inn"
                    case ruKpp = "ru_kpp"
                    case saVat = "sa_vat"
                    case sgGst = "sg_gst"
                    case sgUen = "sg_uen"
                    case siTin = "si_tin"
                    case smCoe = "sm_coe"
                    case snNinea = "sn_ninea"
                    case srFin = "sr_fin"
                    case svNit = "sv_nit"
                    case thVat = "th_vat"
                    case tjTin = "tj_tin"
                    case trTin = "tr_tin"
                    case ttBir = "tt_bir"
                    case ttVat = "tt_vat"
                    case twVat = "tw_vat"
                    case tzVat = "tz_vat"
                    case uaVat = "ua_vat"
                    case ugTin = "ug_tin"
                    case unknown
                    case usEin = "us_ein"
                    case uyRuc = "uy_ruc"
                    case uzTin = "uz_tin"
                    case uzVat = "uz_vat"
                    case veRif = "ve_rif"
                    case vnTin = "vn_tin"
                    case zaVat = "za_vat"
                    case zmTin = "zm_tin"
                    case zwTin = "zw_tin"
                }
            }
        }

        public struct Discounts: Codable, Hashable, Sendable {
            /// Coupon attached to the Checkout Session.
            @Expandable<Stripe.Ref.Coupon> public var coupon: String?
            /// Promotion code attached to the Checkout Session.
            @Expandable<Stripe.Ref.PromotionCode> public var promotionCode: String?

            public init(
                coupon: String? = nil,
                promotionCode: String? = nil
            ) {
                self._coupon = Expandable(id: coupon)
                self._promotionCode = Expandable(id: promotionCode)
            }
        }

        public struct InvoiceCreation: Codable, Hashable, Sendable {
            /// Indicates whether invoice creation is enabled for the Checkout Session.
            public var enabled: Bool?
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
                /// Custom fields displayed on the invoice.
                public var customFields: [Stripe.Shared.CustomFields]?
                /// An arbitrary string attached to the object.
                public var description: String?
                /// Footer displayed on the invoice.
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

        /// The line items purchased by the customer.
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
                /// Indicates whether business name collection is enabled for the session.
                public var enabled: Bool?
                /// Whether the customer is required to complete the field before completing the Checkout Session.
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
                /// Indicates whether individual name collection is enabled for the session.
                public var enabled: Bool?
                /// Whether the customer is required to complete the field before completing the Checkout Session.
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

        public struct PaymentMethodOptions: Codable, Hashable, Sendable {
            public var acssDebit: AcssDebit?
            public var affirm: Affirm?
            public var afterpayClearpay: AfterpayClearpay?
            public var alipay: Alipay?
            public var alma: Alma?
            public var amazonPay: AmazonPay?
            public var auBecsDebit: AuBecsDebit?
            public var bacsDebit: BacsDebit?
            public var bancontact: Bancontact?
            public var billie: Billie?
            public var boleto: Boleto?
            @Boxed public var card: Card?
            public var cashapp: Cashapp?
            public var customerBalance: CustomerBalance?
            public var eps: Eps?
            public var fpx: Fpx?
            public var giropay: Giropay?
            public var grabpay: Grabpay?
            public var ideal: Ideal?
            public var kakaoPay: KakaoPay?
            public var klarna: Klarna?
            public var konbini: Konbini?
            public var krCard: KrCard?
            public var link: Link?
            public var mobilepay: Mobilepay?
            public var multibanco: Multibanco?
            public var naverPay: NaverPay?
            public var oxxo: Oxxo?
            public var p24: P24?
            public var payco: Payco?
            public var paynow: Paynow?
            public var paypal: Paypal?
            public var payto: Payto?
            public var pix: Pix?
            public var revolutPay: RevolutPay?
            public var samsungPay: SamsungPay?
            public var satispay: Satispay?
            public var scalapay: Scalapay?
            public var sepaDebit: SepaDebit?
            public var sequra: Sequra?
            public var sofort: Sofort?
            public var sunbit: Sunbit?
            public var swish: Swish?
            public var twint: Twint?
            public var upi: Upi?
            public var usBankAccount: UsBankAccount?
            public var wechatPay: WechatPay?

            public init(
                acssDebit: AcssDebit? = nil,
                affirm: Affirm? = nil,
                afterpayClearpay: AfterpayClearpay? = nil,
                alipay: Alipay? = nil,
                alma: Alma? = nil,
                amazonPay: AmazonPay? = nil,
                auBecsDebit: AuBecsDebit? = nil,
                bacsDebit: BacsDebit? = nil,
                bancontact: Bancontact? = nil,
                billie: Billie? = nil,
                boleto: Boleto? = nil,
                card: Card? = nil,
                cashapp: Cashapp? = nil,
                customerBalance: CustomerBalance? = nil,
                eps: Eps? = nil,
                fpx: Fpx? = nil,
                giropay: Giropay? = nil,
                grabpay: Grabpay? = nil,
                ideal: Ideal? = nil,
                kakaoPay: KakaoPay? = nil,
                klarna: Klarna? = nil,
                konbini: Konbini? = nil,
                krCard: KrCard? = nil,
                link: Link? = nil,
                mobilepay: Mobilepay? = nil,
                multibanco: Multibanco? = nil,
                naverPay: NaverPay? = nil,
                oxxo: Oxxo? = nil,
                p24: P24? = nil,
                payco: Payco? = nil,
                paynow: Paynow? = nil,
                paypal: Paypal? = nil,
                payto: Payto? = nil,
                pix: Pix? = nil,
                revolutPay: RevolutPay? = nil,
                samsungPay: SamsungPay? = nil,
                satispay: Satispay? = nil,
                scalapay: Scalapay? = nil,
                sepaDebit: SepaDebit? = nil,
                sequra: Sequra? = nil,
                sofort: Sofort? = nil,
                sunbit: Sunbit? = nil,
                swish: Swish? = nil,
                twint: Twint? = nil,
                upi: Upi? = nil,
                usBankAccount: UsBankAccount? = nil,
                wechatPay: WechatPay? = nil
            ) {
                self.acssDebit = acssDebit
                self.affirm = affirm
                self.afterpayClearpay = afterpayClearpay
                self.alipay = alipay
                self.alma = alma
                self.amazonPay = amazonPay
                self.auBecsDebit = auBecsDebit
                self.bacsDebit = bacsDebit
                self.bancontact = bancontact
                self.billie = billie
                self.boleto = boleto
                self._card = Boxed(wrappedValue: card)
                self.cashapp = cashapp
                self.customerBalance = customerBalance
                self.eps = eps
                self.fpx = fpx
                self.giropay = giropay
                self.grabpay = grabpay
                self.ideal = ideal
                self.kakaoPay = kakaoPay
                self.klarna = klarna
                self.konbini = konbini
                self.krCard = krCard
                self.link = link
                self.mobilepay = mobilepay
                self.multibanco = multibanco
                self.naverPay = naverPay
                self.oxxo = oxxo
                self.p24 = p24
                self.payco = payco
                self.paynow = paynow
                self.paypal = paypal
                self.payto = payto
                self.pix = pix
                self.revolutPay = revolutPay
                self.samsungPay = samsungPay
                self.satispay = satispay
                self.scalapay = scalapay
                self.sepaDebit = sepaDebit
                self.sequra = sequra
                self.sofort = sofort
                self.sunbit = sunbit
                self.swish = swish
                self.twint = twint
                self.upi = upi
                self.usBankAccount = usBankAccount
                self.wechatPay = wechatPay
            }

            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Currency supported by the bank account.
                public var currency: Currency?
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    currency: Currency? = nil,
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.currency = currency
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                    self.verificationMethod = verificationMethod
                }

                /// Currency supported by the bank account.
                public enum Currency: String, Codable, Hashable, Sendable {
                    case cad
                    case usd
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Bank account verification method.
                public enum VerificationMethod: String, Codable, Hashable, Sendable {
                    case automatic
                    case instant
                    case microdeposits
                }

                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// A URL for custom mandate text.
                    public var customMandateUrl: String?
                    /// List of Stripe products where this mandate can be selected automatically.
                    public var defaultFor: [DefaultFor]?
                    /// Description of the interval.
                    public var intervalDescription: String?
                    /// Payment schedule for the mandate.
                    public var paymentSchedule: PaymentSchedule?
                    /// Transaction type of the mandate.
                    public var transactionType: TransactionType?

                    public init(
                        customMandateUrl: String? = nil,
                        defaultFor: [DefaultFor]? = nil,
                        intervalDescription: String? = nil,
                        paymentSchedule: PaymentSchedule? = nil,
                        transactionType: TransactionType? = nil
                    ) {
                        self.customMandateUrl = customMandateUrl
                        self.defaultFor = defaultFor
                        self.intervalDescription = intervalDescription
                        self.paymentSchedule = paymentSchedule
                        self.transactionType = transactionType
                    }

                    public enum DefaultFor: String, Codable, Hashable, Sendable {
                        case invoice
                        case subscription
                    }

                    /// Payment schedule for the mandate.
                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case combined
                        case interval
                        case sporadic
                    }

                    /// Transaction type of the mandate.
                    public enum TransactionType: String, Codable, Hashable, Sendable {
                        case business
                        case personal
                    }
                }
            }

            public struct Affirm: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct AfterpayClearpay: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Alipay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Alma: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?

                public init(
                    captureMethod: String? = nil
                ) {
                    self.captureMethod = captureMethod
                }
            }

            public struct AmazonPay: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct AuBecsDebit: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    setupFutureUsage: String? = nil,
                    targetDate: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }
            }

            public struct BacsDebit: Codable, Hashable, Sendable {
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Prefix used to generate the Mandate reference.
                    public var referencePrefix: String?

                    public init(
                        referencePrefix: String? = nil
                    ) {
                        self.referencePrefix = referencePrefix
                    }
                }
            }

            public struct Bancontact: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Billie: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?

                public init(
                    captureMethod: String? = nil
                ) {
                    self.captureMethod = captureMethod
                }
            }

            public struct Boleto: Codable, Hashable, Sendable {
                /// The number of calendar days before a Boleto voucher expires.
                public var expiresAfterDays: Int?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    expiresAfterDays: Int? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.expiresAfterDays = expiresAfterDays
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Card: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                public var installments: Installments?
                /// Request ability to capture beyond the standard authorization validity window for this CheckoutSession.
                public var requestExtendedAuthorization: RequestExtendedAuthorization?
                /// Request ability to increment the authorization for this CheckoutSession.
                public var requestIncrementalAuthorization: RequestIncrementalAuthorization?
                /// Request ability to make multiple captures for this CheckoutSession.
                public var requestMulticapture: RequestMulticapture?
                /// Request ability to overcapture for this CheckoutSession.
                public var requestOvercapture: RequestOvercapture?
                /// We strongly recommend that you rely on our SCA Engine to automatically prompt your customers for authentication based.
                public var requestThreeDSecure: RequestThreeDSecure?
                public var restrictions: Restrictions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Provides information about a card payment that customers see on their statements.
                public var statementDescriptorSuffixKana: String?
                /// Provides information about a card payment that customers see on their statements.
                public var statementDescriptorSuffixKanji: String?

                public init(
                    captureMethod: String? = nil,
                    installments: Installments? = nil,
                    requestExtendedAuthorization: RequestExtendedAuthorization? = nil,
                    requestIncrementalAuthorization: RequestIncrementalAuthorization? = nil,
                    requestMulticapture: RequestMulticapture? = nil,
                    requestOvercapture: RequestOvercapture? = nil,
                    requestThreeDSecure: RequestThreeDSecure? = nil,
                    restrictions: Restrictions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    statementDescriptorSuffixKana: String? = nil,
                    statementDescriptorSuffixKanji: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.installments = installments
                    self.requestExtendedAuthorization = requestExtendedAuthorization
                    self.requestIncrementalAuthorization = requestIncrementalAuthorization
                    self.requestMulticapture = requestMulticapture
                    self.requestOvercapture = requestOvercapture
                    self.requestThreeDSecure = requestThreeDSecure
                    self.restrictions = restrictions
                    self.setupFutureUsage = setupFutureUsage
                    self.statementDescriptorSuffixKana = statementDescriptorSuffixKana
                    self.statementDescriptorSuffixKanji = statementDescriptorSuffixKanji
                }

                /// Request ability to capture beyond the standard authorization validity window for this CheckoutSession.
                public enum RequestExtendedAuthorization: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                /// Request ability to increment the authorization for this CheckoutSession.
                public enum RequestIncrementalAuthorization: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                /// Request ability to make multiple captures for this CheckoutSession.
                public enum RequestMulticapture: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                /// Request ability to overcapture for this CheckoutSession.
                public enum RequestOvercapture: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                /// We strongly recommend that you rely on our SCA Engine to automatically prompt your customers for authentication based.
                public enum RequestThreeDSecure: String, Codable, Hashable, Sendable {
                    case `any`
                    case automatic
                    case challenge
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public struct Installments: Codable, Hashable, Sendable {
                    /// Indicates if installments are enabled.
                    public var enabled: Bool?

                    public init(
                        enabled: Bool? = nil
                    ) {
                        self.enabled = enabled
                    }
                }

                public struct Restrictions: Codable, Hashable, Sendable {
                    /// The card brands to block.
                    public var brandsBlocked: [BrandsBlocked]?
                    /// Card funding types to block for this Checkout Session.
                    public var fundingTypesBlocked: [FundingTypesBlocked]?

                    public init(
                        brandsBlocked: [BrandsBlocked]? = nil,
                        fundingTypesBlocked: [FundingTypesBlocked]? = nil
                    ) {
                        self.brandsBlocked = brandsBlocked
                        self.fundingTypesBlocked = fundingTypesBlocked
                    }

                    public enum BrandsBlocked: String, Codable, Hashable, Sendable {
                        case americanExpress = "american_express"
                        case discoverGlobalNetwork = "discover_global_network"
                        case mastercard
                        case visa
                    }

                    public enum FundingTypesBlocked: String, Codable, Hashable, Sendable {
                        case credit
                        case debit
                        case prepaid
                    }
                }
            }

            public struct Cashapp: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct CustomerBalance: Codable, Hashable, Sendable {
                public var bankTransfer: BankTransfer?
                /// The funding method type to be used when there are not enough funds in the customer balance.
                public var fundingType: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    bankTransfer: BankTransfer? = nil,
                    fundingType: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.bankTransfer = bankTransfer
                    self.fundingType = fundingType
                    self.setupFutureUsage = setupFutureUsage
                }

                public struct BankTransfer: Codable, Hashable, Sendable {
                    public var euBankTransfer: Stripe.Shared.EuBankTransfer?
                    /// List of address types that should be returned in the financial_addresses response.
                    public var requestedAddressTypes: [RequestedAddressTypes]?
                    /// The bank transfer type that this PaymentIntent is allowed to use for funding Permitted values include.
                    public var `type`: Type?

                    public init(
                        euBankTransfer: Stripe.Shared.EuBankTransfer? = nil,
                        requestedAddressTypes: [RequestedAddressTypes]? = nil,
                        `type`: Type? = nil
                    ) {
                        self.euBankTransfer = euBankTransfer
                        self.requestedAddressTypes = requestedAddressTypes
                        self.`type` = `type`
                    }

                    public enum RequestedAddressTypes: String, Codable, Hashable, Sendable {
                        case aba
                        case iban
                        case sepa
                        case sortCode = "sort_code"
                        case spei
                        case swift
                        case zengin
                    }

                    /// The bank transfer type that this PaymentIntent is allowed to use for funding Permitted values include.
                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case euBankTransfer = "eu_bank_transfer"
                        case gbBankTransfer = "gb_bank_transfer"
                        case jpBankTransfer = "jp_bank_transfer"
                        case mxBankTransfer = "mx_bank_transfer"
                        case usBankTransfer = "us_bank_transfer"
                    }
                }
            }

            public struct Eps: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Fpx: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Giropay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Grabpay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Ideal: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct KakaoPay: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Klarna: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Konbini: Codable, Hashable, Sendable {
                /// The number of calendar days (between 1 and 60) after which Konbini payment instructions will expire.
                public var expiresAfterDays: Int?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    expiresAfterDays: Int? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.expiresAfterDays = expiresAfterDays
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct KrCard: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Link: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Mobilepay: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Multibanco: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct NaverPay: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Oxxo: Codable, Hashable, Sendable {
                /// The number of calendar days before an OXXO invoice expires.
                public var expiresAfterDays: Int?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    expiresAfterDays: Int? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.expiresAfterDays = expiresAfterDays
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct P24: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Payco: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Paynow: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Paypal: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Preferred locale of the PayPal checkout page that the customer is redirected to.
                public var preferredLocale: String?
                /// A reference of the PayPal transaction visible to customer which is mapped to PayPal's invoice ID.
                public var reference: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: String? = nil,
                    preferredLocale: String? = nil,
                    reference: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.preferredLocale = preferredLocale
                    self.reference = reference
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Payto: Codable, Hashable, Sendable {
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }

                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount that will be collected.
                    public var amount: Int?
                    /// The type of amount that will be collected.
                    public var amountType: AmountType?
                    /// Date, in YYYY-MM-DD format, after which payments will not be collected.
                    public var endDate: String?
                    /// The periodicity at which payments will be collected.
                    public var paymentSchedule: PaymentSchedule?
                    /// The number of payments that will be made during a payment period.
                    public var paymentsPerPeriod: Int?
                    /// The purpose for which payments are made.
                    public var purpose: Purpose?
                    /// Date, in YYYY-MM-DD format, from which payments will be collected.
                    public var startDate: String?

                    public init(
                        amount: Int? = nil,
                        amountType: AmountType? = nil,
                        endDate: String? = nil,
                        paymentSchedule: PaymentSchedule? = nil,
                        paymentsPerPeriod: Int? = nil,
                        purpose: Purpose? = nil,
                        startDate: String? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.endDate = endDate
                        self.paymentSchedule = paymentSchedule
                        self.paymentsPerPeriod = paymentsPerPeriod
                        self.purpose = purpose
                        self.startDate = startDate
                    }

                    /// The type of amount that will be collected.
                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }

                    /// The periodicity at which payments will be collected.
                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case adhoc
                        case annual
                        case daily
                        case fortnightly
                        case monthly
                        case quarterly
                        case semiAnnual = "semi_annual"
                        case weekly
                    }

                    /// The purpose for which payments are made.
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
                /// Determines if the amount includes the IOF tax.
                public var amountIncludesIof: AmountIncludesIof?
                /// The number of seconds after which Pix payment will expire.
                public var expiresAfterSeconds: Int?
                public var mandateOptions: Stripe.Shared.MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    amountIncludesIof: AmountIncludesIof? = nil,
                    expiresAfterSeconds: Int? = nil,
                    mandateOptions: Stripe.Shared.MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.amountIncludesIof = amountIncludesIof
                    self.expiresAfterSeconds = expiresAfterSeconds
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Determines if the amount includes the IOF tax.
                public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                    case always
                    case never
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct RevolutPay: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct SamsungPay: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Satispay: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?

                public init(
                    captureMethod: String? = nil
                ) {
                    self.captureMethod = captureMethod
                }
            }

            public struct Scalapay: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?

                public init(
                    captureMethod: String? = nil
                ) {
                    self.captureMethod = captureMethod
                }
            }

            public struct SepaDebit: Codable, Hashable, Sendable {
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Prefix used to generate the Mandate reference.
                    public var referencePrefix: String?

                    public init(
                        referencePrefix: String? = nil
                    ) {
                        self.referencePrefix = referencePrefix
                    }
                }
            }

            public struct Sequra: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?

                public init(
                    captureMethod: String? = nil
                ) {
                    self.captureMethod = captureMethod
                }
            }

            public struct Sofort: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Sunbit: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Swish: Codable, Hashable, Sendable {
                /// The order reference that will be displayed to customers in the Swish application.
                public var reference: String?

                public init(
                    reference: String? = nil
                ) {
                    self.reference = reference
                }
            }

            public struct Twint: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Upi: Codable, Hashable, Sendable {
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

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

                    /// One of `fixed` or `maximum`.
                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }
                }
            }

            public struct UsBankAccount: Codable, Hashable, Sendable {
                public var financialConnections: FinancialConnections?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    financialConnections: FinancialConnections? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.financialConnections = financialConnections
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                    self.verificationMethod = verificationMethod
                }

                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Bank account verification method.
                public enum VerificationMethod: String, Codable, Hashable, Sendable {
                    case automatic
                    case instant
                }

                public struct FinancialConnections: Codable, Hashable, Sendable {
                    public var filters: Filters?
                    /// The list of permissions to request.
                    public var permissions: [Permissions]?
                    /// Data features requested to be retrieved upon account creation.
                    public var prefetch: [Prefetch]?
                    /// For webview integrations only.
                    public var returnUrl: String?

                    public init(
                        filters: Filters? = nil,
                        permissions: [Permissions]? = nil,
                        prefetch: [Prefetch]? = nil,
                        returnUrl: String? = nil
                    ) {
                        self.filters = filters
                        self.permissions = permissions
                        self.prefetch = prefetch
                        self.returnUrl = returnUrl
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

                    public struct Filters: Codable, Hashable, Sendable {
                        /// The account subcategories to use to filter for possible accounts to link.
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

            public struct WechatPay: Codable, Hashable, Sendable {
                /// The app ID registered with WeChat Pay.
                public var appId: String?
                /// The client type that the end customer will pay from.
                public var client: Client?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    appId: String? = nil,
                    client: Client? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.appId = appId
                    self.client = client
                    self.setupFutureUsage = setupFutureUsage
                }

                /// The client type that the end customer will pay from.
                public enum Client: String, Codable, Hashable, Sendable {
                    case android
                    case ios
                    case web
                }
            }
        }

        public struct Permissions: Codable, Hashable, Sendable {
            /// Determines which entity is allowed to update the shipping details.
            public var updateShippingDetails: UpdateShippingDetails?

            public init(
                updateShippingDetails: UpdateShippingDetails? = nil
            ) {
                self.updateShippingDetails = updateShippingDetails
            }

            /// Determines which entity is allowed to update the shipping details.
            public enum UpdateShippingDetails: String, Codable, Hashable, Sendable {
                case clientOnly = "client_only"
                case serverOnly = "server_only"
            }
        }

        public struct PhoneNumberCollection: Codable, Hashable, Sendable {
            /// Indicates whether phone number collection is enabled for the session.
            public var enabled: Bool?

            public init(
                enabled: Bool? = nil
            ) {
                self.enabled = enabled
            }
        }

        public struct SavedPaymentMethodOptions: Codable, Hashable, Sendable {
            /// Uses the `allow_redisplay` value of each saved payment method to filter the set presented to a returning customer.
            public var allowRedisplayFilters: [AllowRedisplayFilters]?
            /// Enable customers to choose if they wish to remove their saved payment methods.
            public var paymentMethodRemove: PaymentMethodRemove?
            /// Enable customers to choose if they wish to save their payment method for future use.
            public var paymentMethodSave: PaymentMethodSave?

            public init(
                allowRedisplayFilters: [AllowRedisplayFilters]? = nil,
                paymentMethodRemove: PaymentMethodRemove? = nil,
                paymentMethodSave: PaymentMethodSave? = nil
            ) {
                self.allowRedisplayFilters = allowRedisplayFilters
                self.paymentMethodRemove = paymentMethodRemove
                self.paymentMethodSave = paymentMethodSave
            }

            public enum AllowRedisplayFilters: String, Codable, Hashable, Sendable {
                case always
                case limited
                case unspecified
            }

            /// Enable customers to choose if they wish to remove their saved payment methods.
            public enum PaymentMethodRemove: String, Codable, Hashable, Sendable {
                case disabled
                case enabled
            }

            /// Enable customers to choose if they wish to save their payment method for future use.
            public enum PaymentMethodSave: String, Codable, Hashable, Sendable {
                case disabled
                case enabled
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

        public struct ShippingCost: Codable, Hashable, Sendable {
            /// Total shipping cost before any discounts or taxes are applied.
            public var amountSubtotal: Int?
            /// Total tax amount applied due to shipping costs.
            public var amountTax: Int?
            /// Total shipping cost after discounts and taxes are applied.
            public var amountTotal: Int?
            /// The ID of the ShippingRate for this order.
            @Expandable<Stripe.Ref.ShippingRate> public var shippingRate: String?
            /// The taxes applied to the shipping rate.
            public var taxes: [Stripe.Shared.Taxes]?

            public init(
                amountSubtotal: Int? = nil,
                amountTax: Int? = nil,
                amountTotal: Int? = nil,
                shippingRate: String? = nil,
                taxes: [Stripe.Shared.Taxes]? = nil
            ) {
                self.amountSubtotal = amountSubtotal
                self.amountTax = amountTax
                self.amountTotal = amountTotal
                self._shippingRate = Expandable(id: shippingRate)
                self.taxes = taxes
            }
        }

        public struct ShippingOptions: Codable, Hashable, Sendable {
            /// A non-negative integer in cents representing how much to charge.
            public var shippingAmount: Int?
            /// The shipping rate.
            @Expandable<Stripe.Ref.ShippingRate> public var shippingRate: String?

            public init(
                shippingAmount: Int? = nil,
                shippingRate: String? = nil
            ) {
                self.shippingAmount = shippingAmount
                self._shippingRate = Expandable(id: shippingRate)
            }
        }

        public struct TaxIdCollection: Codable, Hashable, Sendable {
            /// Indicates whether tax ID collection is enabled for the session.
            public var enabled: Bool?
            /// Indicates whether a tax ID is required on the payment page.
            public var required: Required?

            public init(
                enabled: Bool? = nil,
                required: Required? = nil
            ) {
                self.enabled = enabled
                self.required = required
            }

            /// Indicates whether a tax ID is required on the payment page.
            public enum Required: String, Codable, Hashable, Sendable {
                case ifSupported = "if_supported"
                case never
            }
        }

        public struct TotalDetails: Codable, Hashable, Sendable {
            /// This is the sum of all the discounts.
            public var amountDiscount: Int?
            /// This is the sum of all the shipping amounts.
            public var amountShipping: Int?
            /// This is the sum of all the tax amounts.
            public var amountTax: Int?
            public var breakdown: Breakdown?

            public init(
                amountDiscount: Int? = nil,
                amountShipping: Int? = nil,
                amountTax: Int? = nil,
                breakdown: Breakdown? = nil
            ) {
                self.amountDiscount = amountDiscount
                self.amountShipping = amountShipping
                self.amountTax = amountTax
                self.breakdown = breakdown
            }

            public struct Breakdown: Codable, Hashable, Sendable {
                /// The aggregated discounts.
                public var discounts: [Stripe.Shared.Discounts]?
                /// The aggregated tax amounts by rate.
                public var taxes: [Stripe.Shared.Taxes]?

                public init(
                    discounts: [Stripe.Shared.Discounts]? = nil,
                    taxes: [Stripe.Shared.Taxes]? = nil
                ) {
                    self.discounts = discounts
                    self.taxes = taxes
                }
            }
        }

        public struct WalletOptions: Codable, Hashable, Sendable {
            public var link: Link?

            public init(
                link: Link? = nil
            ) {
                self.link = link
            }

            public struct Link: Codable, Hashable, Sendable {
                /// Describes whether Checkout should display Link.
                public var display: Display?

                public init(
                    display: Display? = nil
                ) {
                    self.display = display
                }

                /// Describes whether Checkout should display Link.
                public enum Display: String, Codable, Hashable, Sendable {
                    case auto
                    case never
                }
            }
        }
    }
}

extension Stripe.Ref.CheckoutSession: Stripe.ResourceReference {
    public typealias Model = Stripe.Checkout.Session
}
