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

/// ConfirmationTokens help transport client side data collected by Stripe JS over to your server for confirming a.
public struct ConfirmationToken: Codable, Hashable, Sendable, Identifiable {
    public typealias ID = String
    public let id: ID
    /// String representing the object's type.
    public let object: String
    /// Time at which the object was created.
    public var created: Date?
    /// Time at which this ConfirmationToken expires and can no longer be used to confirm a PaymentIntent or SetupIntent.
    public var expiresAt: Date?
    /// If the object exists in live mode, the value is `true`.
    public var livemode: Bool?
    /// Data used for generating a Mandate.
    public var mandateData: MandateData?
    /// Set of key-value pairs that you can attach to an object.
    public var metadata: [String: String]?
    /// ID of the PaymentIntent that this ConfirmationToken was used to confirm, or null if this ConfirmationToken has not.
    public var paymentIntent: String?
    /// Payment-method-specific configuration for this ConfirmationToken.
    public var paymentMethodOptions: PaymentMethodOptions?
    /// Payment details collected by the Payment Element, used to create a PaymentMethod when a PaymentIntent or SetupIntent.
    public var paymentMethodPreview: PaymentMethodPreview?
    /// Return URL used to confirm the Intent.
    public var returnUrl: String?
    /// Indicates that you intend to make future payments with this ConfirmationToken's payment method.
    public var setupFutureUsage: SetupFutureUsage?
    /// ID of the SetupIntent that this ConfirmationToken was used to confirm, or null if this ConfirmationToken has not yet.
    public var setupIntent: String?
    /// Shipping information collected on this ConfirmationToken.
    public var shipping: Shipping?
    /// Indicates whether the Stripe SDK is used to handle confirmation flow.
    public var useStripeSdk: Bool?

    public init(
        id: ID,
        object: String,
        created: Date? = nil,
        expiresAt: Date? = nil,
        livemode: Bool? = nil,
        mandateData: MandateData? = nil,
        metadata: [String: String]? = nil,
        paymentIntent: String? = nil,
        paymentMethodOptions: PaymentMethodOptions? = nil,
        paymentMethodPreview: PaymentMethodPreview? = nil,
        returnUrl: String? = nil,
        setupFutureUsage: SetupFutureUsage? = nil,
        setupIntent: String? = nil,
        shipping: Shipping? = nil,
        useStripeSdk: Bool? = nil
    ) {
        self.id = id
        self.object = object
        self.created = created
        self.expiresAt = expiresAt
        self.livemode = livemode
        self.mandateData = mandateData
        self.metadata = metadata
        self.paymentIntent = paymentIntent
        self.paymentMethodOptions = paymentMethodOptions
        self.paymentMethodPreview = paymentMethodPreview
        self.returnUrl = returnUrl
        self.setupFutureUsage = setupFutureUsage
        self.setupIntent = setupIntent
        self.shipping = shipping
        self.useStripeSdk = useStripeSdk
    }

