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

extension Stripe.Checkout.Session {
    public enum Create {}
    public enum Expire {}
    public enum List {}
    public enum ListLineItems {}
    public enum Retrieve {}
    public enum Update {}
}

// POST /v1/checkout/sessions
extension Stripe.Checkout.Session.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// Settings for price localization with Adaptive Pricing.
        public var adaptivePricing: AdaptivePricing?
        /// Configure actions after a Checkout Session has expired.
        public var afterExpiration: AfterExpiration?
        /// Enables user redeemable promotion codes.
        public var allowPromotionCodes: Bool?
        /// A list of the types of payment methods (e.g., `card`) this Checkout Session can accept.
        public var allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]?
        /// Settings for automatic tax lookup for this session and resulting payments, invoices, and subscriptions.
        public var automaticTax: AutomaticTax?
        /// Specify whether Checkout should collect the customer's billing address.
        public var billingAddressCollection: BillingAddressCollection?
        /// The branding settings for the Checkout Session.
        public var brandingSettings: BrandingSettings?
        /// If set, Checkout displays a back button and customers will be directed to this URL if they decide to cancel payment.
        public var cancelUrl: String?
        /// A unique string to reference the Checkout Session.
        public var clientReferenceId: String?
        /// Configure fields for the Checkout Session to gather active consent from customers.
        public var consentCollection: ConsentCollection?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// Collect additional information from your customer using custom fields.
        public var customFields: [CustomFields]?
        /// Display additional text for your customers using custom text.
        public var customText: CustomText?
        /// ID of an existing Customer, if one exists.
        public var customer: String?
        /// ID of an existing Account, if one exists.
        public var customerAccount: String?
        /// Configure whether a Checkout Session creates a Customer during Session confirmation.
        public var customerCreation: CustomerCreation?
        /// If provided, this value will be used when the Customer object is created.
        public var customerEmail: String?
        /// Controls what fields on Customer can be updated by the Checkout Session.
        public var customerUpdate: CustomerUpdate?
        /// The coupon or promotion code to apply to this Session.
        public var discounts: [Discounts]?
        /// A list of the types of payment methods (e.g., `card`) that should be excluded from this Checkout Session.
        public var excludedPaymentMethodTypes: [ExcludedPaymentMethodTypes]?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The Epoch time in seconds at which the Checkout Session will expire.
        public var expiresAt: Date?
        /// The integration identifier for this Checkout Session.
        public var integrationIdentifier: String?
        /// Generate a post-purchase Invoice for one-time payments.
        public var invoiceCreation: InvoiceCreation?
        /// A list of items the customer is purchasing.
        public var lineItems: [LineItems]?
        /// The IETF language tag of the locale Checkout is displayed in.
        public var locale: Locale?
        /// Settings for Managed Payments for this Checkout Session and resulting PaymentIntents, Invoices, and Subscriptions.
        public var managedPayments: ManagedPayments?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The mode of the Checkout Session.
        public var mode: Mode?
        /// Controls name collection settings for the session.
        public var nameCollection: NameCollection?
        /// A list of optional items the customer can add to their order at checkout.
        public var optionalItems: [OptionalItems]?
        /// Where the user is coming from.
        public var originContext: OriginContext?
        /// A subset of parameters to be passed to PaymentIntent creation for Checkout Sessions in `payment` mode.
        public var paymentIntentData: PaymentIntentData?
        /// Specify whether Checkout should collect a payment method.
        public var paymentMethodCollection: PaymentMethodCollection?
        /// The ID of the payment method configuration to use with this Checkout session.
        public var paymentMethodConfiguration: String?
        /// This parameter allows you to set some attributes on the payment method created during a Checkout session.
        public var paymentMethodData: PaymentMethodData?
        /// Payment-method-specific configuration.
        public var paymentMethodOptions: PaymentMethodOptions?
        /// This property is used to set up permissions for various actions (for example, update) on the CheckoutSession object.
        public var permissions: Permissions?
        /// Controls phone number collection settings for the session.
        public var phoneNumberCollection: PhoneNumberCollection?
        /// This parameter applies to `ui_mode: embedded_page`.
        public var redirectOnCompletion: RedirectOnCompletion?
        /// The URL to redirect your customer back to after they authenticate or cancel their payment on the payment method's app.
        public var returnUrl: String?
        /// Controls saved payment method settings for the session.
        public var savedPaymentMethodOptions: SavedPaymentMethodOptions?
        /// A subset of parameters to be passed to SetupIntent creation for Checkout Sessions in `setup` mode.
        public var setupIntentData: SetupIntentData?
        /// When set, provides configuration for Checkout to collect a shipping address from a customer.
        public var shippingAddressCollection: ShippingAddressCollection?
        /// The shipping rate options to apply to this Session.
        public var shippingOptions: [ShippingOptions]?
        /// Describes the type of transaction being performed by Checkout in order to customize relevant text on the page, such.
        public var submitType: SubmitType?
        /// A subset of parameters to be passed to subscription creation for Checkout Sessions in `subscription` mode.
        public var subscriptionData: SubscriptionData?
        /// The URL to which Stripe should send customers when payment or setup is complete.
        public var successUrl: String?
        /// Controls tax ID collection during checkout.
        public var taxIdCollection: TaxIdCollection?
        /// The UI mode of the Session.
        public var uiMode: UiMode?
        /// Wallet-specific configuration.
        public var walletOptions: WalletOptions?

        public init(
            adaptivePricing: AdaptivePricing? = nil,
            afterExpiration: AfterExpiration? = nil,
            allowPromotionCodes: Bool? = nil,
            allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]? = nil,
            automaticTax: AutomaticTax? = nil,
            billingAddressCollection: BillingAddressCollection? = nil,
            brandingSettings: BrandingSettings? = nil,
            cancelUrl: String? = nil,
            clientReferenceId: String? = nil,
            consentCollection: ConsentCollection? = nil,
            currency: Stripe.Currency? = nil,
            customFields: [CustomFields]? = nil,
            customText: CustomText? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            customerCreation: CustomerCreation? = nil,
            customerEmail: String? = nil,
            customerUpdate: CustomerUpdate? = nil,
            discounts: [Discounts]? = nil,
            excludedPaymentMethodTypes: [ExcludedPaymentMethodTypes]? = nil,
            expand: [String]? = nil,
            expiresAt: Date? = nil,
            integrationIdentifier: String? = nil,
            invoiceCreation: InvoiceCreation? = nil,
            lineItems: [LineItems]? = nil,
            locale: Locale? = nil,
            managedPayments: ManagedPayments? = nil,
            metadata: [String: String]? = nil,
            mode: Mode? = nil,
            nameCollection: NameCollection? = nil,
            optionalItems: [OptionalItems]? = nil,
            originContext: OriginContext? = nil,
            paymentIntentData: PaymentIntentData? = nil,
            paymentMethodCollection: PaymentMethodCollection? = nil,
            paymentMethodConfiguration: String? = nil,
            paymentMethodData: PaymentMethodData? = nil,
            paymentMethodOptions: PaymentMethodOptions? = nil,
            permissions: Permissions? = nil,
            phoneNumberCollection: PhoneNumberCollection? = nil,
            redirectOnCompletion: RedirectOnCompletion? = nil,
            returnUrl: String? = nil,
            savedPaymentMethodOptions: SavedPaymentMethodOptions? = nil,
            setupIntentData: SetupIntentData? = nil,
            shippingAddressCollection: ShippingAddressCollection? = nil,
            shippingOptions: [ShippingOptions]? = nil,
            submitType: SubmitType? = nil,
            subscriptionData: SubscriptionData? = nil,
            successUrl: String? = nil,
            taxIdCollection: TaxIdCollection? = nil,
            uiMode: UiMode? = nil,
            walletOptions: WalletOptions? = nil
        ) {
            self.adaptivePricing = adaptivePricing
            self.afterExpiration = afterExpiration
            self.allowPromotionCodes = allowPromotionCodes
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.automaticTax = automaticTax
            self.billingAddressCollection = billingAddressCollection
            self.brandingSettings = brandingSettings
            self.cancelUrl = cancelUrl
            self.clientReferenceId = clientReferenceId
            self.consentCollection = consentCollection
            self.currency = currency
            self.customFields = customFields
            self.customText = customText
            self.customer = customer
            self.customerAccount = customerAccount
            self.customerCreation = customerCreation
            self.customerEmail = customerEmail
            self.customerUpdate = customerUpdate
            self.discounts = discounts
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.expiresAt = expiresAt
            self.integrationIdentifier = integrationIdentifier
            self.invoiceCreation = invoiceCreation
            self.lineItems = lineItems
            self.locale = locale
            self.managedPayments = managedPayments
            self.metadata = metadata
            self.mode = mode
            self.nameCollection = nameCollection
            self.optionalItems = optionalItems
            self.originContext = originContext
            self.paymentIntentData = paymentIntentData
            self.paymentMethodCollection = paymentMethodCollection
            self.paymentMethodConfiguration = paymentMethodConfiguration
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.permissions = permissions
            self.phoneNumberCollection = phoneNumberCollection
            self.redirectOnCompletion = redirectOnCompletion
            self.returnUrl = returnUrl
            self.savedPaymentMethodOptions = savedPaymentMethodOptions
            self.setupIntentData = setupIntentData
            self.shippingAddressCollection = shippingAddressCollection
            self.shippingOptions = shippingOptions
            self.submitType = submitType
            self.subscriptionData = subscriptionData
            self.successUrl = successUrl
            self.taxIdCollection = taxIdCollection
            self.uiMode = uiMode
            self.walletOptions = walletOptions
        }

        public enum AllowedPaymentMethodTypes: String, Codable, Hashable, Sendable {
            case acssDebit = "acss_debit"
            case affirm
            case afterpayClearpay = "afterpay_clearpay"
            case alipay
            case alma
            case amazonPay = "amazon_pay"
            case auBecsDebit = "au_becs_debit"
            case bacsDebit = "bacs_debit"
            case bancontact
            case billie
            case bizum
            case blik
            case boleto
            case card
            case cashapp
            case crypto
            case customerBalance = "customer_balance"
            case eps
            case fpx
            case giropay
            case grabpay
            case ideal
            case kakaoPay = "kakao_pay"
            case klarna
            case konbini
            case krCard = "kr_card"
            case link
            case mbWay = "mb_way"
            case mobilepay
            case multibanco
            case naverPay = "naver_pay"
            case nzBankAccount = "nz_bank_account"
            case oxxo
            case p24
            case payByBank = "pay_by_bank"
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case revolutPay = "revolut_pay"
            case samsungPay = "samsung_pay"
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

        public enum BillingAddressCollection: String, Codable, Hashable, Sendable {
            case auto
            case required
        }

        public enum CustomerCreation: String, Codable, Hashable, Sendable {
            case always
            case ifRequired = "if_required"
        }

        public enum ExcludedPaymentMethodTypes: String, Codable, Hashable, Sendable {
            case acssDebit = "acss_debit"
            case affirm
            case afterpayClearpay = "afterpay_clearpay"
            case alipay
            case alma
            case amazonPay = "amazon_pay"
            case auBecsDebit = "au_becs_debit"
            case bacsDebit = "bacs_debit"
            case bancontact
            case billie
            case bizum
            case blik
            case boleto
            case card
            case cashapp
            case crypto
            case customerBalance = "customer_balance"
            case eps
            case fpx
            case giropay
            case grabpay
            case ideal
            case kakaoPay = "kakao_pay"
            case klarna
            case konbini
            case krCard = "kr_card"
            case mbWay = "mb_way"
            case mobilepay
            case multibanco
            case naverPay = "naver_pay"
            case nzBankAccount = "nz_bank_account"
            case oxxo
            case p24
            case payByBank = "pay_by_bank"
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case revolutPay = "revolut_pay"
            case samsungPay = "samsung_pay"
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

        public enum Mode: String, Codable, Hashable, Sendable {
            case payment
            case setup
            case subscription
        }

        public enum OriginContext: String, Codable, Hashable, Sendable {
            case mobileApp = "mobile_app"
            case web
        }

        public enum PaymentMethodCollection: String, Codable, Hashable, Sendable {
            case always
            case ifRequired = "if_required"
        }

        public enum RedirectOnCompletion: String, Codable, Hashable, Sendable {
            case always
            case ifRequired = "if_required"
            case never
        }

        public enum SubmitType: String, Codable, Hashable, Sendable {
            case auto
            case book
            case donate
            case pay
            case subscribe
        }

        public enum UiMode: String, Codable, Hashable, Sendable {
            case elements
            case embeddedPage = "embedded_page"
            case form
            case hostedPage = "hosted_page"
        }

        /// Settings for price localization with Adaptive Pricing.
        public struct AdaptivePricing: Codable, Hashable, Sendable {
            /// If set to `true`, Adaptive Pricing is available on eligible sessions.
            public var enabled: Bool?

            public init(
                enabled: Bool? = nil
            ) {
                self.enabled = enabled
            }
        }

        /// Configure actions after a Checkout Session has expired.
        public struct AfterExpiration: Codable, Hashable, Sendable {
            /// Configure a Checkout Session that can be used to recover an expired session.
            public var recovery: Recovery?

            public init(
                recovery: Recovery? = nil
            ) {
                self.recovery = recovery
            }

            /// Configure a Checkout Session that can be used to recover an expired session.
            public struct Recovery: Codable, Hashable, Sendable {
                /// Enables user redeemable promotion codes on the recovered Checkout Sessions.
                public var allowPromotionCodes: Bool?
                /// If `true`, a recovery URL will be generated to recover this Checkout Session if it expires before a successful.
                public var enabled: Bool

                public init(
                    allowPromotionCodes: Bool? = nil,
                    enabled: Bool
                ) {
                    self.allowPromotionCodes = allowPromotionCodes
                    self.enabled = enabled
                }
            }
        }

        /// Settings for automatic tax lookup for this session and resulting payments, invoices, and subscriptions.
        public struct AutomaticTax: Codable, Hashable, Sendable {
            /// Controls how much address information Checkout collects when automatic_tax is enabled.
            public var addressCollectionPrecision: AddressCollectionPrecision?
            /// Set to `true` to calculate tax automatically using the customer's location.
            public var enabled: Bool
            /// The account that's liable for tax.
            public var liability: Liability?

            public init(
                addressCollectionPrecision: AddressCollectionPrecision? = nil,
                enabled: Bool,
                liability: Liability? = nil
            ) {
                self.addressCollectionPrecision = addressCollectionPrecision
                self.enabled = enabled
                self.liability = liability
            }

            public enum AddressCollectionPrecision: String, Codable, Hashable, Sendable {
                case full
                case minimal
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

        /// The branding settings for the Checkout Session.
        public struct BrandingSettings: Codable, Hashable, Sendable {
            /// A hex color value starting with `#` representing the background color for the Checkout Session.
            public var backgroundColor: String?
            /// The border style for the Checkout Session.
            public var borderStyle: BorderStyle?
            /// A hex color value starting with `#` representing the button color for the Checkout Session.
            public var buttonColor: String?
            /// A string to override the business name shown on the Checkout Session.
            public var displayName: String?
            /// The font family for the Checkout Session corresponding to one of the supported font families.
            public var fontFamily: FontFamily?
            /// The icon for the Checkout Session.
            public var icon: Icon?
            /// The logo for the Checkout Session.
            public var logo: Logo?

            public init(
                backgroundColor: String? = nil,
                borderStyle: BorderStyle? = nil,
                buttonColor: String? = nil,
                displayName: String? = nil,
                fontFamily: FontFamily? = nil,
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

            public enum BorderStyle: String, Codable, Hashable, Sendable {
                case value = ""
                case pill
                case rectangular
                case rounded
            }

            public enum FontFamily: String, Codable, Hashable, Sendable {
                case value = ""
                case beVietnamPro = "be_vietnam_pro"
                case bitter
                case chakraPetch = "chakra_petch"
                case `default`
                case hahmlet
                case inconsolata
                case inter
                case lato
                case lora
                case mPlus1Code = "m_plus_1_code"
                case montserrat
                case notoSans = "noto_sans"
                case notoSansJp = "noto_sans_jp"
                case notoSerif = "noto_serif"
                case nunito
                case openSans = "open_sans"
                case pridi
                case ptSans = "pt_sans"
                case ptSerif = "pt_serif"
                case raleway
                case roboto
                case robotoSlab = "roboto_slab"
                case sourceSansPro = "source_sans_pro"
                case titilliumWeb = "titillium_web"
                case ubuntuMono = "ubuntu_mono"
                case zenMaruGothic = "zen_maru_gothic"
            }

            /// The icon for the Checkout Session.
            public struct Icon: Codable, Hashable, Sendable {
                /// The ID of a File upload representing the icon.
                public var file: String?
                /// The type of image for the icon.
                public var `type`: Type
                /// The URL of the image.
                public var url: String?

                public init(
                    file: String? = nil,
                    `type`: Type,
                    url: String? = nil
                ) {
                    self.file = file
                    self.`type` = `type`
                    self.url = url
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case file
                    case url
                }
            }

            /// The logo for the Checkout Session.
            public struct Logo: Codable, Hashable, Sendable {
                /// The ID of a File upload representing the logo.
                public var file: String?
                /// The type of image for the logo.
                public var `type`: Type
                /// The URL of the image.
                public var url: String?

                public init(
                    file: String? = nil,
                    `type`: Type,
                    url: String? = nil
                ) {
                    self.file = file
                    self.`type` = `type`
                    self.url = url
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case file
                    case url
                }
            }
        }

        /// Configure fields for the Checkout Session to gather active consent from customers.
        public struct ConsentCollection: Codable, Hashable, Sendable {
            /// Determines the display of payment method reuse agreement text in the UI.
            public var paymentMethodReuseAgreement: PaymentMethodReuseAgreement?
            /// If set to `auto`, enables the collection of customer consent for promotional communications.
            public var promotions: Promotions?
            /// If set to `required`, it requires customers to check a terms of service checkbox before being able to pay.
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

            public enum Promotions: String, Codable, Hashable, Sendable {
                case auto
                case none
            }

            public enum TermsOfService: String, Codable, Hashable, Sendable {
                case none
                case required
            }

            /// Determines the display of payment method reuse agreement text in the UI.
            public struct PaymentMethodReuseAgreement: Codable, Hashable, Sendable {
                /// Determines the position and visibility of the payment method reuse agreement in the UI.
                public var position: Position

                public init(
                    position: Position
                ) {
                    self.position = position
                }

                public enum Position: String, Codable, Hashable, Sendable {
                    case auto
                    case hidden
                }
            }
        }

        public struct CustomFields: Codable, Hashable, Sendable {
            /// Configuration for `type=dropdown` fields.
            public var dropdown: Dropdown?
            /// String of your choice that your integration can use to reconcile this field.
            public var key: String
            /// The label for the field, displayed to the customer.
            public var label: Label
            /// Configuration for `type=numeric` fields.
            public var numeric: Numeric?
            /// Whether the customer is required to complete the field before completing the Checkout Session.
            public var optional: Bool?
            /// Configuration for `type=text` fields.
            public var text: Text?
            /// The type of the field.
            public var `type`: Type

            public init(
                dropdown: Dropdown? = nil,
                key: String,
                label: Label,
                numeric: Numeric? = nil,
                optional: Bool? = nil,
                text: Text? = nil,
                `type`: Type
            ) {
                self.dropdown = dropdown
                self.key = key
                self.label = label
                self.numeric = numeric
                self.optional = optional
                self.text = text
                self.`type` = `type`
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case dropdown
                case numeric
                case text
            }

            /// Configuration for `type=dropdown` fields.
            public struct Dropdown: Codable, Hashable, Sendable {
                /// The value that pre-fills the field on the payment page.
                public var defaultValue: String?
                /// The options available for the customer to select.
                public var options: [Options]

                public init(
                    defaultValue: String? = nil,
                    options: [Options]
                ) {
                    self.defaultValue = defaultValue
                    self.options = options
                }

                public struct Options: Codable, Hashable, Sendable {
                    /// The label for the option, displayed to the customer.
                    public var label: String
                    /// The value for this option, not displayed to the customer, used by your integration to reconcile the option selected.
                    public var value: String

                    public init(
                        label: String,
                        value: String
                    ) {
                        self.label = label
                        self.value = value
                    }
                }
            }

            /// The label for the field, displayed to the customer.
            public struct Label: Codable, Hashable, Sendable {
                /// Custom text for the label, displayed to the customer.
                public var custom: String
                /// The type of the label.
                public var `type`: String

                public init(
                    custom: String,
                    `type`: String
                ) {
                    self.custom = custom
                    self.`type` = `type`
                }
            }

            /// Configuration for `type=numeric` fields.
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

            /// Configuration for `type=text` fields.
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
        }

        /// Display additional text for your customers using custom text.
        public struct CustomText: Codable, Hashable, Sendable {
            /// Custom text that should be displayed after the payment confirmation button.
            public var afterSubmit: Stripe.Clearable<AfterSubmit>?
            /// Custom text that should be displayed alongside shipping address collection.
            public var shippingAddress: Stripe.Clearable<ShippingAddress>?
            /// Custom text that should be displayed alongside the payment confirmation button.
            public var submit: Stripe.Clearable<Submit>?
            /// Custom text that should be displayed in place of the default terms of service agreement text.
            public var termsOfServiceAcceptance: Stripe.Clearable<TermsOfServiceAcceptance>?

            public init(
                afterSubmit: Stripe.Clearable<AfterSubmit>? = nil,
                shippingAddress: Stripe.Clearable<ShippingAddress>? = nil,
                submit: Stripe.Clearable<Submit>? = nil,
                termsOfServiceAcceptance: Stripe.Clearable<TermsOfServiceAcceptance>? = nil
            ) {
                self.afterSubmit = afterSubmit
                self.shippingAddress = shippingAddress
                self.submit = submit
                self.termsOfServiceAcceptance = termsOfServiceAcceptance
            }

            public struct AfterSubmit: Codable, Hashable, Sendable {
                /// Text can be up to 1200 characters in length.
                public var message: String

                public init(
                    message: String
                ) {
                    self.message = message
                }
            }

            public struct ShippingAddress: Codable, Hashable, Sendable {
                /// Text can be up to 1200 characters in length.
                public var message: String

                public init(
                    message: String
                ) {
                    self.message = message
                }
            }

            public struct Submit: Codable, Hashable, Sendable {
                /// Text can be up to 1200 characters in length.
                public var message: String

                public init(
                    message: String
                ) {
                    self.message = message
                }
            }

            public struct TermsOfServiceAcceptance: Codable, Hashable, Sendable {
                /// Text can be up to 1200 characters in length.
                public var message: String

                public init(
                    message: String
                ) {
                    self.message = message
                }
            }
        }

        /// Controls what fields on Customer can be updated by the Checkout Session.
        public struct CustomerUpdate: Codable, Hashable, Sendable {
            /// Describes whether Checkout saves the billing address onto `customer.address`.
            public var address: Address?
            /// Describes whether Checkout saves the name onto `customer.name`.
            public var name: Name?
            /// Describes whether Checkout saves shipping information onto `customer.shipping`.
            public var shipping: Shipping?

            public init(
                address: Address? = nil,
                name: Name? = nil,
                shipping: Shipping? = nil
            ) {
                self.address = address
                self.name = name
                self.shipping = shipping
            }

            public enum Address: String, Codable, Hashable, Sendable {
                case auto
                case never
            }

            public enum Name: String, Codable, Hashable, Sendable {
                case auto
                case never
            }

            public enum Shipping: String, Codable, Hashable, Sendable {
                case auto
                case never
            }
        }

        public struct Discounts: Codable, Hashable, Sendable {
            /// The ID of the coupon to apply to this Session.
            public var coupon: String?
            /// The ID of a promotion code to apply to this Session.
            public var promotionCode: String?

            public init(
                coupon: String? = nil,
                promotionCode: String? = nil
            ) {
                self.coupon = coupon
                self.promotionCode = promotionCode
            }
        }

        /// Generate a post-purchase Invoice for one-time payments.
        public struct InvoiceCreation: Codable, Hashable, Sendable {
            /// Set to `true` to enable invoice creation.
            public var enabled: Bool
            /// Parameters passed when creating invoices for payment-mode Checkout Sessions.
            public var invoiceData: InvoiceData?

            public init(
                enabled: Bool,
                invoiceData: InvoiceData? = nil
            ) {
                self.enabled = enabled
                self.invoiceData = invoiceData
            }

            /// Parameters passed when creating invoices for payment-mode Checkout Sessions.
            public struct InvoiceData: Codable, Hashable, Sendable {
                /// The account tax IDs associated with the invoice.
                public var accountTaxIds: Stripe.Clearable<[String]>?
                /// Default custom fields to be displayed on invoices for this customer.
                public var customFields: Stripe.Clearable<[CustomFields]>?
                /// An arbitrary string attached to the object.
                public var description: String?
                /// Default footer to be displayed on invoices for this customer.
                public var footer: String?
                /// The connected account that issues the invoice.
                public var issuer: Issuer?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: [String: String]?
                /// Default options for invoice PDF rendering for this customer.
                public var renderingOptions: Stripe.Clearable<RenderingOptions>?

                public init(
                    accountTaxIds: Stripe.Clearable<[String]>? = nil,
                    customFields: Stripe.Clearable<[CustomFields]>? = nil,
                    description: String? = nil,
                    footer: String? = nil,
                    issuer: Issuer? = nil,
                    metadata: [String: String]? = nil,
                    renderingOptions: Stripe.Clearable<RenderingOptions>? = nil
                ) {
                    self.accountTaxIds = accountTaxIds
                    self.customFields = customFields
                    self.description = description
                    self.footer = footer
                    self.issuer = issuer
                    self.metadata = metadata
                    self.renderingOptions = renderingOptions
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

                public struct RenderingOptions: Codable, Hashable, Sendable {
                    /// How line-item prices and amounts will be displayed with respect to tax on invoice PDFs.
                    public var amountTaxDisplay: AmountTaxDisplay?
                    /// ID of the invoice rendering template to use for this invoice.
                    public var template: String?

                    public init(
                        amountTaxDisplay: AmountTaxDisplay? = nil,
                        template: String? = nil
                    ) {
                        self.amountTaxDisplay = amountTaxDisplay
                        self.template = template
                    }

                    public enum AmountTaxDisplay: String, Codable, Hashable, Sendable {
                        case value = ""
                        case excludeTax = "exclude_tax"
                        case includeInclusiveTax = "include_inclusive_tax"
                    }
                }
            }
        }

        public struct LineItems: Codable, Hashable, Sendable {
            /// When set, provides configuration for this item’s quantity to be adjusted by the customer during Checkout.
            public var adjustableQuantity: AdjustableQuantity?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: [String: String]?
            /// The ID of the Price or Plan object.
            public var price: String?
            /// Data used to generate a new Price object inline, for dynamic pricing when the amount isn't known ahead of time.
            public var priceData: PriceData?
            /// The quantity of the line item being purchased.
            public var quantity: Int?
            /// The tax rates which apply to this line item.
            public var taxRates: [String]?

            public init(
                adjustableQuantity: AdjustableQuantity? = nil,
                metadata: [String: String]? = nil,
                price: String? = nil,
                priceData: PriceData? = nil,
                quantity: Int? = nil,
                taxRates: [String]? = nil
            ) {
                self.adjustableQuantity = adjustableQuantity
                self.metadata = metadata
                self.price = price
                self.priceData = priceData
                self.quantity = quantity
                self.taxRates = taxRates
            }

            /// When set, provides configuration for this item’s quantity to be adjusted by the customer during Checkout.
            public struct AdjustableQuantity: Codable, Hashable, Sendable {
                /// Set to true if the quantity can be adjusted to any non-negative integer.
                public var enabled: Bool
                /// The maximum quantity the customer can purchase for the Checkout Session.
                public var maximum: Int?
                /// The minimum quantity the customer must purchase for the Checkout Session.
                public var minimum: Int?

                public init(
                    enabled: Bool,
                    maximum: Int? = nil,
                    minimum: Int? = nil
                ) {
                    self.enabled = enabled
                    self.maximum = maximum
                    self.minimum = minimum
                }
            }

            /// Data used to generate a new Price object inline, for dynamic pricing when the amount isn't known ahead of time.
            public struct PriceData: Codable, Hashable, Sendable {
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Stripe.Currency
                /// The ID of the Product that this Price will belong to.
                public var product: String?
                /// Data used to generate a new Product object inline.
                public var productData: ProductData?
                /// The recurring components of a price such as `interval` and `interval_count`.
                public var recurring: Recurring?
                /// Only required if a default tax behavior) was not provided in the Stripe Tax settings.
                public var taxBehavior: TaxBehavior?
                /// A non-negative integer in cents (or local equivalent) representing how much to charge.
                public var unitAmount: Int?
                /// Same as `unit_amount`, but accepts a decimal value in cents (or local equivalent) with at most 12 decimal places.
                public var unitAmountDecimal: String?

                public init(
                    currency: Stripe.Currency,
                    product: String? = nil,
                    productData: ProductData? = nil,
                    recurring: Recurring? = nil,
                    taxBehavior: TaxBehavior? = nil,
                    unitAmount: Int? = nil,
                    unitAmountDecimal: String? = nil
                ) {
                    self.currency = currency
                    self.product = product
                    self.productData = productData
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

                /// Data used to generate a new Product object inline.
                public struct ProductData: Codable, Hashable, Sendable {
                    /// The product's description, meant to be displayable to the customer.
                    public var description: String?
                    /// A list of up to 8 URLs of images for this product, meant to be displayable to the customer.
                    public var images: [String]?
                    /// Set of key-value pairs that you can attach to an object.
                    public var metadata: [String: String]?
                    /// The product's name, meant to be displayable to the customer.
                    public var name: String
                    /// A tax code ID.
                    public var taxCode: String?
                    /// Tax details for this product, including the tax code and an optional performance location.
                    public var taxDetails: TaxDetails?
                    /// A label that represents units of this product.
                    public var unitLabel: String?

                    public init(
                        description: String? = nil,
                        images: [String]? = nil,
                        metadata: [String: String]? = nil,
                        name: String,
                        taxCode: String? = nil,
                        taxDetails: TaxDetails? = nil,
                        unitLabel: String? = nil
                    ) {
                        self.description = description
                        self.images = images
                        self.metadata = metadata
                        self.name = name
                        self.taxCode = taxCode
                        self.taxDetails = taxDetails
                        self.unitLabel = unitLabel
                    }

                    /// Tax details for this product, including the tax code and an optional performance location.
                    public struct TaxDetails: Codable, Hashable, Sendable {
                        /// A tax location ID.
                        public var performanceLocation: String?
                        /// A tax code ID.
                        public var taxCode: String?

                        public init(
                            performanceLocation: String? = nil,
                            taxCode: String? = nil
                        ) {
                            self.performanceLocation = performanceLocation
                            self.taxCode = taxCode
                        }
                    }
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

        /// Settings for Managed Payments for this Checkout Session and resulting PaymentIntents, Invoices, and Subscriptions.
        public struct ManagedPayments: Codable, Hashable, Sendable {
            /// Set to `true` to enable Managed Payments, Stripe's merchant of record solution, for this session.
            public var enabled: Bool?

            public init(
                enabled: Bool? = nil
            ) {
                self.enabled = enabled
            }
        }

        /// Controls name collection settings for the session.
        public struct NameCollection: Codable, Hashable, Sendable {
            /// Controls settings applied for collecting the customer's business name on the session.
            public var business: Business?
            /// Controls settings applied for collecting the customer's individual name on the session.
            public var individual: Individual?

            public init(
                business: Business? = nil,
                individual: Individual? = nil
            ) {
                self.business = business
                self.individual = individual
            }

            /// Controls settings applied for collecting the customer's business name on the session.
            public struct Business: Codable, Hashable, Sendable {
                /// Enable business name collection on the Checkout Session.
                public var enabled: Bool
                /// Whether the customer is required to provide a business name before completing the Checkout Session.
                public var optional: Bool?

                public init(
                    enabled: Bool,
                    optional: Bool? = nil
                ) {
                    self.enabled = enabled
                    self.optional = optional
                }
            }

            /// Controls settings applied for collecting the customer's individual name on the session.
            public struct Individual: Codable, Hashable, Sendable {
                /// Enable individual name collection on the Checkout Session.
                public var enabled: Bool
                /// Whether the customer is required to provide their name before completing the Checkout Session.
                public var optional: Bool?

                public init(
                    enabled: Bool,
                    optional: Bool? = nil
                ) {
                    self.enabled = enabled
                    self.optional = optional
                }
            }
        }

        public struct OptionalItems: Codable, Hashable, Sendable {
            /// When set, provides configuration for the customer to adjust the quantity of the line item created when a customer.
            public var adjustableQuantity: AdjustableQuantity?
            /// The ID of the Price or Plan object.
            public var price: String
            /// The initial quantity of the line item created when a customer chooses to add this optional item to their order.
            public var quantity: Int

            public init(
                adjustableQuantity: AdjustableQuantity? = nil,
                price: String,
                quantity: Int
            ) {
                self.adjustableQuantity = adjustableQuantity
                self.price = price
                self.quantity = quantity
            }

            /// When set, provides configuration for the customer to adjust the quantity of the line item created when a customer.
            public struct AdjustableQuantity: Codable, Hashable, Sendable {
                /// Set to true if the quantity can be adjusted to any non-negative integer.
                public var enabled: Bool
                /// The maximum quantity of this item the customer can purchase.
                public var maximum: Int?
                /// The minimum quantity of this item the customer must purchase, if they choose to purchase it.
                public var minimum: Int?

                public init(
                    enabled: Bool,
                    maximum: Int? = nil,
                    minimum: Int? = nil
                ) {
                    self.enabled = enabled
                    self.maximum = maximum
                    self.minimum = minimum
                }
            }
        }

        /// A subset of parameters to be passed to PaymentIntent creation for Checkout Sessions in `payment` mode.
        public struct PaymentIntentData: Codable, Hashable, Sendable {
            /// The amount of the application fee (if any) that will be requested to be applied to the payment and transferred to the.
            public var applicationFeeAmount: Int?
            /// Controls when the funds will be captured from the customer's account.
            public var captureMethod: CaptureMethod?
            /// An arbitrary string attached to the object.
            public var description: String?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: [String: String]?
            /// The Stripe account ID for which these funds are intended.
            public var onBehalfOf: String?
            /// Email address that the receipt for the resulting payment will be sent to.
            public var receiptEmail: String?
            /// Indicates that you intend to make future payments with the payment method collected by this Checkout Session.
            public var setupFutureUsage: SetupFutureUsage?
            /// Shipping information for this payment.
            public var shipping: Shipping?
            /// Text that appears on the customer's statement as the statement descriptor for a non-card charge.
            public var statementDescriptor: String?
            /// Provides information about a card charge.
            public var statementDescriptorSuffix: String?
            /// The parameters used to automatically create a Transfer when the payment succeeds.
            public var transferData: TransferData?
            /// A string that identifies the resulting payment as part of a group.
            public var transferGroup: String?

            public init(
                applicationFeeAmount: Int? = nil,
                captureMethod: CaptureMethod? = nil,
                description: String? = nil,
                metadata: [String: String]? = nil,
                onBehalfOf: String? = nil,
                receiptEmail: String? = nil,
                setupFutureUsage: SetupFutureUsage? = nil,
                shipping: Shipping? = nil,
                statementDescriptor: String? = nil,
                statementDescriptorSuffix: String? = nil,
                transferData: TransferData? = nil,
                transferGroup: String? = nil
            ) {
                self.applicationFeeAmount = applicationFeeAmount
                self.captureMethod = captureMethod
                self.description = description
                self.metadata = metadata
                self.onBehalfOf = onBehalfOf
                self.receiptEmail = receiptEmail
                self.setupFutureUsage = setupFutureUsage
                self.shipping = shipping
                self.statementDescriptor = statementDescriptor
                self.statementDescriptorSuffix = statementDescriptorSuffix
                self.transferData = transferData
                self.transferGroup = transferGroup
            }

            public enum CaptureMethod: String, Codable, Hashable, Sendable {
                case automatic
                case automaticAsync = "automatic_async"
                case manual
            }

            public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                case offSession = "off_session"
                case onSession = "on_session"
            }

            /// Shipping information for this payment.
            public struct Shipping: Codable, Hashable, Sendable {
                /// Shipping address.
                public var address: Address
                /// The delivery service that shipped a physical product, such as Fedex, UPS, USPS, etc.
                public var carrier: String?
                /// Recipient name.
                public var name: String
                /// Recipient phone (including extension).
                public var phone: String?
                /// The tracking number for a physical product, obtained from the delivery service.
                public var trackingNumber: String?

                public init(
                    address: Address,
                    carrier: String? = nil,
                    name: String,
                    phone: String? = nil,
                    trackingNumber: String? = nil
                ) {
                    self.address = address
                    self.carrier = carrier
                    self.name = name
                    self.phone = phone
                    self.trackingNumber = trackingNumber
                }

                /// Shipping address.
                public struct Address: Codable, Hashable, Sendable {
                    /// City, district, suburb, town, or village.
                    public var city: String?
                    /// Two-letter country code (ISO 3166-1 alpha-2).
                    public var country: String?
                    /// Address line 1, such as the street, PO Box, or company name.
                    public var line1: String
                    /// Address line 2, such as the apartment, suite, unit, or building.
                    public var line2: String?
                    /// ZIP or postal code.
                    public var postalCode: String?
                    /// State, county, province, or region (ISO 3166-2).
                    public var state: String?

                    public init(
                        city: String? = nil,
                        country: String? = nil,
                        line1: String,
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

            /// The parameters used to automatically create a Transfer when the payment succeeds.
            public struct TransferData: Codable, Hashable, Sendable {
                /// The amount that will be transferred automatically when a charge succeeds.
                public var amount: Int?
                /// If specified, successful charges will be attributed to the destination account for tax reporting, and the funds from.
                public var destination: String

                public init(
                    amount: Int? = nil,
                    destination: String
                ) {
                    self.amount = amount
                    self.destination = destination
                }
            }
        }

        /// This parameter allows you to set some attributes on the payment method created during a Checkout session.
        public struct PaymentMethodData: Codable, Hashable, Sendable {
            /// Allow redisplay will be set on the payment method on confirmation and indicates whether this payment method can be.
            public var allowRedisplay: AllowRedisplay?

            public init(
                allowRedisplay: AllowRedisplay? = nil
            ) {
                self.allowRedisplay = allowRedisplay
            }

            public enum AllowRedisplay: String, Codable, Hashable, Sendable {
                case always
                case limited
                case unspecified
            }
        }

        /// Payment-method-specific configuration.
        public struct PaymentMethodOptions: Codable, Hashable, Sendable {
            /// contains details about the ACSS Debit payment method options.
            public var acssDebit: AcssDebit?
            /// contains details about the Affirm payment method options.
            public var affirm: Affirm?
            /// contains details about the Afterpay Clearpay payment method options.
            public var afterpayClearpay: AfterpayClearpay?
            /// contains details about the Alipay payment method options.
            public var alipay: Alipay?
            /// contains details about the Alma payment method options.
            public var alma: Alma?
            /// contains details about the AmazonPay payment method options.
            public var amazonPay: AmazonPay?
            /// contains details about the AU Becs Debit payment method options.
            public var auBecsDebit: AuBecsDebit?
            /// contains details about the Bacs Debit payment method options.
            public var bacsDebit: BacsDebit?
            /// contains details about the Bancontact payment method options.
            public var bancontact: Bancontact?
            /// contains details about the Billie payment method options.
            public var billie: Billie?
            /// contains details about the BLIK payment method options.
            public var blik: Blik?
            /// contains details about the Boleto payment method options.
            public var boleto: Boleto?
            /// contains details about the Card payment method options.
            public var card: Card?
            /// contains details about the Cashapp Pay payment method options.
            public var cashapp: Cashapp?
            /// contains details about the Crypto payment method options.
            public var crypto: Crypto?
            /// contains details about the Customer Balance payment method options.
            public var customerBalance: CustomerBalance?
            /// contains details about the DemoPay payment method options.
            public var demoPay: DemoPay?
            /// contains details about the EPS payment method options.
            public var eps: Eps?
            /// contains details about the FPX payment method options.
            public var fpx: Fpx?
            /// contains details about the Giropay payment method options.
            public var giropay: Giropay?
            /// contains details about the Grabpay payment method options.
            public var grabpay: Grabpay?
            /// contains details about the Ideal payment method options.
            public var ideal: Ideal?
            /// contains details about the Kakao Pay payment method options.
            public var kakaoPay: KakaoPay?
            /// contains details about the Klarna payment method options.
            public var klarna: Klarna?
            /// contains details about the Konbini payment method options.
            public var konbini: Konbini?
            /// contains details about the Korean card payment method options.
            public var krCard: KrCard?
            /// contains details about the Link payment method options (Link is also known as Onelink in the UK).
            public var link: Link?
            /// contains details about the Mobilepay payment method options.
            public var mobilepay: Mobilepay?
            /// contains details about the Multibanco payment method options.
            public var multibanco: Multibanco?
            /// contains details about the Naver Pay payment method options.
            public var naverPay: NaverPay?
            /// contains details about the OXXO payment method options.
            public var oxxo: Oxxo?
            /// contains details about the P24 payment method options.
            public var p24: P24?
            /// contains details about the Pay By Bank payment method options.
            public var payByBank: PayByBank?
            /// contains details about the PAYCO payment method options.
            public var payco: Payco?
            /// contains details about the PayNow payment method options.
            public var paynow: Paynow?
            /// contains details about the PayPal payment method options.
            public var paypal: Paypal?
            /// contains details about the PayTo payment method options.
            public var payto: Payto?
            /// contains details about the Pix payment method options.
            public var pix: Pix?
            /// contains details about the RevolutPay payment method options.
            public var revolutPay: RevolutPay?
            /// contains details about the Samsung Pay payment method options.
            public var samsungPay: SamsungPay?
            /// contains details about the Satispay payment method options.
            public var satispay: Satispay?
            /// contains details about the Scalapay payment method options.
            public var scalapay: Scalapay?
            /// contains details about the Sepa Debit payment method options.
            public var sepaDebit: SepaDebit?
            /// contains details about the SeQura payment method options.
            public var sequra: Sequra?
            /// contains details about the Sofort payment method options.
            public var sofort: Sofort?
            /// contains details about the Sunbit payment method options.
            public var sunbit: Sunbit?
            /// contains details about the Swish payment method options.
            public var swish: Swish?
            /// contains details about the TWINT payment method options.
            public var twint: Twint?
            /// contains details about the UPI payment method options.
            public var upi: Upi?
            /// contains details about the Us Bank Account payment method options.
            public var usBankAccount: UsBankAccount?
            /// contains details about the WeChat Pay payment method options.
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
                blik: Blik? = nil,
                boleto: Boleto? = nil,
                card: Card? = nil,
                cashapp: Cashapp? = nil,
                crypto: Crypto? = nil,
                customerBalance: CustomerBalance? = nil,
                demoPay: DemoPay? = nil,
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
                payByBank: PayByBank? = nil,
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
                self.blik = blik
                self.boleto = boleto
                self.card = card
                self.cashapp = cashapp
                self.crypto = crypto
                self.customerBalance = customerBalance
                self.demoPay = demoPay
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
                self.payByBank = payByBank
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

            /// contains details about the ACSS Debit payment method options.
            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Currency?
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?
                /// Verification method for the intent.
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

                public enum Currency: String, Codable, Hashable, Sendable {
                    case cad
                    case usd
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public enum VerificationMethod: String, Codable, Hashable, Sendable {
                    case automatic
                    case instant
                    case microdeposits
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// A URL for custom mandate text to render during confirmation step.
                    public var customMandateUrl: String?
                    /// List of Stripe products where this mandate can be selected automatically.
                    public var defaultFor: [DefaultFor]?
                    /// Description of the mandate interval.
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

                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case combined
                        case interval
                        case sporadic
                    }

                    public enum TransactionType: String, Codable, Hashable, Sendable {
                        case business
                        case personal
                    }
                }
            }

            /// contains details about the Affirm payment method options.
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

            /// contains details about the Afterpay Clearpay payment method options.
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

            /// contains details about the Alipay payment method options.
            public struct Alipay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            /// contains details about the Alma payment method options.
            public struct Alma: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?

                public init(
                    captureMethod: String? = nil
                ) {
                    self.captureMethod = captureMethod
                }
            }

            /// contains details about the AmazonPay payment method options.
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            /// contains details about the AU Becs Debit payment method options.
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

            /// contains details about the Bacs Debit payment method options.
            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Additional fields for Mandate creation.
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

            /// contains details about the Bancontact payment method options.
            public struct Bancontact: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            /// contains details about the Billie payment method options.
            public struct Billie: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?

                public init(
                    captureMethod: String? = nil
                ) {
                    self.captureMethod = captureMethod
                }
            }

            /// contains details about the BLIK payment method options.
            public struct Blik: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }

                /// Additional fields for Mandate creation.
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

            /// contains details about the Boleto payment method options.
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            /// contains details about the Card payment method options.
            public struct Card: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Installment options for card payments.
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
                /// Restrictions to apply to the card payment method.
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

                public enum RequestExtendedAuthorization: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestIncrementalAuthorization: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestMulticapture: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestOvercapture: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestThreeDSecure: String, Codable, Hashable, Sendable {
                    case `any`
                    case automatic
                    case challenge
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Installment options for card payments.
                public struct Installments: Codable, Hashable, Sendable {
                    /// Setting to true enables installments for this Checkout Session.
                    public var enabled: Bool?

                    public init(
                        enabled: Bool? = nil
                    ) {
                        self.enabled = enabled
                    }
                }

                /// Restrictions to apply to the card payment method.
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

            /// contains details about the Cashapp Pay payment method options.
            public struct Cashapp: Codable, Hashable, Sendable {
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            /// contains details about the Crypto payment method options.
            public struct Crypto: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            /// contains details about the Customer Balance payment method options.
            public struct CustomerBalance: Codable, Hashable, Sendable {
                /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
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

                /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
                public struct BankTransfer: Codable, Hashable, Sendable {
                    /// Configuration for eu_bank_transfer funding type.
                    public var euBankTransfer: EuBankTransfer?
                    /// List of address types that should be returned in the financial_addresses response.
                    public var requestedAddressTypes: [RequestedAddressTypes]?
                    /// The list of bank transfer types that this PaymentIntent is allowed to use for funding.
                    public var `type`: Type

                    public init(
                        euBankTransfer: EuBankTransfer? = nil,
                        requestedAddressTypes: [RequestedAddressTypes]? = nil,
                        `type`: Type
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

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case euBankTransfer = "eu_bank_transfer"
                        case gbBankTransfer = "gb_bank_transfer"
                        case jpBankTransfer = "jp_bank_transfer"
                        case mxBankTransfer = "mx_bank_transfer"
                        case usBankTransfer = "us_bank_transfer"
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

            /// contains details about the DemoPay payment method options.
            public struct DemoPay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            /// contains details about the EPS payment method options.
            public struct Eps: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            /// contains details about the FPX payment method options.
            public struct Fpx: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            /// contains details about the Giropay payment method options.
            public struct Giropay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            /// contains details about the Grabpay payment method options.
            public struct Grabpay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            /// contains details about the Ideal payment method options.
            public struct Ideal: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            /// contains details about the Kakao Pay payment method options.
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            /// contains details about the Klarna payment method options.
            public struct Klarna: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?
                /// Subscription details if the Checkout Session sets up a future subscription.
                public var subscriptions: Stripe.Clearable<[Subscriptions]>?

                public init(
                    captureMethod: String? = nil,
                    setupFutureUsage: String? = nil,
                    subscriptions: Stripe.Clearable<[Subscriptions]>? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                    self.subscriptions = subscriptions
                }

                public struct Subscriptions: Codable, Hashable, Sendable {
                    /// Unit of time between subscription charges.
                    public var interval: Interval
                    /// The number of intervals (specified in the `interval` attribute) between subscription charges.
                    public var intervalCount: Int?
                    /// Name for subscription.
                    public var name: String?
                    /// Describes the upcoming charge for this subscription.
                    public var nextBilling: NextBilling
                    /// A non-customer-facing reference to correlate subscription charges in the Klarna app.
                    public var reference: String

                    public init(
                        interval: Interval,
                        intervalCount: Int? = nil,
                        name: String? = nil,
                        nextBilling: NextBilling,
                        reference: String
                    ) {
                        self.interval = interval
                        self.intervalCount = intervalCount
                        self.name = name
                        self.nextBilling = nextBilling
                        self.reference = reference
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case week
                        case year
                    }

                    /// Describes the upcoming charge for this subscription.
                    public struct NextBilling: Codable, Hashable, Sendable {
                        /// The amount of the next charge for the subscription.
                        public var amount: Int
                        /// The date of the next charge for the subscription in YYYY-MM-DD format.
                        public var date: String

                        public init(
                            amount: Int,
                            date: String
                        ) {
                            self.amount = amount
                            self.date = date
                        }
                    }
                }
            }

            /// contains details about the Konbini payment method options.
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

            /// contains details about the Korean card payment method options.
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            /// contains details about the Link payment method options (Link is also known as Onelink in the UK).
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            /// contains details about the Mobilepay payment method options.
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

            /// contains details about the Multibanco payment method options.
            public struct Multibanco: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            /// contains details about the Naver Pay payment method options.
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            /// contains details about the OXXO payment method options.
            public struct Oxxo: Codable, Hashable, Sendable {
                /// The number of calendar days before an OXXO voucher expires.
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

            /// contains details about the P24 payment method options.
            public struct P24: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?
                /// Confirm that the payer has accepted the P24 terms and conditions.
                public var tosShownAndAccepted: Bool?

                public init(
                    setupFutureUsage: String? = nil,
                    tosShownAndAccepted: Bool? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                    self.tosShownAndAccepted = tosShownAndAccepted
                }
            }

            /// contains details about the Pay By Bank payment method options.
            public struct PayByBank: Codable, Hashable, Sendable {
                public init() {}
            }

            /// contains details about the PAYCO payment method options.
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

            /// contains details about the PayNow payment method options.
            public struct Paynow: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            /// contains details about the PayPal payment method options.
            public struct Paypal: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Preferred locale of the PayPal checkout page that the customer is redirected to.
                public var preferredLocale: PreferredLocale?
                /// A reference of the PayPal transaction visible to customer which is mapped to PayPal's invoice ID.
                public var reference: String?
                /// The risk correlation ID for an on-session payment using a saved PayPal payment method.
                public var riskCorrelationId: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    preferredLocale: PreferredLocale? = nil,
                    reference: String? = nil,
                    riskCorrelationId: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.preferredLocale = preferredLocale
                    self.reference = reference
                    self.riskCorrelationId = riskCorrelationId
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum PreferredLocale: String, Codable, Hashable, Sendable {
                    case csCZ = "cs-CZ"
                    case daDK = "da-DK"
                    case deAT = "de-AT"
                    case deDE = "de-DE"
                    case deLU = "de-LU"
                    case elGR = "el-GR"
                    case enGB = "en-GB"
                    case enUS = "en-US"
                    case esES = "es-ES"
                    case fiFI = "fi-FI"
                    case frBE = "fr-BE"
                    case frFR = "fr-FR"
                    case frLU = "fr-LU"
                    case huHU = "hu-HU"
                    case itIT = "it-IT"
                    case nlBE = "nl-BE"
                    case nlNL = "nl-NL"
                    case plPL = "pl-PL"
                    case ptPT = "pt-PT"
                    case skSK = "sk-SK"
                    case svSE = "sv-SE"
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            /// contains details about the PayTo payment method options.
            public struct Payto: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount that will be collected.
                    public var amount: Stripe.Clearable<Int>?
                    /// The type of amount that will be collected.
                    public var amountType: AmountType?
                    /// Date, in YYYY-MM-DD format, after which payments will not be collected.
                    public var endDate: String?
                    /// The periodicity at which payments will be collected.
                    public var paymentSchedule: PaymentSchedule?
                    /// The number of payments that will be made during a payment period.
                    public var paymentsPerPeriod: Stripe.Clearable<Int>?
                    /// The purpose for which payments are made.
                    public var purpose: Purpose?
                    /// Date, in YYYY-MM-DD format, from which payments will be collected.
                    public var startDate: String?

                    public init(
                        amount: Stripe.Clearable<Int>? = nil,
                        amountType: AmountType? = nil,
                        endDate: String? = nil,
                        paymentSchedule: PaymentSchedule? = nil,
                        paymentsPerPeriod: Stripe.Clearable<Int>? = nil,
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

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case value = ""
                        case fixed
                        case maximum
                    }

                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case value = ""
                        case adhoc
                        case annual
                        case daily
                        case fortnightly
                        case monthly
                        case quarterly
                        case semiAnnual = "semi_annual"
                        case weekly
                    }

                    public enum Purpose: String, Codable, Hashable, Sendable {
                        case value = ""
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

            /// contains details about the Pix payment method options.
            public struct Pix: Codable, Hashable, Sendable {
                /// Determines if the amount includes the IOF tax.
                public var amountIncludesIof: AmountIncludesIof?
                /// The number of seconds after PaymentIntent confirmation when the Pix expires (between 60 and 1209600, inclusive).
                public var expiresAfterSeconds: Int?
                /// Additional fields for mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    amountIncludesIof: AmountIncludesIof? = nil,
                    expiresAfterSeconds: Int? = nil,
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.amountIncludesIof = amountIncludesIof
                    self.expiresAfterSeconds = expiresAfterSeconds
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                    case always
                    case never
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }

                /// Additional fields for mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments.
                    public var amount: Int?
                    /// Determines if the amount includes the IOF tax.
                    public var amountIncludesIof: AmountIncludesIof?
                    /// Type of amount.
                    public var amountType: AmountType?
                    /// Three-letter ISO currency code, in lowercase.
                    public var currency: Stripe.Currency?
                    /// Date when the mandate expires and no further payments will be charged, in `YYYY-MM-DD`.
                    public var endDate: String?
                    /// Schedule at which the future payments will be charged.
                    public var paymentSchedule: PaymentSchedule?
                    /// Subscription name displayed to buyers in their bank app.
                    public var reference: String?
                    /// Start date of the mandate, in `YYYY-MM-DD`.
                    public var startDate: String?

                    public init(
                        amount: Int? = nil,
                        amountIncludesIof: AmountIncludesIof? = nil,
                        amountType: AmountType? = nil,
                        currency: Stripe.Currency? = nil,
                        endDate: String? = nil,
                        paymentSchedule: PaymentSchedule? = nil,
                        reference: String? = nil,
                        startDate: String? = nil
                    ) {
                        self.amount = amount
                        self.amountIncludesIof = amountIncludesIof
                        self.amountType = amountType
                        self.currency = currency
                        self.endDate = endDate
                        self.paymentSchedule = paymentSchedule
                        self.reference = reference
                        self.startDate = startDate
                    }

                    public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                        case always
                        case never
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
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

            /// contains details about the RevolutPay payment method options.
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            /// contains details about the Samsung Pay payment method options.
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

            /// contains details about the Satispay payment method options.
            public struct Satispay: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?

                public init(
                    captureMethod: String? = nil
                ) {
                    self.captureMethod = captureMethod
                }
            }

            /// contains details about the Scalapay payment method options.
            public struct Scalapay: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?

                public init(
                    captureMethod: String? = nil
                ) {
                    self.captureMethod = captureMethod
                }
            }

            /// contains details about the Sepa Debit payment method options.
            public struct SepaDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Additional fields for Mandate creation.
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

            /// contains details about the SeQura payment method options.
            public struct Sequra: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: String?

                public init(
                    captureMethod: String? = nil
                ) {
                    self.captureMethod = captureMethod
                }
            }

            /// contains details about the Sofort payment method options.
            public struct Sofort: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            /// contains details about the Sunbit payment method options.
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

            /// contains details about the Swish payment method options.
            public struct Swish: Codable, Hashable, Sendable {
                /// The order reference that will be displayed to customers in the Swish application.
                public var reference: String?

                public init(
                    reference: String? = nil
                ) {
                    self.reference = reference
                }
            }

            /// contains details about the TWINT payment method options.
            public struct Twint: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            /// contains details about the UPI payment method options.
            public struct Upi: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Additional fields for Mandate creation.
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

            /// contains details about the Us Bank Account payment method options.
            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Additional fields for Financial Connections Session creation.
                public var financialConnections: FinancialConnections?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?
                /// Verification method for the intent.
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

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public enum VerificationMethod: String, Codable, Hashable, Sendable {
                    case automatic
                    case instant
                }

                /// Additional fields for Financial Connections Session creation.
                public struct FinancialConnections: Codable, Hashable, Sendable {
                    /// The list of permissions to request.
                    public var permissions: [Permissions]?
                    /// List of data features that you would like to retrieve upon account creation.
                    public var prefetch: [Prefetch]?

                    public init(
                        permissions: [Permissions]? = nil,
                        prefetch: [Prefetch]? = nil
                    ) {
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
                }
            }

            /// contains details about the WeChat Pay payment method options.
            public struct WechatPay: Codable, Hashable, Sendable {
                /// The app ID registered with WeChat Pay.
                public var appId: String?
                /// The client type that the end customer will pay from.
                public var client: Client
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    appId: String? = nil,
                    client: Client,
                    setupFutureUsage: String? = nil
                ) {
                    self.appId = appId
                    self.client = client
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum Client: String, Codable, Hashable, Sendable {
                    case android
                    case ios
                    case web
                }
            }
        }

        /// This property is used to set up permissions for various actions (for example, update) on the CheckoutSession object.
        public struct Permissions: Codable, Hashable, Sendable {
            /// Determines which entity is allowed to update the shipping details.
            public var updateShippingDetails: UpdateShippingDetails?

            public init(
                updateShippingDetails: UpdateShippingDetails? = nil
            ) {
                self.updateShippingDetails = updateShippingDetails
            }

            public enum UpdateShippingDetails: String, Codable, Hashable, Sendable {
                case clientOnly = "client_only"
                case serverOnly = "server_only"
            }
        }

        /// Controls phone number collection settings for the session.
        public struct PhoneNumberCollection: Codable, Hashable, Sendable {
            /// Set to `true` to enable phone number collection.
            public var enabled: Bool

            public init(
                enabled: Bool
            ) {
                self.enabled = enabled
            }
        }

        /// Controls saved payment method settings for the session.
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

            public enum PaymentMethodRemove: String, Codable, Hashable, Sendable {
                case disabled
                case enabled
            }

            public enum PaymentMethodSave: String, Codable, Hashable, Sendable {
                case disabled
                case enabled
            }
        }

        /// A subset of parameters to be passed to SetupIntent creation for Checkout Sessions in `setup` mode.
        public struct SetupIntentData: Codable, Hashable, Sendable {
            /// An arbitrary string attached to the object.
            public var description: String?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: [String: String]?
            /// The Stripe account for which the setup is intended.
            public var onBehalfOf: String?

            public init(
                description: String? = nil,
                metadata: [String: String]? = nil,
                onBehalfOf: String? = nil
            ) {
                self.description = description
                self.metadata = metadata
                self.onBehalfOf = onBehalfOf
            }
        }

        /// When set, provides configuration for Checkout to collect a shipping address from a customer.
        public struct ShippingAddressCollection: Codable, Hashable, Sendable {
            /// An array of two-letter ISO country codes representing which countries Checkout should provide as options for shipping.
            public var allowedCountries: [AllowedCountries]

            public init(
                allowedCountries: [AllowedCountries]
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
            /// The ID of the Shipping Rate to use for this shipping option.
            public var shippingRate: String?
            /// Parameters to be passed to Shipping Rate creation for this shipping option.
            public var shippingRateData: ShippingRateData?

            public init(
                shippingRate: String? = nil,
                shippingRateData: ShippingRateData? = nil
            ) {
                self.shippingRate = shippingRate
                self.shippingRateData = shippingRateData
            }

            /// Parameters to be passed to Shipping Rate creation for this shipping option.
            public struct ShippingRateData: Codable, Hashable, Sendable {
                /// The estimated range for how long shipping will take, meant to be displayable to the customer.
                public var deliveryEstimate: DeliveryEstimate?
                /// The name of the shipping rate, meant to be displayable to the customer.
                public var displayName: String
                /// Describes a fixed amount to charge for shipping.
                public var fixedAmount: FixedAmount?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: [String: String]?
                /// Specifies whether the rate is considered inclusive of taxes or exclusive of taxes.
                public var taxBehavior: TaxBehavior?
                /// A tax code ID.
                public var taxCode: String?
                /// The type of calculation to use on the shipping rate.
                public var `type`: String?

                public init(
                    deliveryEstimate: DeliveryEstimate? = nil,
                    displayName: String,
                    fixedAmount: FixedAmount? = nil,
                    metadata: [String: String]? = nil,
                    taxBehavior: TaxBehavior? = nil,
                    taxCode: String? = nil,
                    `type`: String? = nil
                ) {
                    self.deliveryEstimate = deliveryEstimate
                    self.displayName = displayName
                    self.fixedAmount = fixedAmount
                    self.metadata = metadata
                    self.taxBehavior = taxBehavior
                    self.taxCode = taxCode
                    self.`type` = `type`
                }

                public enum TaxBehavior: String, Codable, Hashable, Sendable {
                    case exclusive
                    case inclusive
                    case unspecified
                }

                /// The estimated range for how long shipping will take, meant to be displayable to the customer.
                public struct DeliveryEstimate: Codable, Hashable, Sendable {
                    /// The upper bound of the estimated range.
                    public var maximum: Maximum?
                    /// The lower bound of the estimated range.
                    public var minimum: Minimum?

                    public init(
                        maximum: Maximum? = nil,
                        minimum: Minimum? = nil
                    ) {
                        self.maximum = maximum
                        self.minimum = minimum
                    }

                    /// The upper bound of the estimated range.
                    public struct Maximum: Codable, Hashable, Sendable {
                        /// A unit of time.
                        public var unit: Unit
                        /// Must be greater than 0.
                        public var value: Int

                        public init(
                            unit: Unit,
                            value: Int
                        ) {
                            self.unit = unit
                            self.value = value
                        }

                        public enum Unit: String, Codable, Hashable, Sendable {
                            case businessDay = "business_day"
                            case day
                            case hour
                            case month
                            case week
                        }
                    }

                    /// The lower bound of the estimated range.
                    public struct Minimum: Codable, Hashable, Sendable {
                        /// A unit of time.
                        public var unit: Unit
                        /// Must be greater than 0.
                        public var value: Int

                        public init(
                            unit: Unit,
                            value: Int
                        ) {
                            self.unit = unit
                            self.value = value
                        }

                        public enum Unit: String, Codable, Hashable, Sendable {
                            case businessDay = "business_day"
                            case day
                            case hour
                            case month
                            case week
                        }
                    }
                }

                /// Describes a fixed amount to charge for shipping.
                public struct FixedAmount: Codable, Hashable, Sendable {
                    /// A non-negative integer in cents representing how much to charge.
                    public var amount: Int
                    /// Three-letter ISO currency code, in lowercase.
                    public var currency: Stripe.Currency
                    /// Shipping rates defined in each available currency option.
                    public var currencyOptions: [String: CurrencyOptions]?

                    public init(
                        amount: Int,
                        currency: Stripe.Currency,
                        currencyOptions: [String: CurrencyOptions]? = nil
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.currencyOptions = currencyOptions
                    }

                    public struct CurrencyOptions: Codable, Hashable, Sendable {
                        /// A non-negative integer in cents representing how much to charge.
                        public var amount: Int
                        /// Specifies whether the rate is considered inclusive of taxes or exclusive of taxes.
                        public var taxBehavior: TaxBehavior?

                        public init(
                            amount: Int,
                            taxBehavior: TaxBehavior? = nil
                        ) {
                            self.amount = amount
                            self.taxBehavior = taxBehavior
                        }

                        public enum TaxBehavior: String, Codable, Hashable, Sendable {
                            case exclusive
                            case inclusive
                            case unspecified
                        }
                    }
                }
            }
        }

        /// A subset of parameters to be passed to subscription creation for Checkout Sessions in `subscription` mode.
        public struct SubscriptionData: Codable, Hashable, Sendable {
            /// A non-negative decimal between 0 and 100, with at most two decimal places.
            public var applicationFeePercent: Decimal?
            /// A future timestamp to anchor the subscription's billing cycle for new subscriptions.
            public var billingCycleAnchor: Date?
            /// Configures when the subscription schedule's billing cycle anchors to a specific day of the week or month.
            public var billingCycleAnchorConfig: BillingCycleAnchorConfig?
            /// Controls how prorations and invoices for subscriptions are calculated and orchestrated.
            public var billingMode: BillingMode?
            /// The tax rates that will apply to any subscription item that does not have `tax_rates` set.
            public var defaultTaxRates: [String]?
            /// The subscription's description, meant to be displayable to the customer.
            public var description: String?
            /// All invoices will be billed using the specified settings.
            public var invoiceSettings: InvoiceSettings?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: [String: String]?
            /// The account on behalf of which to charge, for each of the subscription's invoices.
            public var onBehalfOf: String?
            /// Specifies an interval for how often to bill for any pending invoice items.
            public var pendingInvoiceItemInterval: PendingInvoiceItemInterval?
            /// Determines how to handle prorations resulting from the `billing_cycle_anchor`.
            public var prorationBehavior: ProrationBehavior?
            /// If specified, the funds from the subscription's invoices will be transferred to the destination and the ID of the.
            public var transferData: TransferData?
            /// Unix timestamp representing the end of the trial period the customer will get before being charged for the first time.
            public var trialEnd: Date?
            /// Integer representing the number of trial period days before the customer is charged for the first time.
            public var trialPeriodDays: Int?
            /// Settings related to subscription trials.
            public var trialSettings: TrialSettings?

            public init(
                applicationFeePercent: Decimal? = nil,
                billingCycleAnchor: Date? = nil,
                billingCycleAnchorConfig: BillingCycleAnchorConfig? = nil,
                billingMode: BillingMode? = nil,
                defaultTaxRates: [String]? = nil,
                description: String? = nil,
                invoiceSettings: InvoiceSettings? = nil,
                metadata: [String: String]? = nil,
                onBehalfOf: String? = nil,
                pendingInvoiceItemInterval: PendingInvoiceItemInterval? = nil,
                prorationBehavior: ProrationBehavior? = nil,
                transferData: TransferData? = nil,
                trialEnd: Date? = nil,
                trialPeriodDays: Int? = nil,
                trialSettings: TrialSettings? = nil
            ) {
                self.applicationFeePercent = applicationFeePercent
                self.billingCycleAnchor = billingCycleAnchor
                self.billingCycleAnchorConfig = billingCycleAnchorConfig
                self.billingMode = billingMode
                self.defaultTaxRates = defaultTaxRates
                self.description = description
                self.invoiceSettings = invoiceSettings
                self.metadata = metadata
                self.onBehalfOf = onBehalfOf
                self.pendingInvoiceItemInterval = pendingInvoiceItemInterval
                self.prorationBehavior = prorationBehavior
                self.transferData = transferData
                self.trialEnd = trialEnd
                self.trialPeriodDays = trialPeriodDays
                self.trialSettings = trialSettings
            }

            public enum ProrationBehavior: String, Codable, Hashable, Sendable {
                case createProrations = "create_prorations"
                case none
            }

            /// Configures when the subscription schedule's billing cycle anchors to a specific day of the week or month.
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

            /// Specifies an interval for how often to bill for any pending invoice items.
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
                    /// Indicates how the subscription should change when the trial ends if the user did not provide a payment method.
                    public var missingPaymentMethod: MissingPaymentMethod

                    public init(
                        missingPaymentMethod: MissingPaymentMethod
                    ) {
                        self.missingPaymentMethod = missingPaymentMethod
                    }

                    public enum MissingPaymentMethod: String, Codable, Hashable, Sendable {
                        case cancel
                        case createInvoice = "create_invoice"
                        case pause
                    }
                }
            }
        }

        /// Controls tax ID collection during checkout.
        public struct TaxIdCollection: Codable, Hashable, Sendable {
            /// Enable tax ID collection during checkout.
            public var enabled: Bool
            /// Describes whether a tax ID is required during checkout.
            public var required: Required?

            public init(
                enabled: Bool,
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

        /// Wallet-specific configuration.
        public struct WalletOptions: Codable, Hashable, Sendable {
            /// contains details about the Link wallet options (Link is also known as Onelink in the UK).
            public var link: Link?

            public init(
                link: Link? = nil
            ) {
                self.link = link
            }

            /// contains details about the Link wallet options (Link is also known as Onelink in the UK).
            public struct Link: Codable, Hashable, Sendable {
                /// Specifies whether Checkout should display Link as a payment option.
                public var display: Display?

                public init(
                    display: Display? = nil
                ) {
                    self.display = display
                }

                public enum Display: String, Codable, Hashable, Sendable {
                    case auto
                    case never
                }
            }
        }
    }

    public typealias Response = Stripe.Checkout.Session
}

// POST /v1/checkout/sessions/{session}/expire
extension Stripe.Checkout.Session.Expire {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Checkout.Session
}

// GET /v1/checkout/sessions
extension Stripe.Checkout.Session.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Only return Checkout Sessions that were created during the given date interval.
        public var created: Stripe.RangeQuery?
        /// Only return the Checkout Sessions for the Customer specified.
        public var customer: String?
        /// Only return the Checkout Sessions for the Account specified.
        public var customerAccount: String?
        /// Only return the Checkout Sessions for the Customer details specified.
        public var customerDetails: CustomerDetails?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// Only return the Checkout Session for the PaymentIntent specified.
        public var paymentIntent: String?
        /// Only return the Checkout Sessions for the Payment Link specified.
        public var paymentLink: String?
        /// A cursor for use in pagination.
        public var startingAfter: String?
        /// Only return the Checkout Sessions matching the given status.
        public var status: Status?
        /// Only return the Checkout Session for the subscription specified.
        public var subscription: String?

        public init(
            created: Stripe.RangeQuery? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            customerDetails: CustomerDetails? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            paymentIntent: String? = nil,
            paymentLink: String? = nil,
            startingAfter: String? = nil,
            status: Status? = nil,
            subscription: String? = nil
        ) {
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.customerDetails = customerDetails
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.paymentIntent = paymentIntent
            self.paymentLink = paymentLink
            self.startingAfter = startingAfter
            self.status = status
            self.subscription = subscription
        }

        public enum Status: String, Codable, Hashable, Sendable {
            case complete
            case expired
            case open
        }

        /// Only return the Checkout Sessions for the Customer details specified.
        public struct CustomerDetails: Codable, Hashable, Sendable {
            /// Customer's email address.
            public var email: String

            public init(
                email: String
            ) {
                self.email = email
            }
        }
    }

    public typealias Response = Stripe.Page<Stripe.Checkout.Session>
}

// GET /v1/checkout/sessions/{session}/line_items
extension Stripe.Checkout.Session.ListLineItems {
    public struct Request: Codable, Hashable, Sendable {
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil
        ) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }

    public typealias Response = Stripe.Page<Stripe.Checkout.Session.LineItem>
}

// GET /v1/checkout/sessions/{session}
extension Stripe.Checkout.Session.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Checkout.Session
}

// POST /v1/checkout/sessions/{session}
extension Stripe.Checkout.Session.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// Information about the customer collected within the Checkout Session.
        public var collectedInformation: CollectedInformation?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A list of items the customer is purchasing.
        public var lineItems: [LineItems]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// A subset of parameters to apply to the PaymentIntent for Checkout Sessions in `payment` mode.
        public var paymentIntentData: PaymentIntentData?
        /// The shipping rate options to apply to this Session.
        public var shippingOptions: Stripe.Clearable<[ShippingOptions]>?

        public init(
            collectedInformation: CollectedInformation? = nil,
            expand: [String]? = nil,
            lineItems: [LineItems]? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            paymentIntentData: PaymentIntentData? = nil,
            shippingOptions: Stripe.Clearable<[ShippingOptions]>? = nil
        ) {
            self.collectedInformation = collectedInformation
            self.expand = expand
            self.lineItems = lineItems
            self.metadata = metadata
            self.paymentIntentData = paymentIntentData
            self.shippingOptions = shippingOptions
        }

        /// Information about the customer collected within the Checkout Session.
        public struct CollectedInformation: Codable, Hashable, Sendable {
            /// The shipping details to apply to this Session.
            public var shippingDetails: ShippingDetails?

            public init(
                shippingDetails: ShippingDetails? = nil
            ) {
                self.shippingDetails = shippingDetails
            }

            /// The shipping details to apply to this Session.
            public struct ShippingDetails: Codable, Hashable, Sendable {
                /// The address of the customer.
                public var address: Address
                /// The name of customer.
                public var name: String

                public init(
                    address: Address,
                    name: String
                ) {
                    self.address = address
                    self.name = name
                }

                /// The address of the customer.
                public struct Address: Codable, Hashable, Sendable {
                    /// City, district, suburb, town, or village.
                    public var city: String?
                    /// Two-letter country code (ISO 3166-1 alpha-2).
                    public var country: String
                    /// Address line 1, such as the street, PO Box, or company name.
                    public var line1: String
                    /// Address line 2, such as the apartment, suite, unit, or building.
                    public var line2: String?
                    /// ZIP or postal code.
                    public var postalCode: String?
                    /// State, county, province, or region (ISO 3166-2).
                    public var state: String?

                    public init(
                        city: String? = nil,
                        country: String,
                        line1: String,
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

        public struct LineItems: Codable, Hashable, Sendable {
            /// When set, provides configuration for this item’s quantity to be adjusted by the customer during Checkout.
            public var adjustableQuantity: AdjustableQuantity?
            /// ID of an existing line item.
            public var id: String?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: Stripe.Clearable<[String: String]>?
            /// The ID of the Price.
            public var price: String?
            /// Data used to generate a new Price object inline, for dynamic pricing when the amount isn't known ahead of time.
            public var priceData: PriceData?
            /// The quantity of the line item being purchased.
            public var quantity: Int?
            /// The tax rates which apply to this line item.
            public var taxRates: Stripe.Clearable<[String]>?

            public init(
                adjustableQuantity: AdjustableQuantity? = nil,
                id: String? = nil,
                metadata: Stripe.Clearable<[String: String]>? = nil,
                price: String? = nil,
                priceData: PriceData? = nil,
                quantity: Int? = nil,
                taxRates: Stripe.Clearable<[String]>? = nil
            ) {
                self.adjustableQuantity = adjustableQuantity
                self.id = id
                self.metadata = metadata
                self.price = price
                self.priceData = priceData
                self.quantity = quantity
                self.taxRates = taxRates
            }

            /// When set, provides configuration for this item’s quantity to be adjusted by the customer during Checkout.
            public struct AdjustableQuantity: Codable, Hashable, Sendable {
                /// Set to true if the quantity can be adjusted to any positive integer.
                public var enabled: Bool
                /// The maximum quantity the customer can purchase for the Checkout Session.
                public var maximum: Int?
                /// The minimum quantity the customer must purchase for the Checkout Session.
                public var minimum: Int?

                public init(
                    enabled: Bool,
                    maximum: Int? = nil,
                    minimum: Int? = nil
                ) {
                    self.enabled = enabled
                    self.maximum = maximum
                    self.minimum = minimum
                }
            }

            /// Data used to generate a new Price object inline, for dynamic pricing when the amount isn't known ahead of time.
            public struct PriceData: Codable, Hashable, Sendable {
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Stripe.Currency
                /// The ID of the Product that this Price will belong to.
                public var product: String?
                /// Data used to generate a new Product object inline.
                public var productData: ProductData?
                /// The recurring components of a price such as `interval` and `interval_count`.
                public var recurring: Recurring?
                /// Only required if a default tax behavior) was not provided in the Stripe Tax settings.
                public var taxBehavior: TaxBehavior?
                /// A non-negative integer in cents (or local equivalent) representing how much to charge.
                public var unitAmount: Int?
                /// Same as `unit_amount`, but accepts a decimal value in cents (or local equivalent) with at most 12 decimal places.
                public var unitAmountDecimal: String?

                public init(
                    currency: Stripe.Currency,
                    product: String? = nil,
                    productData: ProductData? = nil,
                    recurring: Recurring? = nil,
                    taxBehavior: TaxBehavior? = nil,
                    unitAmount: Int? = nil,
                    unitAmountDecimal: String? = nil
                ) {
                    self.currency = currency
                    self.product = product
                    self.productData = productData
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

                /// Data used to generate a new Product object inline.
                public struct ProductData: Codable, Hashable, Sendable {
                    /// The product's description, meant to be displayable to the customer.
                    public var description: String?
                    /// A list of up to 8 URLs of images for this product, meant to be displayable to the customer.
                    public var images: [String]?
                    /// Set of key-value pairs that you can attach to an object.
                    public var metadata: [String: String]?
                    /// The product's name, meant to be displayable to the customer.
                    public var name: String
                    /// A tax code ID.
                    public var taxCode: String?
                    /// Tax details for this product, including the tax code and an optional performance location.
                    public var taxDetails: TaxDetails?
                    /// A label that represents units of this product.
                    public var unitLabel: String?

                    public init(
                        description: String? = nil,
                        images: [String]? = nil,
                        metadata: [String: String]? = nil,
                        name: String,
                        taxCode: String? = nil,
                        taxDetails: TaxDetails? = nil,
                        unitLabel: String? = nil
                    ) {
                        self.description = description
                        self.images = images
                        self.metadata = metadata
                        self.name = name
                        self.taxCode = taxCode
                        self.taxDetails = taxDetails
                        self.unitLabel = unitLabel
                    }

                    /// Tax details for this product, including the tax code and an optional performance location.
                    public struct TaxDetails: Codable, Hashable, Sendable {
                        /// A tax location ID.
                        public var performanceLocation: String?
                        /// A tax code ID.
                        public var taxCode: String?

                        public init(
                            performanceLocation: String? = nil,
                            taxCode: String? = nil
                        ) {
                            self.performanceLocation = performanceLocation
                            self.taxCode = taxCode
                        }
                    }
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

        /// A subset of parameters to apply to the PaymentIntent for Checkout Sessions in `payment` mode.
        public struct PaymentIntentData: Codable, Hashable, Sendable {
            /// An arbitrary string attached to the object.
            public var description: String?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: Stripe.Clearable<[String: String]>?
            /// Indicates that you intend to make future payments with the payment method collected by this Checkout Session.
            public var setupFutureUsage: SetupFutureUsage?
            /// Text that appears on the customer's statement as the statement descriptor for a non-card charge.
            public var statementDescriptor: String?
            /// Provides information about a card charge.
            public var statementDescriptorSuffix: String?

            public init(
                description: String? = nil,
                metadata: Stripe.Clearable<[String: String]>? = nil,
                setupFutureUsage: SetupFutureUsage? = nil,
                statementDescriptor: String? = nil,
                statementDescriptorSuffix: String? = nil
            ) {
                self.description = description
                self.metadata = metadata
                self.setupFutureUsage = setupFutureUsage
                self.statementDescriptor = statementDescriptor
                self.statementDescriptorSuffix = statementDescriptorSuffix
            }

            public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                case value = ""
                case offSession = "off_session"
                case onSession = "on_session"
            }
        }

        public struct ShippingOptions: Codable, Hashable, Sendable {
            /// The ID of the Shipping Rate to use for this shipping option.
            public var shippingRate: String?
            /// Parameters to be passed to Shipping Rate creation for this shipping option.
            public var shippingRateData: ShippingRateData?

            public init(
                shippingRate: String? = nil,
                shippingRateData: ShippingRateData? = nil
            ) {
                self.shippingRate = shippingRate
                self.shippingRateData = shippingRateData
            }

            /// Parameters to be passed to Shipping Rate creation for this shipping option.
            public struct ShippingRateData: Codable, Hashable, Sendable {
                /// The estimated range for how long shipping will take, meant to be displayable to the customer.
                public var deliveryEstimate: DeliveryEstimate?
                /// The name of the shipping rate, meant to be displayable to the customer.
                public var displayName: String
                /// Describes a fixed amount to charge for shipping.
                public var fixedAmount: FixedAmount?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: [String: String]?
                /// Specifies whether the rate is considered inclusive of taxes or exclusive of taxes.
                public var taxBehavior: TaxBehavior?
                /// A tax code ID.
                public var taxCode: String?
                /// The type of calculation to use on the shipping rate.
                public var `type`: String?

                public init(
                    deliveryEstimate: DeliveryEstimate? = nil,
                    displayName: String,
                    fixedAmount: FixedAmount? = nil,
                    metadata: [String: String]? = nil,
                    taxBehavior: TaxBehavior? = nil,
                    taxCode: String? = nil,
                    `type`: String? = nil
                ) {
                    self.deliveryEstimate = deliveryEstimate
                    self.displayName = displayName
                    self.fixedAmount = fixedAmount
                    self.metadata = metadata
                    self.taxBehavior = taxBehavior
                    self.taxCode = taxCode
                    self.`type` = `type`
                }

                public enum TaxBehavior: String, Codable, Hashable, Sendable {
                    case exclusive
                    case inclusive
                    case unspecified
                }

                /// The estimated range for how long shipping will take, meant to be displayable to the customer.
                public struct DeliveryEstimate: Codable, Hashable, Sendable {
                    /// The upper bound of the estimated range.
                    public var maximum: Maximum?
                    /// The lower bound of the estimated range.
                    public var minimum: Minimum?

                    public init(
                        maximum: Maximum? = nil,
                        minimum: Minimum? = nil
                    ) {
                        self.maximum = maximum
                        self.minimum = minimum
                    }

                    /// The upper bound of the estimated range.
                    public struct Maximum: Codable, Hashable, Sendable {
                        /// A unit of time.
                        public var unit: Unit
                        /// Must be greater than 0.
                        public var value: Int

                        public init(
                            unit: Unit,
                            value: Int
                        ) {
                            self.unit = unit
                            self.value = value
                        }

                        public enum Unit: String, Codable, Hashable, Sendable {
                            case businessDay = "business_day"
                            case day
                            case hour
                            case month
                            case week
                        }
                    }

                    /// The lower bound of the estimated range.
                    public struct Minimum: Codable, Hashable, Sendable {
                        /// A unit of time.
                        public var unit: Unit
                        /// Must be greater than 0.
                        public var value: Int

                        public init(
                            unit: Unit,
                            value: Int
                        ) {
                            self.unit = unit
                            self.value = value
                        }

                        public enum Unit: String, Codable, Hashable, Sendable {
                            case businessDay = "business_day"
                            case day
                            case hour
                            case month
                            case week
                        }
                    }
                }

                /// Describes a fixed amount to charge for shipping.
                public struct FixedAmount: Codable, Hashable, Sendable {
                    /// A non-negative integer in cents representing how much to charge.
                    public var amount: Int
                    /// Three-letter ISO currency code, in lowercase.
                    public var currency: Stripe.Currency
                    /// Shipping rates defined in each available currency option.
                    public var currencyOptions: [String: CurrencyOptions]?

                    public init(
                        amount: Int,
                        currency: Stripe.Currency,
                        currencyOptions: [String: CurrencyOptions]? = nil
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.currencyOptions = currencyOptions
                    }

                    public struct CurrencyOptions: Codable, Hashable, Sendable {
                        /// A non-negative integer in cents representing how much to charge.
                        public var amount: Int
                        /// Specifies whether the rate is considered inclusive of taxes or exclusive of taxes.
                        public var taxBehavior: TaxBehavior?

                        public init(
                            amount: Int,
                            taxBehavior: TaxBehavior? = nil
                        ) {
                            self.amount = amount
                            self.taxBehavior = taxBehavior
                        }

                        public enum TaxBehavior: String, Codable, Hashable, Sendable {
                            case exclusive
                            case inclusive
                            case unspecified
                        }
                    }
                }
            }
        }
    }

    public typealias Response = Stripe.Checkout.Session
}