    /// Indicates that you intend to make future payments with this ConfirmationToken's payment method.
    public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
        case offSession = "off_session"
        case onSession = "on_session"
    }

    /// Data used for generating a Mandate.
    public struct MandateData: Codable, Hashable, Sendable {
        public var customerAcceptance: CustomerAcceptance?

        public init(
            customerAcceptance: CustomerAcceptance? = nil
        ) {
            self.customerAcceptance = customerAcceptance
        }

        /// This hash contains details about the customer acceptance of the Mandate.
        public struct CustomerAcceptance: Codable, Hashable, Sendable {
            /// If this is a Mandate accepted online, this hash contains details about the online acceptance.
            public var online: Online?
            /// The type of customer acceptance information included with the Mandate.
            public var `type`: String?

            public init(
                online: Online? = nil,
                `type`: String? = nil
            ) {
                self.online = online
                self.`type` = `type`
            }

            /// This hash contains details about the online acceptance.
            public struct Online: Codable, Hashable, Sendable {
                /// The IP address from which the Mandate was accepted by the customer.
                public var ipAddress: String?
                /// The user agent of the browser from which the Mandate was accepted by the customer.
                public var userAgent: String?

                public init(
                    ipAddress: String? = nil,
                    userAgent: String? = nil
                ) {
                    self.ipAddress = ipAddress
                    self.userAgent = userAgent
                }
            }
        }
    }

    /// Payment-method-specific configuration.
    public struct PaymentMethodOptions: Codable, Hashable, Sendable {
        /// This hash contains the card payment method options.
        @Boxed public var card: Card?

        public init(
            card: Card? = nil
        ) {
            self._card = Boxed(wrappedValue: card)
        }

        /// This hash contains the card payment method options.
        public struct Card: Codable, Hashable, Sendable {
            /// The `cvc_update` Token collected from the Payment Element.
            public var cvcToken: String?
            public var installments: Installments?

            public init(
                cvcToken: String? = nil,
                installments: Installments? = nil
            ) {
                self.cvcToken = cvcToken
                self.installments = installments
            }

            /// Installment configuration for payments.
            public struct Installments: Codable, Hashable, Sendable {
                public var plan: Stripe.Shared.PaymentMethodDetailsCardInstallmentsPlan?

                public init(
                    plan: Stripe.Shared.PaymentMethodDetailsCardInstallmentsPlan? = nil
                ) {
                    self.plan = plan
                }
            }
        }
    }

    /// Details of the PaymentMethod collected by Payment Element.
    public struct PaymentMethodPreview: Codable, Hashable, Sendable {
        /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
        public var allowRedisplay: AllowRedisplay?
        public var billingDetails: Stripe.Shared.BillingDetails?
        /// The ID of the Customer to which this PaymentMethod is saved.
        @Expandable<Stripe.Ref.Customer> public var customer: String?
        public var customerAccount: String?
        /// The type of the PaymentMethod.
        public var `type`: Type?
        /// The payload `type` selects.
        public var details: Details

        fileprivate enum CodingKeys: String, CodingKey {
            case allowRedisplay
            case billingDetails
            case customer
            case customerAccount
            case `type`
            case acssDebit
            case affirm
            case afterpayClearpay
            case alipay
            case alma
            case amazonPay
            case auBecsDebit
            case bacsDebit
            case bancontact
            case billie
            case bizum
            case blik
            case boleto
            case card
            case cardPresent
            case cashapp
            case crypto
            case customerBalance
            case eps
            case fpx
            case giropay
            case grabpay
            case ideal
            case interacPresent
            case kakaoPay
            case klarna
            case konbini
            case krCard
            case link
            case mbWay
            case mobilepay
            case multibanco
            case naverPay
            case nzBankAccount
            case oxxo
            case p24
            case payByBank
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case revolutPay
            case samsungPay
            case satispay
            case scalapay
            case sepaDebit
            case sequra
            case sofort
            case sunbit
            case swish
            case twint
            case upi
            case usBankAccount
            case wechatPay
            case zip
        }

        public init(
            allowRedisplay: AllowRedisplay? = nil,
            billingDetails: Stripe.Shared.BillingDetails? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            `type`: Type? = nil,
            details: Details
        ) {
            self.allowRedisplay = allowRedisplay
            self.billingDetails = billingDetails
            self._customer = Expandable(id: customer)
            self.customerAccount = customerAccount
            self.`type` = `type`
            self.details = details
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.allowRedisplay = try container.decodeIfPresent(AllowRedisplay.self, forKey: .allowRedisplay)
            self.billingDetails = try container.decodeIfPresent(Stripe.Shared.BillingDetails.self, forKey: .billingDetails)
            self._customer = try container.decode(Expandable<Stripe.Ref.Customer>.self, forKey: .customer)
            self.customerAccount = try container.decodeIfPresent(String.self, forKey: .customerAccount)
            self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
            self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeIfPresent(allowRedisplay, forKey: .allowRedisplay)
            try container.encodeIfPresent(billingDetails, forKey: .billingDetails)
            try container.encode(_customer, forKey: .customer)
            try container.encodeIfPresent(customerAccount, forKey: .customerAccount)
            try container.encodeIfPresent(`type`, forKey: .`type`)
            try details.encode(into: &container)
        }

        /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
        public enum AllowRedisplay: String, Codable, Hashable, Sendable {
            case always
            case limited
            case unspecified
        }

        /// The type of the PaymentMethod.
        public enum `Type`: String, Codable, Hashable, Sendable {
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
            case cardPresent = "card_present"
            case cashapp
            case crypto
            case custom
            case customerBalance = "customer_balance"
            case eps
            case fpx
            case giropay
            case grabpay
            case ideal
            case interacPresent = "interac_present"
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

        public struct Card: Codable, Hashable, Sendable {
            /// Card brand.
            public var brand: String?
            /// Checks on Card address and CVC if provided.
            public var checks: Stripe.Shared.Checks?
            /// Two-letter ISO code representing the country of the card.
            public var country: String?
            /// A high-level description of the type of cards issued in this range.
            public var description: String?
            /// The brand to use when displaying the card, this accounts for customer's brand choice on dual-branded cards.
            public var displayBrand: String?
            /// Two-digit number representing the card's expiration month.
            public var expMonth: Int?
            /// Four-digit number representing the card's expiration year.
            public var expYear: Int?
            /// Uniquely identifies this particular card number.
            public var fingerprint: String?
            /// Card funding type.
            public var funding: String?
            /// Details of the original PaymentMethod that created this object.
            public var generatedFrom: Stripe.Shared.GeneratedFrom?
            /// Issuer identification number of the card.
            public var iin: String?
            /// The name of the card's issuing bank.
            public var issuer: String?
            /// The last four digits of the card.
            public var last4: String?
            /// Contains information about card networks that can be used to process the payment.
            public var networks: Stripe.Shared.Networks?
            /// Status of a card based on the card issuer.
            public var regulatedStatus: RegulatedStatus?
            /// Contains details on how this Card may be used for 3D Secure authentication.
            public var threeDSecureUsage: Stripe.Shared.ThreeDSecureUsage?
            /// If this Card is part of a card wallet, this contains the details of the card wallet.
            public var wallet: Wallet?

            public init(
                brand: String? = nil,
                checks: Stripe.Shared.Checks? = nil,
                country: String? = nil,
                description: String? = nil,
                displayBrand: String? = nil,
                expMonth: Int? = nil,
                expYear: Int? = nil,
                fingerprint: String? = nil,
                funding: String? = nil,
                generatedFrom: Stripe.Shared.GeneratedFrom? = nil,
                iin: String? = nil,
                issuer: String? = nil,
                last4: String? = nil,
                networks: Stripe.Shared.Networks? = nil,
                regulatedStatus: RegulatedStatus? = nil,
                threeDSecureUsage: Stripe.Shared.ThreeDSecureUsage? = nil,
                wallet: Wallet? = nil
            ) {
                self.brand = brand
                self.checks = checks
                self.country = country
                self.description = description
                self.displayBrand = displayBrand
                self.expMonth = expMonth
                self.expYear = expYear
                self.fingerprint = fingerprint
                self.funding = funding
                self.generatedFrom = generatedFrom
                self.iin = iin
                self.issuer = issuer
                self.last4 = last4
                self.networks = networks
                self.regulatedStatus = regulatedStatus
                self.threeDSecureUsage = threeDSecureUsage
                self.wallet = wallet
            }

            /// Status of a card based on the card issuer.
            public enum RegulatedStatus: String, Codable, Hashable, Sendable {
                case regulated
                case unregulated
            }

            public struct Wallet: Codable, Hashable, Sendable {
                /// The last four digits of the device account number.
                public var dynamicLast4: String?
                /// The type of the card wallet, one of `amex_express_checkout`, `apple_pay`, `google_pay`, `masterpass`, `samsung_pay`.
                public var `type`: Type?
                /// The payload `type` selects.
                public var details: Details

                fileprivate enum CodingKeys: String, CodingKey {
                    case dynamicLast4
                    case `type`
                    case amexExpressCheckout
                    case applePay
                    case googlePay
                    case link
                    case masterpass
                    case samsungPay
                    case visaCheckout
                }

                public init(
                    dynamicLast4: String? = nil,
                    `type`: Type? = nil,
                    details: Details
                ) {
                    self.dynamicLast4 = dynamicLast4
                    self.`type` = `type`
                    self.details = details
                }

                public init(from decoder: any Decoder) throws {
                    let container = try decoder.container(keyedBy: CodingKeys.self)
                    self.dynamicLast4 = try container.decodeIfPresent(String.self, forKey: .dynamicLast4)
                    self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
                    self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
                }

                public func encode(to encoder: any Encoder) throws {
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encodeIfPresent(dynamicLast4, forKey: .dynamicLast4)
                    try container.encodeIfPresent(`type`, forKey: .`type`)
                    try details.encode(into: &container)
                }

                /// The type of the card wallet, one of `amex_express_checkout`, `apple_pay`, `google_pay`, `masterpass`, `samsung_pay`.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case amexExpressCheckout = "amex_express_checkout"
                    case applePay = "apple_pay"
                    case googlePay = "google_pay"
                    case link
                    case masterpass
                    case samsungPay = "samsung_pay"
                    case visaCheckout = "visa_checkout"
                }

                public struct Link: Codable, Hashable, Sendable {
                    public init() {}
                }

                /// The payload `type` selects; `unknown` carries a type this package does not model.
                public indirect enum Details: Hashable, Sendable {
                    case amexExpressCheckout(Stripe.Shared.AmexExpressCheckout)
                    case applePay(Stripe.Shared.PaymentMethodCardWalletApplePay)
                    case googlePay(Stripe.Shared.PaymentMethodCardWalletGooglePay)
                    case link(Link)
                    case masterpass(Stripe.Shared.Masterpass)
                    case samsungPay(Stripe.Shared.SamsungPay)
                    case visaCheckout(Stripe.Shared.VisaCheckout)
                    case unknown(type: String)

                    public var amexExpressCheckout: Stripe.Shared.AmexExpressCheckout? {
                        if case .amexExpressCheckout(let value) = self { return value }
                        return nil
                    }
                    public var applePay: Stripe.Shared.PaymentMethodCardWalletApplePay? {
                        if case .applePay(let value) = self { return value }
                        return nil
                    }
                    public var googlePay: Stripe.Shared.PaymentMethodCardWalletGooglePay? {
                        if case .googlePay(let value) = self { return value }
                        return nil
                    }
                    public var link: Link? {
                        if case .link(let value) = self { return value }
                        return nil
                    }
                    public var masterpass: Stripe.Shared.Masterpass? {
                        if case .masterpass(let value) = self { return value }
                        return nil
                    }
                    public var samsungPay: Stripe.Shared.SamsungPay? {
                        if case .samsungPay(let value) = self { return value }
                        return nil
                    }
                    public var visaCheckout: Stripe.Shared.VisaCheckout? {
                        if case .visaCheckout(let value) = self { return value }
                        return nil
                    }

                    fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                        switch type {
                        case "amex_express_checkout":
                            if let value = try container.decodeIfPresent(Stripe.Shared.AmexExpressCheckout.self, forKey: .amexExpressCheckout) {
                                self = .amexExpressCheckout(value)
                            } else {
                                self = .unknown(type: type)
                            }
                        case "apple_pay":
                            if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodCardWalletApplePay.self, forKey: .applePay) {
                                self = .applePay(value)
                            } else {
                                self = .unknown(type: type)
                            }
                        case "google_pay":
                            if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodCardWalletGooglePay.self, forKey: .googlePay) {
                                self = .googlePay(value)
                            } else {
                                self = .unknown(type: type)
                            }
                        case "link":
                            if let value = try container.decodeIfPresent(Link.self, forKey: .link) {
                                self = .link(value)
                            } else {
                                self = .unknown(type: type)
                            }
                        case "masterpass":
                            if let value = try container.decodeIfPresent(Stripe.Shared.Masterpass.self, forKey: .masterpass) {
                                self = .masterpass(value)
                            } else {
                                self = .unknown(type: type)
                            }
                        case "samsung_pay":
                            if let value = try container.decodeIfPresent(Stripe.Shared.SamsungPay.self, forKey: .samsungPay) {
                                self = .samsungPay(value)
                            } else {
                                self = .unknown(type: type)
                            }
                        case "visa_checkout":
                            if let value = try container.decodeIfPresent(Stripe.Shared.VisaCheckout.self, forKey: .visaCheckout) {
                                self = .visaCheckout(value)
                            } else {
                                self = .unknown(type: type)
                            }
                        default: self = .unknown(type: type)
                        }
                    }

                    fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                        switch self {
                        case .amexExpressCheckout(let value): try container.encode(value, forKey: .amexExpressCheckout)
                        case .applePay(let value): try container.encode(value, forKey: .applePay)
                        case .googlePay(let value): try container.encode(value, forKey: .googlePay)
                        case .link(let value): try container.encode(value, forKey: .link)
                        case .masterpass(let value): try container.encode(value, forKey: .masterpass)
                        case .samsungPay(let value): try container.encode(value, forKey: .samsungPay)
                        case .visaCheckout(let value): try container.encode(value, forKey: .visaCheckout)
                        default: break
                        }
                    }
                }
            }
        }

        public struct Link: Codable, Hashable, Sendable {
            /// Account owner's email address.
            public var email: String?
            /// [Deprecated] This is a legacy parameter that no longer has any function.
            public var persistentToken: String?

            public init(
                email: String? = nil,
                persistentToken: String? = nil
            ) {
                self.email = email
                self.persistentToken = persistentToken
            }
        }

        /// The payload `type` selects; `unknown` carries a type this package does not model.
        public indirect enum Details: Hashable, Sendable {
            case acssDebit(Stripe.Shared.PaymentMethodAcssDebit)
            case affirm(Stripe.Shared.Affirm)
            case afterpayClearpay(Stripe.Shared.AfterpayClearpay)
            case alipay(Stripe.Shared.Alipay)
            case alma(Stripe.Shared.Alma)
            case amazonPay(Stripe.Shared.AmazonPay)
            case auBecsDebit(Stripe.Shared.AuBecsDebit)
            case bacsDebit(Stripe.Shared.BacsDebit)
            case bancontact(Stripe.Shared.PaymentMethodBancontact)
            case billie(Stripe.Shared.Billie)
            case bizum(Stripe.Shared.Bizum)
            case blik(Stripe.Shared.Blik)
            case boleto(Stripe.Shared.Boleto)
            case card(Card)
            case cardPresent(Stripe.Shared.PaymentMethodCardPresent)
            case cashapp(Stripe.Shared.Cashapp)
            case crypto(Stripe.Shared.PaymentMethodCrypto)
            case customerBalance(Stripe.Shared.PaymentMethodCustomerBalance)
            case eps(Stripe.Shared.Eps)
            case fpx(Stripe.Shared.PaymentMethodFpx)
            case giropay(Stripe.Shared.Giropay)
            case grabpay(Stripe.Shared.PaymentMethodGrabpay)
            case ideal(Stripe.Shared.Ideal)
            case interacPresent(Stripe.Shared.PaymentMethodInteracPresent)
            case kakaoPay(Stripe.Shared.KakaoPay)
            case klarna(Stripe.Shared.Klarna)
            case konbini(Stripe.Shared.PaymentMethodKonbini)
            case krCard(Stripe.Shared.PaymentMethodKrCard)
            case link(Link)
            case mbWay(Stripe.Shared.MbWay)
            case mobilepay(Stripe.Shared.Mobilepay)
            case multibanco(Stripe.Shared.Multibanco)
            case naverPay(Stripe.Shared.NaverPay)
            case nzBankAccount(Stripe.Shared.NzBankAccount)
            case oxxo(Stripe.Shared.Oxxo)
            case p24(Stripe.Shared.P24)
            case payByBank(Stripe.Shared.PayByBank)
            case payco(Stripe.Shared.Payco)
            case paynow(Stripe.Shared.Paynow)
            case paypal(Stripe.Shared.PaymentMethodPaypal)
            case paypay(Stripe.Shared.Paypay)
            case payto(Stripe.Shared.PaymentMethodPayto)
            case pix(Stripe.Shared.Pix)
            case promptpay(Stripe.Shared.Promptpay)
            case revolutPay(Stripe.Shared.RevolutPay)
            case samsungPay(Stripe.Shared.PaymentMethodSamsungPay)
            case satispay(Stripe.Shared.Satispay)
            case scalapay(Stripe.Shared.Scalapay)
            case sepaDebit(Stripe.Shared.SepaDebit)
            case sequra(Stripe.Shared.Sequra)
            case sofort(Stripe.Shared.Sofort)
            case sunbit(Stripe.Shared.Sunbit)
            case swish(Stripe.Shared.Swish)
            case twint(Stripe.Shared.Twint)
            case upi(Stripe.Shared.Upi)
            case usBankAccount(Stripe.Shared.PaymentMethodUsBankAccount)
            case wechatPay(Stripe.Shared.WechatPay)
            case zip(Stripe.Shared.Zip)
            case custom
            case unknown(type: String)

            public var acssDebit: Stripe.Shared.PaymentMethodAcssDebit? {
                if case .acssDebit(let value) = self { return value }
                return nil
            }
            public var affirm: Stripe.Shared.Affirm? {
                if case .affirm(let value) = self { return value }
                return nil
            }
            public var afterpayClearpay: Stripe.Shared.AfterpayClearpay? {
                if case .afterpayClearpay(let value) = self { return value }
                return nil
            }
            public var alipay: Stripe.Shared.Alipay? {
                if case .alipay(let value) = self { return value }
                return nil
            }
            public var alma: Stripe.Shared.Alma? {
                if case .alma(let value) = self { return value }
                return nil
            }
            public var amazonPay: Stripe.Shared.AmazonPay? {
                if case .amazonPay(let value) = self { return value }
                return nil
            }
            public var auBecsDebit: Stripe.Shared.AuBecsDebit? {
                if case .auBecsDebit(let value) = self { return value }
                return nil
            }
            public var bacsDebit: Stripe.Shared.BacsDebit? {
                if case .bacsDebit(let value) = self { return value }
                return nil
            }
            public var bancontact: Stripe.Shared.PaymentMethodBancontact? {
                if case .bancontact(let value) = self { return value }
                return nil
            }
            public var billie: Stripe.Shared.Billie? {
                if case .billie(let value) = self { return value }
                return nil
            }
            public var bizum: Stripe.Shared.Bizum? {
                if case .bizum(let value) = self { return value }
                return nil
            }
            public var blik: Stripe.Shared.Blik? {
                if case .blik(let value) = self { return value }
                return nil
            }
            public var boleto: Stripe.Shared.Boleto? {
                if case .boleto(let value) = self { return value }
                return nil
            }
            public var card: Card? {
                if case .card(let value) = self { return value }
                return nil
            }
            public var cardPresent: Stripe.Shared.PaymentMethodCardPresent? {
                if case .cardPresent(let value) = self { return value }
                return nil
            }
            public var cashapp: Stripe.Shared.Cashapp? {
                if case .cashapp(let value) = self { return value }
                return nil
            }
            public var crypto: Stripe.Shared.PaymentMethodCrypto? {
                if case .crypto(let value) = self { return value }
                return nil
            }
            public var customerBalance: Stripe.Shared.PaymentMethodCustomerBalance? {
                if case .customerBalance(let value) = self { return value }
                return nil
            }
            public var eps: Stripe.Shared.Eps? {
                if case .eps(let value) = self { return value }
                return nil
            }
            public var fpx: Stripe.Shared.PaymentMethodFpx? {
                if case .fpx(let value) = self { return value }
                return nil
            }
            public var giropay: Stripe.Shared.Giropay? {
                if case .giropay(let value) = self { return value }
                return nil
            }
            public var grabpay: Stripe.Shared.PaymentMethodGrabpay? {
                if case .grabpay(let value) = self { return value }
                return nil
            }
            public var ideal: Stripe.Shared.Ideal? {
                if case .ideal(let value) = self { return value }
                return nil
            }
            public var interacPresent: Stripe.Shared.PaymentMethodInteracPresent? {
                if case .interacPresent(let value) = self { return value }
                return nil
            }
            public var kakaoPay: Stripe.Shared.KakaoPay? {
                if case .kakaoPay(let value) = self { return value }
                return nil
            }
            public var klarna: Stripe.Shared.Klarna? {
                if case .klarna(let value) = self { return value }
                return nil
            }
            public var konbini: Stripe.Shared.PaymentMethodKonbini? {
                if case .konbini(let value) = self { return value }
                return nil
            }
            public var krCard: Stripe.Shared.PaymentMethodKrCard? {
                if case .krCard(let value) = self { return value }
                return nil
            }
            public var link: Link? {
                if case .link(let value) = self { return value }
                return nil
            }
            public var mbWay: Stripe.Shared.MbWay? {
                if case .mbWay(let value) = self { return value }
                return nil
            }
            public var mobilepay: Stripe.Shared.Mobilepay? {
                if case .mobilepay(let value) = self { return value }
                return nil
            }
            public var multibanco: Stripe.Shared.Multibanco? {
                if case .multibanco(let value) = self { return value }
                return nil
            }
            public var naverPay: Stripe.Shared.NaverPay? {
                if case .naverPay(let value) = self { return value }
                return nil
            }
            public var nzBankAccount: Stripe.Shared.NzBankAccount? {
                if case .nzBankAccount(let value) = self { return value }
                return nil
            }
            public var oxxo: Stripe.Shared.Oxxo? {
                if case .oxxo(let value) = self { return value }
                return nil
            }
            public var p24: Stripe.Shared.P24? {
                if case .p24(let value) = self { return value }
                return nil
            }
            public var payByBank: Stripe.Shared.PayByBank? {
                if case .payByBank(let value) = self { return value }
                return nil
            }
            public var payco: Stripe.Shared.Payco? {
                if case .payco(let value) = self { return value }
                return nil
            }
            public var paynow: Stripe.Shared.Paynow? {
                if case .paynow(let value) = self { return value }
                return nil
            }
            public var paypal: Stripe.Shared.PaymentMethodPaypal? {
                if case .paypal(let value) = self { return value }
                return nil
            }
            public var paypay: Stripe.Shared.Paypay? {
                if case .paypay(let value) = self { return value }
                return nil
            }
            public var payto: Stripe.Shared.PaymentMethodPayto? {
                if case .payto(let value) = self { return value }
                return nil
            }
            public var pix: Stripe.Shared.Pix? {
                if case .pix(let value) = self { return value }
                return nil
            }
            public var promptpay: Stripe.Shared.Promptpay? {
                if case .promptpay(let value) = self { return value }
                return nil
            }
            public var revolutPay: Stripe.Shared.RevolutPay? {
                if case .revolutPay(let value) = self { return value }
                return nil
            }
            public var samsungPay: Stripe.Shared.PaymentMethodSamsungPay? {
                if case .samsungPay(let value) = self { return value }
                return nil
            }
            public var satispay: Stripe.Shared.Satispay? {
                if case .satispay(let value) = self { return value }
                return nil
            }
            public var scalapay: Stripe.Shared.Scalapay? {
                if case .scalapay(let value) = self { return value }
                return nil
            }
            public var sepaDebit: Stripe.Shared.SepaDebit? {
                if case .sepaDebit(let value) = self { return value }
                return nil
            }
            public var sequra: Stripe.Shared.Sequra? {
                if case .sequra(let value) = self { return value }
                return nil
            }
            public var sofort: Stripe.Shared.Sofort? {
                if case .sofort(let value) = self { return value }
                return nil
            }
            public var sunbit: Stripe.Shared.Sunbit? {
                if case .sunbit(let value) = self { return value }
                return nil
            }
            public var swish: Stripe.Shared.Swish? {
                if case .swish(let value) = self { return value }
                return nil
            }
            public var twint: Stripe.Shared.Twint? {
                if case .twint(let value) = self { return value }
                return nil
            }
            public var upi: Stripe.Shared.Upi? {
                if case .upi(let value) = self { return value }
                return nil
            }
            public var usBankAccount: Stripe.Shared.PaymentMethodUsBankAccount? {
                if case .usBankAccount(let value) = self { return value }
                return nil
            }
            public var wechatPay: Stripe.Shared.WechatPay? {
                if case .wechatPay(let value) = self { return value }
                return nil
            }
            public var zip: Stripe.Shared.Zip? {
                if case .zip(let value) = self { return value }
                return nil
            }

            fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                switch type {
                case "acss_debit":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodAcssDebit.self, forKey: .acssDebit) {
                        self = .acssDebit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "affirm":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Affirm.self, forKey: .affirm) {
                        self = .affirm(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "afterpay_clearpay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.AfterpayClearpay.self, forKey: .afterpayClearpay) {
                        self = .afterpayClearpay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "alipay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Alipay.self, forKey: .alipay) {
                        self = .alipay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "alma":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Alma.self, forKey: .alma) {
                        self = .alma(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "amazon_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.AmazonPay.self, forKey: .amazonPay) {
                        self = .amazonPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "au_becs_debit":
                    if let value = try container.decodeIfPresent(Stripe.Shared.AuBecsDebit.self, forKey: .auBecsDebit) {
                        self = .auBecsDebit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "bacs_debit":
                    if let value = try container.decodeIfPresent(Stripe.Shared.BacsDebit.self, forKey: .bacsDebit) {
                        self = .bacsDebit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "bancontact":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodBancontact.self, forKey: .bancontact) {
                        self = .bancontact(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "billie":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Billie.self, forKey: .billie) {
                        self = .billie(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "bizum":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Bizum.self, forKey: .bizum) {
                        self = .bizum(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "blik":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Blik.self, forKey: .blik) {
                        self = .blik(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "boleto":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Boleto.self, forKey: .boleto) {
                        self = .boleto(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "card":
                    if let value = try container.decodeIfPresent(Card.self, forKey: .card) {
                        self = .card(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "card_present":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodCardPresent.self, forKey: .cardPresent) {
                        self = .cardPresent(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "cashapp":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Cashapp.self, forKey: .cashapp) {
                        self = .cashapp(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "crypto":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodCrypto.self, forKey: .crypto) {
                        self = .crypto(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "customer_balance":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodCustomerBalance.self, forKey: .customerBalance) {
                        self = .customerBalance(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "eps":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Eps.self, forKey: .eps) {
                        self = .eps(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "fpx":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodFpx.self, forKey: .fpx) {
                        self = .fpx(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "giropay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Giropay.self, forKey: .giropay) {
                        self = .giropay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "grabpay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodGrabpay.self, forKey: .grabpay) {
                        self = .grabpay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "ideal":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Ideal.self, forKey: .ideal) {
                        self = .ideal(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "interac_present":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodInteracPresent.self, forKey: .interacPresent) {
                        self = .interacPresent(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "kakao_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.KakaoPay.self, forKey: .kakaoPay) {
                        self = .kakaoPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "klarna":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Klarna.self, forKey: .klarna) {
                        self = .klarna(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "konbini":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodKonbini.self, forKey: .konbini) {
                        self = .konbini(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "kr_card":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodKrCard.self, forKey: .krCard) {
                        self = .krCard(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "link":
                    if let value = try container.decodeIfPresent(Link.self, forKey: .link) {
                        self = .link(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "mb_way":
                    if let value = try container.decodeIfPresent(Stripe.Shared.MbWay.self, forKey: .mbWay) {
                        self = .mbWay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "mobilepay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Mobilepay.self, forKey: .mobilepay) {
                        self = .mobilepay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "multibanco":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Multibanco.self, forKey: .multibanco) {
                        self = .multibanco(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "naver_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.NaverPay.self, forKey: .naverPay) {
                        self = .naverPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "nz_bank_account":
                    if let value = try container.decodeIfPresent(Stripe.Shared.NzBankAccount.self, forKey: .nzBankAccount) {
                        self = .nzBankAccount(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "oxxo":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Oxxo.self, forKey: .oxxo) {
                        self = .oxxo(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "p24":
                    if let value = try container.decodeIfPresent(Stripe.Shared.P24.self, forKey: .p24) {
                        self = .p24(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "pay_by_bank":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PayByBank.self, forKey: .payByBank) {
                        self = .payByBank(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "payco":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Payco.self, forKey: .payco) {
                        self = .payco(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "paynow":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Paynow.self, forKey: .paynow) {
                        self = .paynow(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "paypal":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodPaypal.self, forKey: .paypal) {
                        self = .paypal(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "paypay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Paypay.self, forKey: .paypay) {
                        self = .paypay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "payto":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodPayto.self, forKey: .payto) {
                        self = .payto(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "pix":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Pix.self, forKey: .pix) {
                        self = .pix(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "promptpay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Promptpay.self, forKey: .promptpay) {
                        self = .promptpay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "revolut_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.RevolutPay.self, forKey: .revolutPay) {
                        self = .revolutPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "samsung_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodSamsungPay.self, forKey: .samsungPay) {
                        self = .samsungPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "satispay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Satispay.self, forKey: .satispay) {
                        self = .satispay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "scalapay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Scalapay.self, forKey: .scalapay) {
                        self = .scalapay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "sepa_debit":
                    if let value = try container.decodeIfPresent(Stripe.Shared.SepaDebit.self, forKey: .sepaDebit) {
                        self = .sepaDebit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "sequra":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Sequra.self, forKey: .sequra) {
                        self = .sequra(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "sofort":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Sofort.self, forKey: .sofort) {
                        self = .sofort(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "sunbit":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Sunbit.self, forKey: .sunbit) {
                        self = .sunbit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "swish":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Swish.self, forKey: .swish) {
                        self = .swish(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "twint":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Twint.self, forKey: .twint) {
                        self = .twint(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "upi":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Upi.self, forKey: .upi) {
                        self = .upi(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "us_bank_account":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodUsBankAccount.self, forKey: .usBankAccount) {
                        self = .usBankAccount(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "wechat_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.WechatPay.self, forKey: .wechatPay) {
                        self = .wechatPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "zip":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Zip.self, forKey: .zip) {
                        self = .zip(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "custom": self = .custom
                default: self = .unknown(type: type)
                }
            }

            fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                switch self {
                case .acssDebit(let value): try container.encode(value, forKey: .acssDebit)
                case .affirm(let value): try container.encode(value, forKey: .affirm)
                case .afterpayClearpay(let value): try container.encode(value, forKey: .afterpayClearpay)
                case .alipay(let value): try container.encode(value, forKey: .alipay)
                case .alma(let value): try container.encode(value, forKey: .alma)
                case .amazonPay(let value): try container.encode(value, forKey: .amazonPay)
                case .auBecsDebit(let value): try container.encode(value, forKey: .auBecsDebit)
                case .bacsDebit(let value): try container.encode(value, forKey: .bacsDebit)
                case .bancontact(let value): try container.encode(value, forKey: .bancontact)
                case .billie(let value): try container.encode(value, forKey: .billie)
                case .bizum(let value): try container.encode(value, forKey: .bizum)
                case .blik(let value): try container.encode(value, forKey: .blik)
                case .boleto(let value): try container.encode(value, forKey: .boleto)
                case .card(let value): try container.encode(value, forKey: .card)
                case .cardPresent(let value): try container.encode(value, forKey: .cardPresent)
                case .cashapp(let value): try container.encode(value, forKey: .cashapp)
                case .crypto(let value): try container.encode(value, forKey: .crypto)
                case .customerBalance(let value): try container.encode(value, forKey: .customerBalance)
                case .eps(let value): try container.encode(value, forKey: .eps)
                case .fpx(let value): try container.encode(value, forKey: .fpx)
                case .giropay(let value): try container.encode(value, forKey: .giropay)
                case .grabpay(let value): try container.encode(value, forKey: .grabpay)
                case .ideal(let value): try container.encode(value, forKey: .ideal)
                case .interacPresent(let value): try container.encode(value, forKey: .interacPresent)
                case .kakaoPay(let value): try container.encode(value, forKey: .kakaoPay)
                case .klarna(let value): try container.encode(value, forKey: .klarna)
                case .konbini(let value): try container.encode(value, forKey: .konbini)
                case .krCard(let value): try container.encode(value, forKey: .krCard)
                case .link(let value): try container.encode(value, forKey: .link)
                case .mbWay(let value): try container.encode(value, forKey: .mbWay)
                case .mobilepay(let value): try container.encode(value, forKey: .mobilepay)
                case .multibanco(let value): try container.encode(value, forKey: .multibanco)
                case .naverPay(let value): try container.encode(value, forKey: .naverPay)
                case .nzBankAccount(let value): try container.encode(value, forKey: .nzBankAccount)
                case .oxxo(let value): try container.encode(value, forKey: .oxxo)
                case .p24(let value): try container.encode(value, forKey: .p24)
                case .payByBank(let value): try container.encode(value, forKey: .payByBank)
                case .payco(let value): try container.encode(value, forKey: .payco)
                case .paynow(let value): try container.encode(value, forKey: .paynow)
                case .paypal(let value): try container.encode(value, forKey: .paypal)
                case .paypay(let value): try container.encode(value, forKey: .paypay)
                case .payto(let value): try container.encode(value, forKey: .payto)
                case .pix(let value): try container.encode(value, forKey: .pix)
                case .promptpay(let value): try container.encode(value, forKey: .promptpay)
                case .revolutPay(let value): try container.encode(value, forKey: .revolutPay)
                case .samsungPay(let value): try container.encode(value, forKey: .samsungPay)
                case .satispay(let value): try container.encode(value, forKey: .satispay)
                case .scalapay(let value): try container.encode(value, forKey: .scalapay)
                case .sepaDebit(let value): try container.encode(value, forKey: .sepaDebit)
                case .sequra(let value): try container.encode(value, forKey: .sequra)
                case .sofort(let value): try container.encode(value, forKey: .sofort)
                case .sunbit(let value): try container.encode(value, forKey: .sunbit)
                case .swish(let value): try container.encode(value, forKey: .swish)
                case .twint(let value): try container.encode(value, forKey: .twint)
                case .upi(let value): try container.encode(value, forKey: .upi)
                case .usBankAccount(let value): try container.encode(value, forKey: .usBankAccount)
                case .wechatPay(let value): try container.encode(value, forKey: .wechatPay)
                case .zip(let value): try container.encode(value, forKey: .zip)
                default: break
                }
            }
        }
    }

    public struct Shipping: Codable, Hashable, Sendable {
        public var address: Address?
        /// Recipient name.
        public var name: String?
        /// Recipient phone (including extension).
        public var phone: String?

        public init(
            address: Address? = nil,
            name: String? = nil,
            phone: String? = nil
        ) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension Stripe.Ref.ConfirmationToken: Stripe.ResourceReference {
    public typealias Model = StripePayments.ConfirmationToken
}
