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

extension Stripe.Setup.Intent {
    public enum Cancel {}
    public enum Confirm {}
    public enum Create {}
    public enum List {}
    public enum Retrieve {}
    public enum Update {}
    public enum VerifyMicrodeposits {}
}

// POST /v1/setup_intents/{intent}/cancel
extension Stripe.Setup.Intent.Cancel {
    public struct Request: Codable, Hashable, Sendable {
        /// Reason for canceling this SetupIntent.
        public var cancellationReason: CancellationReason?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            cancellationReason: CancellationReason? = nil,
            expand: [String]? = nil
        ) {
            self.cancellationReason = cancellationReason
            self.expand = expand
        }

        public enum CancellationReason: String, Codable, Hashable, Sendable {
            case abandoned
            case duplicate
            case requestedByCustomer = "requested_by_customer"
        }
    }

    public typealias Response = Stripe.Setup.Intent
}

// POST /v1/setup_intents/{intent}/confirm
extension Stripe.Setup.Intent.Confirm {
    public struct Request: Codable, Hashable, Sendable {
        /// The list of payment method types to allow for this SetupIntent.
        public var allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]?
        /// ID of the ConfirmationToken used to confirm this SetupIntent.
        public var confirmationToken: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        public var mandateData: Stripe.Clearable<MandateData>?
        /// The ID of a PaymentMethod to attach to this SetupIntent.
        public var paymentMethod: String?
        /// When included, this hash creates a PaymentMethod that is set as the `payment_method` value in the SetupIntent.
        public var paymentMethodData: PaymentMethodData?
        /// Payment method-specific configuration for this SetupIntent.
        public var paymentMethodOptions: PaymentMethodOptions?
        /// The URL to redirect your customer back to after they authenticate on the payment method's app or site.
        public var returnUrl: String?
        /// Set to `true` when confirming server-side and using Stripe.js, iOS, or Android client-side SDKs to handle the next.
        public var useStripeSdk: Bool?

        public init(
            allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]? = nil,
            confirmationToken: String? = nil,
            expand: [String]? = nil,
            mandateData: Stripe.Clearable<MandateData>? = nil,
            paymentMethod: String? = nil,
            paymentMethodData: PaymentMethodData? = nil,
            paymentMethodOptions: PaymentMethodOptions? = nil,
            returnUrl: String? = nil,
            useStripeSdk: Bool? = nil
        ) {
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.confirmationToken = confirmationToken
            self.expand = expand
            self.mandateData = mandateData
            self.paymentMethod = paymentMethod
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.returnUrl = returnUrl
            self.useStripeSdk = useStripeSdk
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
            case bokuPromptpay = "boku_promptpay"
            case boleto
            case capchasePay = "capchase_pay"
            case card
            case cardPresent = "card_present"
            case cashapp
            case checkScan = "check_scan"
            case clickToPay = "click_to_pay"
            case crypto
            case customerBalance = "customer_balance"
            case demoPay = "demo_pay"
            case duitnow
            case dummyAuthPush = "dummy_auth_push"
            case dummyPassthroughCard = "dummy_passthrough_card"
            case edenred
            case eps
            case fpx
            case gcash
            case getbalance
            case giftCard = "gift_card"
            case giropay
            case gopay
            case grabpay
            case idBankTransfer = "id_bank_transfer"
            case ideal
            case interacPresent = "interac_present"
            case kakaoPay = "kakao_pay"
            case klarna
            case knet
            case konbini
            case krCard = "kr_card"
            case krMarket = "kr_market"
            case kriya
            case link
            case mbWay = "mb_way"
            case mobilepay
            case momo
            case mondu
            case multibanco
            case naverPay = "naver_pay"
            case netbanking
            case ngBank = "ng_bank"
            case ngBankTransfer = "ng_bank_transfer"
            case ngCard = "ng_card"
            case ngMarket = "ng_market"
            case ngUssd = "ng_ussd"
            case ngWallet = "ng_wallet"
            case nzBankAccount = "nz_bank_account"
            case octopus
            case oxxo
            case p24
            case paperCheck = "paper_check"
            case payByBank = "pay_by_bank"
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case qris
            case rechnung
            case revolutPay = "revolut_pay"
            case samsungPay = "samsung_pay"
            case satispay
            case scalapay
            case sepaDebit = "sepa_debit"
            case sequra
            case shopPay = "shop_pay"
            case shopeepay
            case sofort
            case southKoreaMarket = "south_korea_market"
            case stripeBalance = "stripe_balance"
            case sunbit
            case swish
            case tamara
            case testPay = "test_pay"
            case touchNGo = "touch_n_go"
            case truemoney
            case twint
            case upi
            case usBankAccount = "us_bank_account"
            case usCashVoucher = "us_cash_voucher"
            case vipps
            case wechatPay = "wechat_pay"
            case wero
            case zip
        }

        public struct MandateData: Codable, Hashable, Sendable {
            /// This hash contains details about the customer acceptance of the Mandate.
            public var customerAcceptance: CustomerAcceptance

            public init(
                customerAcceptance: CustomerAcceptance
            ) {
                self.customerAcceptance = customerAcceptance
            }

            /// This hash contains details about the customer acceptance of the Mandate.
            public struct CustomerAcceptance: Codable, Hashable, Sendable {
                /// The time at which the customer accepted the Mandate.
                public var acceptedAt: Date?
                /// If this is a Mandate accepted offline, this hash contains details about the offline acceptance.
                public var offline: Offline?
                /// If this is a Mandate accepted online, this hash contains details about the online acceptance.
                public var online: Online?
                /// The type of customer acceptance information included with the Mandate.
                public var `type`: Type

                public init(
                    acceptedAt: Date? = nil,
                    offline: Offline? = nil,
                    online: Online? = nil,
                    `type`: Type
                ) {
                    self.acceptedAt = acceptedAt
                    self.offline = offline
                    self.online = online
                    self.`type` = `type`
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case offline
                    case online
                }

                /// If this is a Mandate accepted offline, this hash contains details about the offline acceptance.
                public struct Offline: Codable, Hashable, Sendable {
                    public init() {}
                }

                /// If this is a Mandate accepted online, this hash contains details about the online acceptance.
                public struct Online: Codable, Hashable, Sendable {
                    /// The IP address from which the Mandate was accepted by the customer.
                    public var ipAddress: String
                    /// The user agent of the browser from which the Mandate was accepted by the customer.
                    public var userAgent: String

                    public init(
                        ipAddress: String,
                        userAgent: String
                    ) {
                        self.ipAddress = ipAddress
                        self.userAgent = userAgent
                    }
                }
            }
        }

        /// When included, this hash creates a PaymentMethod that is set as the `payment_method` value in the SetupIntent.
        public struct PaymentMethodData: Codable, Hashable, Sendable {
            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public var acssDebit: AcssDebit?
            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public var affirm: Affirm?
            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public var afterpayClearpay: AfterpayClearpay?
            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public var alipay: Alipay?
            /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
            public var allowRedisplay: AllowRedisplay?
            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public var alma: Alma?
            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public var amazonPay: AmazonPay?
            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public var auBecsDebit: AuBecsDebit?
            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public var bacsDebit: BacsDebit?
            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public var bancontact: Bancontact?
            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public var billie: Billie?
            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public var billingDetails: BillingDetails?
            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public var bizum: Bizum?
            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public var blik: Blik?
            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public var boleto: Boleto?
            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public var cashapp: Cashapp?
            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public var crypto: Crypto?
            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public var customerBalance: CustomerBalance?
            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public var eps: Eps?
            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public var fpx: Fpx?
            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public var giropay: Giropay?
            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public var grabpay: Grabpay?
            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public var ideal: Ideal?
            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public var interacPresent: InteracPresent?
            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public var kakaoPay: KakaoPay?
            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public var klarna: Klarna?
            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public var konbini: Konbini?
            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public var krCard: KrCard?
            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public var link: Link?
            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public var mbWay: MbWay?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: [String: String]?
            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public var mobilepay: Mobilepay?
            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public var multibanco: Multibanco?
            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public var naverPay: NaverPay?
            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public var nzBankAccount: NzBankAccount?
            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public var oxxo: Oxxo?
            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public var p24: P24?
            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public var payByBank: PayByBank?
            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public var payco: Payco?
            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public var paynow: Paynow?
            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public var paypal: Paypal?
            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public var paypay: Paypay?
            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public var payto: Payto?
            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public var pix: Pix?
            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public var promptpay: Promptpay?
            /// Options to configure Radar.
            public var radarOptions: RadarOptions?
            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public var revolutPay: RevolutPay?
            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public var samsungPay: SamsungPay?
            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public var satispay: Satispay?
            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public var scalapay: Scalapay?
            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public var sepaDebit: SepaDebit?
            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public var sequra: Sequra?
            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public var sofort: Sofort?
            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public var sunbit: Sunbit?
            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public var swish: Swish?
            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public var twint: Twint?
            /// The type of the PaymentMethod.
            public var `type`: Type
            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
            public var upi: Upi?
            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public var usBankAccount: UsBankAccount?
            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public var wechatPay: WechatPay?
            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public var zip: Zip?

            public init(
                acssDebit: AcssDebit? = nil,
                affirm: Affirm? = nil,
                afterpayClearpay: AfterpayClearpay? = nil,
                alipay: Alipay? = nil,
                allowRedisplay: AllowRedisplay? = nil,
                alma: Alma? = nil,
                amazonPay: AmazonPay? = nil,
                auBecsDebit: AuBecsDebit? = nil,
                bacsDebit: BacsDebit? = nil,
                bancontact: Bancontact? = nil,
                billie: Billie? = nil,
                billingDetails: BillingDetails? = nil,
                bizum: Bizum? = nil,
                blik: Blik? = nil,
                boleto: Boleto? = nil,
                cashapp: Cashapp? = nil,
                crypto: Crypto? = nil,
                customerBalance: CustomerBalance? = nil,
                eps: Eps? = nil,
                fpx: Fpx? = nil,
                giropay: Giropay? = nil,
                grabpay: Grabpay? = nil,
                ideal: Ideal? = nil,
                interacPresent: InteracPresent? = nil,
                kakaoPay: KakaoPay? = nil,
                klarna: Klarna? = nil,
                konbini: Konbini? = nil,
                krCard: KrCard? = nil,
                link: Link? = nil,
                mbWay: MbWay? = nil,
                metadata: [String: String]? = nil,
                mobilepay: Mobilepay? = nil,
                multibanco: Multibanco? = nil,
                naverPay: NaverPay? = nil,
                nzBankAccount: NzBankAccount? = nil,
                oxxo: Oxxo? = nil,
                p24: P24? = nil,
                payByBank: PayByBank? = nil,
                payco: Payco? = nil,
                paynow: Paynow? = nil,
                paypal: Paypal? = nil,
                paypay: Paypay? = nil,
                payto: Payto? = nil,
                pix: Pix? = nil,
                promptpay: Promptpay? = nil,
                radarOptions: RadarOptions? = nil,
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
                `type`: Type,
                upi: Upi? = nil,
                usBankAccount: UsBankAccount? = nil,
                wechatPay: WechatPay? = nil,
                zip: Zip? = nil
            ) {
                self.acssDebit = acssDebit
                self.affirm = affirm
                self.afterpayClearpay = afterpayClearpay
                self.alipay = alipay
                self.allowRedisplay = allowRedisplay
                self.alma = alma
                self.amazonPay = amazonPay
                self.auBecsDebit = auBecsDebit
                self.bacsDebit = bacsDebit
                self.bancontact = bancontact
                self.billie = billie
                self.billingDetails = billingDetails
                self.bizum = bizum
                self.blik = blik
                self.boleto = boleto
                self.cashapp = cashapp
                self.crypto = crypto
                self.customerBalance = customerBalance
                self.eps = eps
                self.fpx = fpx
                self.giropay = giropay
                self.grabpay = grabpay
                self.ideal = ideal
                self.interacPresent = interacPresent
                self.kakaoPay = kakaoPay
                self.klarna = klarna
                self.konbini = konbini
                self.krCard = krCard
                self.link = link
                self.mbWay = mbWay
                self.metadata = metadata
                self.mobilepay = mobilepay
                self.multibanco = multibanco
                self.naverPay = naverPay
                self.nzBankAccount = nzBankAccount
                self.oxxo = oxxo
                self.p24 = p24
                self.payByBank = payByBank
                self.payco = payco
                self.paynow = paynow
                self.paypal = paypal
                self.paypay = paypay
                self.payto = payto
                self.pix = pix
                self.promptpay = promptpay
                self.radarOptions = radarOptions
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
                self.`type` = `type`
                self.upi = upi
                self.usBankAccount = usBankAccount
                self.wechatPay = wechatPay
                self.zip = zip
            }

            public enum AllowRedisplay: String, Codable, Hashable, Sendable {
                case always
                case limited
                case unspecified
            }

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

            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Customer's bank account number.
                public var accountNumber: String
                /// Institution number of the customer's bank.
                public var institutionNumber: String
                /// Transit number of the customer's bank.
                public var transitNumber: String

                public init(
                    accountNumber: String,
                    institutionNumber: String,
                    transitNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.institutionNumber = institutionNumber
                    self.transitNumber = transitNumber
                }
            }

            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public struct Affirm: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public struct AfterpayClearpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public struct Alipay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public struct Alma: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public struct AmazonPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public struct AuBecsDebit: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String

                public init(
                    accountNumber: String,
                    bsbNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                }
            }

            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Account number of the bank account that the funds will be debited from.
                public var accountNumber: String?
                /// Sort code of the bank account.
                public var sortCode: String?

                public init(
                    accountNumber: String? = nil,
                    sortCode: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.sortCode = sortCode
                }
            }

            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public struct Bancontact: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public struct Billie: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public struct BillingDetails: Codable, Hashable, Sendable {
                /// Billing address.
                public var address: Stripe.Clearable<Address>?
                /// Email address.
                public var email: String?
                /// Full name.
                public var name: String?
                /// Billing phone number (including extension).
                public var phone: String?
                /// Taxpayer identification number.
                public var taxId: String?

                public init(
                    address: Stripe.Clearable<Address>? = nil,
                    email: String? = nil,
                    name: String? = nil,
                    phone: String? = nil,
                    taxId: String? = nil
                ) {
                    self.address = address
                    self.email = email
                    self.name = name
                    self.phone = phone
                    self.taxId = taxId
                }

                public struct Address: Codable, Hashable, Sendable {
                    /// City, district, suburb, town, or village.
                    public var city: String?
                    /// Two-letter country code (ISO 3166-1 alpha-2).
                    public var country: String?
                    /// Address line 1, such as the street, PO Box, or company name.
                    public var line1: String?
                    /// Address line 2, such as the apartment, suite, unit, or building.
                    public var line2: String?
                    /// ZIP or postal code.
                    public var postalCode: String?
                    /// State, county, province, or region (ISO 3166-2).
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

            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public struct Blik: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public struct Boleto: Codable, Hashable, Sendable {
                /// The tax ID of the customer (CPF for individual consumers or CNPJ for businesses consumers).
                public var taxId: String

                public init(
                    taxId: String
                ) {
                    self.taxId = taxId
                }
            }

            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public struct Cashapp: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public struct Crypto: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public struct CustomerBalance: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public struct Eps: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case arzteUndApothekerBank = "arzte_und_apotheker_bank"
                    case austrianAnadiBankAg = "austrian_anadi_bank_ag"
                    case bankAustria = "bank_austria"
                    case bankhausCarlSpangler = "bankhaus_carl_spangler"
                    case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
                    case bawagPskAg = "bawag_psk_ag"
                    case bksBankAg = "bks_bank_ag"
                    case brullKallmusBankAg = "brull_kallmus_bank_ag"
                    case btvVierLanderBank = "btv_vier_lander_bank"
                    case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
                    case deutscheBankAg = "deutsche_bank_ag"
                    case dolomitenbank
                    case easybankAg = "easybank_ag"
                    case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
                    case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
                    case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
                    case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
                    case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
                    case hypoTirolBankAg = "hypo_tirol_bank_ag"
                    case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
                    case marchfelderBank = "marchfelder_bank"
                    case oberbankAg = "oberbank_ag"
                    case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
                    case schoellerbankAg = "schoellerbank_ag"
                    case spardaBankWien = "sparda_bank_wien"
                    case volksbankGruppe = "volksbank_gruppe"
                    case volkskreditbankAg = "volkskreditbank_ag"
                    case vrBankBraunau = "vr_bank_braunau"
                }
            }

            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public struct Fpx: Codable, Hashable, Sendable {
                /// Account holder type for FPX transaction.
                public var accountHolderType: AccountHolderType?
                /// The customer's bank.
                public var bank: Bank

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    bank: Bank
                ) {
                    self.accountHolderType = accountHolderType
                    self.bank = bank
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case affinBank = "affin_bank"
                    case agrobank
                    case allianceBank = "alliance_bank"
                    case ambank
                    case bankIslam = "bank_islam"
                    case bankMuamalat = "bank_muamalat"
                    case bankOfChina = "bank_of_china"
                    case bankRakyat = "bank_rakyat"
                    case bnpParibas = "bnp_paribas"
                    case bsn
                    case cimb
                    case citibank
                    case deutscheBank = "deutsche_bank"
                    case hongLeongBank = "hong_leong_bank"
                    case hsbc
                    case kfh
                    case maybank2e
                    case maybank2u
                    case mbsbBank = "mbsb_bank"
                    case ocbc
                    case pbEnterprise = "pb_enterprise"
                    case publicBank = "public_bank"
                    case rhb
                    case standardChartered = "standard_chartered"
                    case uob
                }
            }

            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public struct Giropay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public struct Grabpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public struct Ideal: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case abnAmro = "abn_amro"
                    case adyen
                    case asnBank = "asn_bank"
                    case bunq
                    case buut
                    case finom
                    case handelsbanken
                    case ing
                    case knab
                    case mollie
                    case moneyou
                    case n26
                    case nn
                    case rabobank
                    case regiobank
                    case revolut
                    case snsBank = "sns_bank"
                    case triodosBank = "triodos_bank"
                    case vanLanschot = "van_lanschot"
                    case yoursafe
                }
            }

            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public struct InteracPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public struct KakaoPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public struct Klarna: Codable, Hashable, Sendable {
                /// Customer's date of birth.
                public var dob: Dob?

                public init(
                    dob: Dob? = nil
                ) {
                    self.dob = dob
                }

                /// Customer's date of birth.
                public struct Dob: Codable, Hashable, Sendable {
                    /// The day of birth, between 1 and 31.
                    public var day: Int
                    /// The month of birth, between 1 and 12.
                    public var month: Int
                    /// The four-digit year of birth.
                    public var year: Int

                    public init(
                        day: Int,
                        month: Int,
                        year: Int
                    ) {
                        self.day = day
                        self.month = month
                        self.year = year
                    }
                }
            }

            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public struct Konbini: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public struct KrCard: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public struct Link: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public struct MbWay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public struct Mobilepay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public struct Multibanco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public struct NaverPay: Codable, Hashable, Sendable {
                /// Whether to use Naver Pay points or a card to fund this transaction.
                public var funding: Funding?

                public init(
                    funding: Funding? = nil
                ) {
                    self.funding = funding
                }

                public enum Funding: String, Codable, Hashable, Sendable {
                    case card
                    case points
                }
            }

            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public struct NzBankAccount: Codable, Hashable, Sendable {
                /// The name on the bank account.
                public var accountHolderName: String?
                /// The account number for the bank account.
                public var accountNumber: String
                /// The numeric code for the bank account's bank.
                public var bankCode: String
                /// The numeric code for the bank account's bank branch.
                public var branchCode: String
                public var reference: String?
                /// The suffix of the bank account number.
                public var suffix: String

                public init(
                    accountHolderName: String? = nil,
                    accountNumber: String,
                    bankCode: String,
                    branchCode: String,
                    reference: String? = nil,
                    suffix: String
                ) {
                    self.accountHolderName = accountHolderName
                    self.accountNumber = accountNumber
                    self.bankCode = bankCode
                    self.branchCode = branchCode
                    self.reference = reference
                    self.suffix = suffix
                }
            }

            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public struct Oxxo: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public struct P24: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case aliorBank = "alior_bank"
                    case bankMillennium = "bank_millennium"
                    case bankNowyBfgSa = "bank_nowy_bfg_sa"
                    case bankPekaoSa = "bank_pekao_sa"
                    case bankiSpbdzielcze = "banki_spbdzielcze"
                    case blik
                    case bnpParibas = "bnp_paribas"
                    case boz
                    case citiHandlowy = "citi_handlowy"
                    case creditAgricole = "credit_agricole"
                    case envelobank
                    case etransferPocztowy24 = "etransfer_pocztowy24"
                    case getinBank = "getin_bank"
                    case ideabank
                    case ing
                    case inteligo
                    case mbankMtransfer = "mbank_mtransfer"
                    case nestPrzelew = "nest_przelew"
                    case noblePay = "noble_pay"
                    case pbacZIpko = "pbac_z_ipko"
                    case plusBank = "plus_bank"
                    case santanderPrzelew24 = "santander_przelew24"
                    case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
                    case toyotaBank = "toyota_bank"
                    case velobank
                    case volkswagenBank = "volkswagen_bank"
                }
            }

            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public struct PayByBank: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public struct Payco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public struct Paynow: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public struct Paypal: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public struct Paypay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public struct Payto: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String?
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String?
                /// The PayID alias for the bank account.
                public var payId: String?

                public init(
                    accountNumber: String? = nil,
                    bsbNumber: String? = nil,
                    payId: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                    self.payId = payId
                }
            }

            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public struct Pix: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public struct Promptpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Options to configure Radar.
            public struct RadarOptions: Codable, Hashable, Sendable {
                /// A Radar Session is a snapshot of the browser metadata and device details that help Radar make more accurate.
                public var session: String?

                public init(
                    session: String? = nil
                ) {
                    self.session = session
                }
            }

            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public struct RevolutPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public struct SamsungPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public struct Satispay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public struct Scalapay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public struct SepaDebit: Codable, Hashable, Sendable {
                /// IBAN of the bank account.
                public var iban: String

                public init(
                    iban: String
                ) {
                    self.iban = iban
                }
            }

            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public struct Sequra: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public struct Sofort: Codable, Hashable, Sendable {
                /// Two-letter ISO code representing the country the bank account is located in.
                public var country: Country

                public init(
                    country: Country
                ) {
                    self.country = country
                }

                public enum Country: String, Codable, Hashable, Sendable {
                    case AT
                    case BE
                    case DE
                    case ES
                    case IT
                    case NL
                }
            }

            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public struct Sunbit: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public struct Swish: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public struct Twint: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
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

            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Account holder type: individual or company.
                public var accountHolderType: AccountHolderType?
                /// Account number of the bank account.
                public var accountNumber: String?
                /// Account type: checkings or savings.
                public var accountType: AccountType?
                /// The ID of a Financial Connections Account to use as a payment method.
                public var financialConnectionsAccount: String?
                /// Routing number of the bank account.
                public var routingNumber: String?

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    accountNumber: String? = nil,
                    accountType: AccountType? = nil,
                    financialConnectionsAccount: String? = nil,
                    routingNumber: String? = nil
                ) {
                    self.accountHolderType = accountHolderType
                    self.accountNumber = accountNumber
                    self.accountType = accountType
                    self.financialConnectionsAccount = financialConnectionsAccount
                    self.routingNumber = routingNumber
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum AccountType: String, Codable, Hashable, Sendable {
                    case checking
                    case savings
                }
            }

            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public struct WechatPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public struct Zip: Codable, Hashable, Sendable {
                public init() {}
            }
        }

        /// Payment method-specific configuration for this SetupIntent.
        public struct PaymentMethodOptions: Codable, Hashable, Sendable {
            /// If this is a `acss_debit` SetupIntent, this sub-hash contains details about the ACSS Debit payment method options.
            public var acssDebit: AcssDebit?
            /// If this is a `amazon_pay` SetupIntent, this sub-hash contains details about the AmazonPay payment method options.
            public var amazonPay: AmazonPay?
            /// If this is a `bacs_debit` SetupIntent, this sub-hash contains details about the Bacs Debit payment method options.
            public var bacsDebit: BacsDebit?
            /// If this is a `bizum` SetupIntent, this sub-hash contains details about the Bizum payment method options.
            public var bizum: Bizum?
            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public var blik: Blik?
            /// Configuration for any card setup attempted on this SetupIntent.
            public var card: Card?
            /// If this is a `card_present` PaymentMethod, this sub-hash contains details about the card-present payment method.
            public var cardPresent: CardPresent?
            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method options.
            public var klarna: Klarna?
            /// If this is a `link` PaymentMethod, this sub-hash contains details about the Link payment method options (Link is also.
            public var link: Link?
            /// If this is a `paypal` PaymentMethod, this sub-hash contains details about the PayPal payment method options.
            public var paypal: Paypal?
            /// If this is a `payto` SetupIntent, this sub-hash contains details about the PayTo payment method options.
            public var payto: Payto?
            /// If this is a `pix` SetupIntent, this sub-hash contains details about the Pix payment method options.
            public var pix: Pix?
            /// If this is a `sepa_debit` SetupIntent, this sub-hash contains details about the SEPA Debit payment method options.
            public var sepaDebit: SepaDebit?
            /// If this is a `upi` SetupIntent, this sub-hash contains details about the UPI payment method options.
            public var upi: Upi?
            /// If this is a `us_bank_account` SetupIntent, this sub-hash contains details about the US bank account payment method.
            public var usBankAccount: UsBankAccount?

            public init(
                acssDebit: AcssDebit? = nil,
                amazonPay: AmazonPay? = nil,
                bacsDebit: BacsDebit? = nil,
                bizum: Bizum? = nil,
                blik: Blik? = nil,
                card: Card? = nil,
                cardPresent: CardPresent? = nil,
                klarna: Klarna? = nil,
                link: Link? = nil,
                paypal: Paypal? = nil,
                payto: Payto? = nil,
                pix: Pix? = nil,
                sepaDebit: SepaDebit? = nil,
                upi: Upi? = nil,
                usBankAccount: UsBankAccount? = nil
            ) {
                self.acssDebit = acssDebit
                self.amazonPay = amazonPay
                self.bacsDebit = bacsDebit
                self.bizum = bizum
                self.blik = blik
                self.card = card
                self.cardPresent = cardPresent
                self.klarna = klarna
                self.link = link
                self.paypal = paypal
                self.payto = payto
                self.pix = pix
                self.sepaDebit = sepaDebit
                self.upi = upi
                self.usBankAccount = usBankAccount
            }

            /// If this is a `acss_debit` SetupIntent, this sub-hash contains details about the ACSS Debit payment method options.
            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Currency?
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    currency: Currency? = nil,
                    mandateOptions: MandateOptions? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.currency = currency
                    self.mandateOptions = mandateOptions
                    self.verificationMethod = verificationMethod
                }

                public enum Currency: String, Codable, Hashable, Sendable {
                    case cad
                    case usd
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

            /// If this is a `amazon_pay` SetupIntent, this sub-hash contains details about the AmazonPay payment method options.
            public struct AmazonPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `bacs_debit` SetupIntent, this sub-hash contains details about the Bacs Debit payment method options.
            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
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

            /// If this is a `bizum` SetupIntent, this sub-hash contains details about the Bizum payment method options.
            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public struct Blik: Codable, Hashable, Sendable {
                /// The 6-digit BLIK code that a customer has generated using their banking application.
                public var code: String?
                /// Details of the BLIK mandate.
                public var mandateOptions: MandateOptions?

                public init(
                    code: String? = nil,
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.code = code
                    self.mandateOptions = mandateOptions
                }

                /// Details of the BLIK mandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Expiry date of the mandate.
                    public var expiresAt: Date?

                    public init(
                        expiresAt: Date? = nil
                    ) {
                        self.expiresAt = expiresAt
                    }
                }
            }

            /// Configuration for any card setup attempted on this SetupIntent.
            public struct Card: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate for cards issued in India.
                public var mandateOptions: MandateOptions?
                /// When specified, this parameter signals that a card has been collected as MOTO (Mail Order Telephone Order) and thus.
                public var moto: Bool?
                /// Selected network to process this SetupIntent on.
                public var network: Network?
                /// We strongly recommend that you rely on our SCA Engine to automatically prompt your customers for authentication based.
                public var requestThreeDSecure: RequestThreeDSecure?
                /// Set to indicate the future transaction type usage for the card being set up.
                public var setupCredentialUsage: SetupCredentialUsage?
                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public var threeDSecure: ThreeDSecure?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    moto: Bool? = nil,
                    network: Network? = nil,
                    requestThreeDSecure: RequestThreeDSecure? = nil,
                    setupCredentialUsage: SetupCredentialUsage? = nil,
                    threeDSecure: ThreeDSecure? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.moto = moto
                    self.network = network
                    self.requestThreeDSecure = requestThreeDSecure
                    self.setupCredentialUsage = setupCredentialUsage
                    self.threeDSecure = threeDSecure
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

                public enum SetupCredentialUsage: String, Codable, Hashable, Sendable {
                    case installment
                    case recurring
                    case unscheduled
                }

                /// Configuration options for setting up an eMandate for cards issued in India.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments, specified in the presentment currency.
                    public var amount: Int
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType
                    /// Currency in which future payments will be charged.
                    public var currency: Stripe.Currency
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?
                    /// Specifies payment frequency.
                    public var interval: Interval
                    /// The number of intervals between payments.
                    public var intervalCount: Int?
                    /// Unique identifier for the mandate or subscription.
                    public var reference: String
                    /// Start date of the mandate or subscription.
                    public var startDate: Date
                    /// Specifies the type of mandates supported.
                    public var supportedTypes: [String]?

                    public init(
                        amount: Int,
                        amountType: AmountType,
                        currency: Stripe.Currency,
                        description: String? = nil,
                        endDate: Date? = nil,
                        interval: Interval,
                        intervalCount: Int? = nil,
                        reference: String,
                        startDate: Date,
                        supportedTypes: [String]? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.currency = currency
                        self.description = description
                        self.endDate = endDate
                        self.interval = interval
                        self.intervalCount = intervalCount
                        self.reference = reference
                        self.startDate = startDate
                        self.supportedTypes = supportedTypes
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case sporadic
                        case week
                        case year
                    }
                }

                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public struct ThreeDSecure: Codable, Hashable, Sendable {
                    /// The `transStatus` returned from the card Issuer’s ACS in the ARes.
                    public var aresTransStatus: AresTransStatus?
                    /// The cryptogram, also known as the "authentication value" (AAV, CAVV or AEVV).
                    public var cryptogram: String?
                    /// The Electronic Commerce Indicator (ECI) is returned by your 3D Secure provider and indicates what degree of.
                    public var electronicCommerceIndicator: ElectronicCommerceIndicator?
                    /// Network specific 3DS fields.
                    public var networkOptions: NetworkOptions?
                    /// The challenge indicator (`threeDSRequestorChallengeInd`) which was requested in the AReq sent to the card Issuer's.
                    public var requestorChallengeIndicator: String?
                    /// For 3D Secure 1, the XID.
                    public var transactionId: String?
                    /// The version of 3D Secure that was performed.
                    public var version: Version?

                    public init(
                        aresTransStatus: AresTransStatus? = nil,
                        cryptogram: String? = nil,
                        electronicCommerceIndicator: ElectronicCommerceIndicator? = nil,
                        networkOptions: NetworkOptions? = nil,
                        requestorChallengeIndicator: String? = nil,
                        transactionId: String? = nil,
                        version: Version? = nil
                    ) {
                        self.aresTransStatus = aresTransStatus
                        self.cryptogram = cryptogram
                        self.electronicCommerceIndicator = electronicCommerceIndicator
                        self.networkOptions = networkOptions
                        self.requestorChallengeIndicator = requestorChallengeIndicator
                        self.transactionId = transactionId
                        self.version = version
                    }

                    public enum AresTransStatus: String, Codable, Hashable, Sendable {
                        case A
                        case C
                        case I
                        case N
                        case R
                        case U
                        case Y
                    }

                    public enum ElectronicCommerceIndicator: String, Codable, Hashable, Sendable {
                        case value01 = "01"
                        case value02 = "02"
                        case value05 = "05"
                        case value06 = "06"
                        case value07 = "07"
                    }

                    public enum Version: String, Codable, Hashable, Sendable {
                        case value1_0_2 = "1.0.2"
                        case value2_1_0 = "2.1.0"
                        case value2_2_0 = "2.2.0"
                        case value2_3_0 = "2.3.0"
                        case value2_3_1 = "2.3.1"
                    }

                    /// Network specific 3DS fields.
                    public struct NetworkOptions: Codable, Hashable, Sendable {
                        /// Cartes Bancaires-specific 3DS fields.
                        public var cartesBancaires: CartesBancaires?

                        public init(
                            cartesBancaires: CartesBancaires? = nil
                        ) {
                            self.cartesBancaires = cartesBancaires
                        }

                        /// Cartes Bancaires-specific 3DS fields.
                        public struct CartesBancaires: Codable, Hashable, Sendable {
                            /// The cryptogram calculation algorithm used by the card Issuer's ACS to calculate the Authentication cryptogram.
                            public var cbAvalgo: CbAvalgo
                            /// The exemption indicator returned from Cartes Bancaires in the ARes.
                            public var cbExemption: String?
                            /// The risk score returned from Cartes Bancaires in the ARes.
                            public var cbScore: Int?

                            public init(
                                cbAvalgo: CbAvalgo,
                                cbExemption: String? = nil,
                                cbScore: Int? = nil
                            ) {
                                self.cbAvalgo = cbAvalgo
                                self.cbExemption = cbExemption
                                self.cbScore = cbScore
                            }

                            public enum CbAvalgo: String, Codable, Hashable, Sendable {
                                case value0 = "0"
                                case value1 = "1"
                                case value2 = "2"
                                case value3 = "3"
                                case value4 = "4"
                                case A
                            }
                        }
                    }
                }
            }

            /// If this is a `card_present` PaymentMethod, this sub-hash contains details about the card-present payment method.
            public struct CardPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method options.
            public struct Klarna: Codable, Hashable, Sendable {
                /// The currency of the SetupIntent.
                public var currency: Stripe.Currency?
                /// On-demand details if setting up a payment method for on-demand payments.
                public var onDemand: OnDemand?
                /// Preferred language of the Klarna authorization page that the customer is redirected to.
                public var preferredLocale: PreferredLocale?
                /// Subscription details if setting up or charging a subscription.
                public var subscriptions: Stripe.Clearable<[Subscriptions]>?

                public init(
                    currency: Stripe.Currency? = nil,
                    onDemand: OnDemand? = nil,
                    preferredLocale: PreferredLocale? = nil,
                    subscriptions: Stripe.Clearable<[Subscriptions]>? = nil
                ) {
                    self.currency = currency
                    self.onDemand = onDemand
                    self.preferredLocale = preferredLocale
                    self.subscriptions = subscriptions
                }

                public enum PreferredLocale: String, Codable, Hashable, Sendable {
                    case csCZ = "cs-CZ"
                    case daDK = "da-DK"
                    case deAT = "de-AT"
                    case deCH = "de-CH"
                    case deDE = "de-DE"
                    case elGR = "el-GR"
                    case enAT = "en-AT"
                    case enAU = "en-AU"
                    case enBE = "en-BE"
                    case enCA = "en-CA"
                    case enCH = "en-CH"
                    case enCZ = "en-CZ"
                    case enDE = "en-DE"
                    case enDK = "en-DK"
                    case enES = "en-ES"
                    case enFI = "en-FI"
                    case enFR = "en-FR"
                    case enGB = "en-GB"
                    case enGR = "en-GR"
                    case enIE = "en-IE"
                    case enIT = "en-IT"
                    case enNL = "en-NL"
                    case enNO = "en-NO"
                    case enNZ = "en-NZ"
                    case enPL = "en-PL"
                    case enPT = "en-PT"
                    case enRO = "en-RO"
                    case enSE = "en-SE"
                    case enUS = "en-US"
                    case esES = "es-ES"
                    case esUS = "es-US"
                    case fiFI = "fi-FI"
                    case frBE = "fr-BE"
                    case frCA = "fr-CA"
                    case frCH = "fr-CH"
                    case frFR = "fr-FR"
                    case itCH = "it-CH"
                    case itIT = "it-IT"
                    case nbNO = "nb-NO"
                    case nlBE = "nl-BE"
                    case nlNL = "nl-NL"
                    case plPL = "pl-PL"
                    case ptPT = "pt-PT"
                    case roRO = "ro-RO"
                    case svFI = "sv-FI"
                    case svSE = "sv-SE"
                }

                /// On-demand details if setting up a payment method for on-demand payments.
                public struct OnDemand: Codable, Hashable, Sendable {
                    /// Your average amount value.
                    public var averageAmount: Int?
                    /// The maximum value you may charge a customer per purchase.
                    public var maximumAmount: Int?
                    /// The lowest or minimum value you may charge a customer per purchase.
                    public var minimumAmount: Int?
                    /// Interval at which the customer is making purchases.
                    public var purchaseInterval: PurchaseInterval?
                    /// The number of `purchase_interval` between charges.
                    public var purchaseIntervalCount: Int?

                    public init(
                        averageAmount: Int? = nil,
                        maximumAmount: Int? = nil,
                        minimumAmount: Int? = nil,
                        purchaseInterval: PurchaseInterval? = nil,
                        purchaseIntervalCount: Int? = nil
                    ) {
                        self.averageAmount = averageAmount
                        self.maximumAmount = maximumAmount
                        self.minimumAmount = minimumAmount
                        self.purchaseInterval = purchaseInterval
                        self.purchaseIntervalCount = purchaseIntervalCount
                    }

                    public enum PurchaseInterval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case week
                        case year
                    }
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

            /// If this is a `link` PaymentMethod, this sub-hash contains details about the Link payment method options (Link is also.
            public struct Link: Codable, Hashable, Sendable {
                /// [Deprecated] This is a legacy parameter that no longer has any function.
                public var persistentToken: String?

                public init(
                    persistentToken: String? = nil
                ) {
                    self.persistentToken = persistentToken
                }
            }

            /// If this is a `paypal` PaymentMethod, this sub-hash contains details about the PayPal payment method options.
            public struct Paypal: Codable, Hashable, Sendable {
                /// The PayPal Billing Agreement ID (BAID).
                public var billingAgreementId: String?

                public init(
                    billingAgreementId: String? = nil
                ) {
                    self.billingAgreementId = billingAgreementId
                }
            }

            /// If this is a `payto` SetupIntent, this sub-hash contains details about the PayTo payment method options.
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

            /// If this is a `pix` SetupIntent, this sub-hash contains details about the Pix payment method options.
            public struct Pix: Codable, Hashable, Sendable {
                /// Additional fields for mandate creation.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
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

            /// If this is a `sepa_debit` SetupIntent, this sub-hash contains details about the SEPA Debit payment method options.
            public struct SepaDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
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

            /// If this is a `upi` SetupIntent, this sub-hash contains details about the UPI payment method options.
            public struct Upi: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate.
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

            /// If this is a `us_bank_account` SetupIntent, this sub-hash contains details about the US bank account payment method.
            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Additional fields for Financial Connections Session creation.
                public var financialConnections: FinancialConnections?
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Additional fields for network related functions.
                public var networks: Networks?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    financialConnections: FinancialConnections? = nil,
                    mandateOptions: MandateOptions? = nil,
                    networks: Networks? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.financialConnections = financialConnections
                    self.mandateOptions = mandateOptions
                    self.networks = networks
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

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// The method used to collect offline mandate customer acceptance.
                    public var collectionMethod: CollectionMethod?

                    public init(
                        collectionMethod: CollectionMethod? = nil
                    ) {
                        self.collectionMethod = collectionMethod
                    }

                    public enum CollectionMethod: String, Codable, Hashable, Sendable {
                        case value = ""
                        case paper
                    }
                }

                /// Additional fields for network related functions.
                public struct Networks: Codable, Hashable, Sendable {
                    /// Triggers validations to run across the selected networks.
                    public var requested: [Requested]?

                    public init(
                        requested: [Requested]? = nil
                    ) {
                        self.requested = requested
                    }

                    public enum Requested: String, Codable, Hashable, Sendable {
                        case ach
                        case usDomesticWire = "us_domestic_wire"
                    }
                }
            }
        }
    }

    public typealias Response = Stripe.Setup.Intent
}

// POST /v1/setup_intents
extension Stripe.Setup.Intent.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// The list of payment method types to allow for this SetupIntent.
        public var allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]?
        /// If present, the SetupIntent's payment method will be attached to the in-context Stripe Account.
        public var attachToSelf: Bool?
        /// When you enable this parameter, this SetupIntent accepts payment methods that you enable in the Dashboard and that.
        public var automaticPaymentMethods: AutomaticPaymentMethods?
        /// Set to `true` to attempt to confirm this SetupIntent immediately.
        public var confirm: Bool?
        /// ID of the ConfirmationToken used to confirm this SetupIntent.
        public var confirmationToken: String?
        /// ID of the Customer this SetupIntent belongs to, if one exists.
        public var customer: String?
        /// ID of the Account this SetupIntent belongs to, if one exists.
        public var customerAccount: String?
        /// An arbitrary string attached to the object.
        public var description: String?
        /// The list of payment method types to exclude from use with this SetupIntent.
        public var excludedPaymentMethodTypes: [ExcludedPaymentMethodTypes]?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Indicates the directions of money movement for which this payment method is intended to be used.
        public var flowDirections: [FlowDirections]?
        /// This hash contains details about the mandate to create.
        public var mandateData: Stripe.Clearable<MandateData>?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The Stripe account ID created for this SetupIntent.
        public var onBehalfOf: String?
        /// The ID of a PaymentMethod to attach to this SetupIntent.
        public var paymentMethod: String?
        /// The ID of the payment method configuration to use with this SetupIntent.
        public var paymentMethodConfiguration: String?
        /// When included, this hash creates a PaymentMethod that is set as the `payment_method` value in the SetupIntent.
        public var paymentMethodData: PaymentMethodData?
        /// Payment method-specific configuration for this SetupIntent.
        public var paymentMethodOptions: PaymentMethodOptions?
        /// The URL to redirect your customer back to after they authenticate or cancel their payment on the payment method's app.
        public var returnUrl: String?
        /// If you populate this hash, this SetupIntent generates a `single_use` mandate after successful completion.
        public var singleUse: SingleUse?
        /// Indicates how the payment method is intended to be used in the future.
        public var usage: Usage?
        /// Set to `true` when confirming server-side and using Stripe.js, iOS, or Android client-side SDKs to handle the next.
        public var useStripeSdk: Bool?

        public init(
            allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]? = nil,
            attachToSelf: Bool? = nil,
            automaticPaymentMethods: AutomaticPaymentMethods? = nil,
            confirm: Bool? = nil,
            confirmationToken: String? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            excludedPaymentMethodTypes: [ExcludedPaymentMethodTypes]? = nil,
            expand: [String]? = nil,
            flowDirections: [FlowDirections]? = nil,
            mandateData: Stripe.Clearable<MandateData>? = nil,
            metadata: [String: String]? = nil,
            onBehalfOf: String? = nil,
            paymentMethod: String? = nil,
            paymentMethodConfiguration: String? = nil,
            paymentMethodData: PaymentMethodData? = nil,
            paymentMethodOptions: PaymentMethodOptions? = nil,
            returnUrl: String? = nil,
            singleUse: SingleUse? = nil,
            usage: Usage? = nil,
            useStripeSdk: Bool? = nil
        ) {
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.attachToSelf = attachToSelf
            self.automaticPaymentMethods = automaticPaymentMethods
            self.confirm = confirm
            self.confirmationToken = confirmationToken
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.flowDirections = flowDirections
            self.mandateData = mandateData
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.paymentMethod = paymentMethod
            self.paymentMethodConfiguration = paymentMethodConfiguration
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.returnUrl = returnUrl
            self.singleUse = singleUse
            self.usage = usage
            self.useStripeSdk = useStripeSdk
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
            case bokuPromptpay = "boku_promptpay"
            case boleto
            case capchasePay = "capchase_pay"
            case card
            case cardPresent = "card_present"
            case cashapp
            case checkScan = "check_scan"
            case clickToPay = "click_to_pay"
            case crypto
            case customerBalance = "customer_balance"
            case demoPay = "demo_pay"
            case duitnow
            case dummyAuthPush = "dummy_auth_push"
            case dummyPassthroughCard = "dummy_passthrough_card"
            case edenred
            case eps
            case fpx
            case gcash
            case getbalance
            case giftCard = "gift_card"
            case giropay
            case gopay
            case grabpay
            case idBankTransfer = "id_bank_transfer"
            case ideal
            case interacPresent = "interac_present"
            case kakaoPay = "kakao_pay"
            case klarna
            case knet
            case konbini
            case krCard = "kr_card"
            case krMarket = "kr_market"
            case kriya
            case link
            case mbWay = "mb_way"
            case mobilepay
            case momo
            case mondu
            case multibanco
            case naverPay = "naver_pay"
            case netbanking
            case ngBank = "ng_bank"
            case ngBankTransfer = "ng_bank_transfer"
            case ngCard = "ng_card"
            case ngMarket = "ng_market"
            case ngUssd = "ng_ussd"
            case ngWallet = "ng_wallet"
            case nzBankAccount = "nz_bank_account"
            case octopus
            case oxxo
            case p24
            case paperCheck = "paper_check"
            case payByBank = "pay_by_bank"
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case qris
            case rechnung
            case revolutPay = "revolut_pay"
            case samsungPay = "samsung_pay"
            case satispay
            case scalapay
            case sepaDebit = "sepa_debit"
            case sequra
            case shopPay = "shop_pay"
            case shopeepay
            case sofort
            case southKoreaMarket = "south_korea_market"
            case stripeBalance = "stripe_balance"
            case sunbit
            case swish
            case tamara
            case testPay = "test_pay"
            case touchNGo = "touch_n_go"
            case truemoney
            case twint
            case upi
            case usBankAccount = "us_bank_account"
            case usCashVoucher = "us_cash_voucher"
            case vipps
            case wechatPay = "wechat_pay"
            case wero
            case zip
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

        public enum FlowDirections: String, Codable, Hashable, Sendable {
            case inbound
            case outbound
        }

        public enum Usage: String, Codable, Hashable, Sendable {
            case offSession = "off_session"
            case onSession = "on_session"
        }

        /// When you enable this parameter, this SetupIntent accepts payment methods that you enable in the Dashboard and that.
        public struct AutomaticPaymentMethods: Codable, Hashable, Sendable {
            /// Controls whether this SetupIntent will accept redirect-based payment methods.
            public var allowRedirects: AllowRedirects?
            /// Whether this feature is enabled.
            public var enabled: Bool

            public init(
                allowRedirects: AllowRedirects? = nil,
                enabled: Bool
            ) {
                self.allowRedirects = allowRedirects
                self.enabled = enabled
            }

            public enum AllowRedirects: String, Codable, Hashable, Sendable {
                case always
                case never
            }
        }

        public struct MandateData: Codable, Hashable, Sendable {
            /// This hash contains details about the customer acceptance of the Mandate.
            public var customerAcceptance: CustomerAcceptance

            public init(
                customerAcceptance: CustomerAcceptance
            ) {
                self.customerAcceptance = customerAcceptance
            }

            /// This hash contains details about the customer acceptance of the Mandate.
            public struct CustomerAcceptance: Codable, Hashable, Sendable {
                /// The time at which the customer accepted the Mandate.
                public var acceptedAt: Date?
                /// If this is a Mandate accepted offline, this hash contains details about the offline acceptance.
                public var offline: Offline?
                /// If this is a Mandate accepted online, this hash contains details about the online acceptance.
                public var online: Online?
                /// The type of customer acceptance information included with the Mandate.
                public var `type`: Type

                public init(
                    acceptedAt: Date? = nil,
                    offline: Offline? = nil,
                    online: Online? = nil,
                    `type`: Type
                ) {
                    self.acceptedAt = acceptedAt
                    self.offline = offline
                    self.online = online
                    self.`type` = `type`
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case offline
                    case online
                }

                /// If this is a Mandate accepted offline, this hash contains details about the offline acceptance.
                public struct Offline: Codable, Hashable, Sendable {
                    public init() {}
                }

                /// If this is a Mandate accepted online, this hash contains details about the online acceptance.
                public struct Online: Codable, Hashable, Sendable {
                    /// The IP address from which the Mandate was accepted by the customer.
                    public var ipAddress: String
                    /// The user agent of the browser from which the Mandate was accepted by the customer.
                    public var userAgent: String

                    public init(
                        ipAddress: String,
                        userAgent: String
                    ) {
                        self.ipAddress = ipAddress
                        self.userAgent = userAgent
                    }
                }
            }
        }

        /// When included, this hash creates a PaymentMethod that is set as the `payment_method` value in the SetupIntent.
        public struct PaymentMethodData: Codable, Hashable, Sendable {
            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public var acssDebit: AcssDebit?
            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public var affirm: Affirm?
            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public var afterpayClearpay: AfterpayClearpay?
            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public var alipay: Alipay?
            /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
            public var allowRedisplay: AllowRedisplay?
            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public var alma: Alma?
            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public var amazonPay: AmazonPay?
            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public var auBecsDebit: AuBecsDebit?
            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public var bacsDebit: BacsDebit?
            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public var bancontact: Bancontact?
            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public var billie: Billie?
            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public var billingDetails: BillingDetails?
            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public var bizum: Bizum?
            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public var blik: Blik?
            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public var boleto: Boleto?
            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public var cashapp: Cashapp?
            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public var crypto: Crypto?
            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public var customerBalance: CustomerBalance?
            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public var eps: Eps?
            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public var fpx: Fpx?
            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public var giropay: Giropay?
            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public var grabpay: Grabpay?
            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public var ideal: Ideal?
            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public var interacPresent: InteracPresent?
            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public var kakaoPay: KakaoPay?
            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public var klarna: Klarna?
            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public var konbini: Konbini?
            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public var krCard: KrCard?
            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public var link: Link?
            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public var mbWay: MbWay?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: [String: String]?
            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public var mobilepay: Mobilepay?
            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public var multibanco: Multibanco?
            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public var naverPay: NaverPay?
            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public var nzBankAccount: NzBankAccount?
            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public var oxxo: Oxxo?
            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public var p24: P24?
            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public var payByBank: PayByBank?
            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public var payco: Payco?
            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public var paynow: Paynow?
            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public var paypal: Paypal?
            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public var paypay: Paypay?
            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public var payto: Payto?
            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public var pix: Pix?
            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public var promptpay: Promptpay?
            /// Options to configure Radar.
            public var radarOptions: RadarOptions?
            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public var revolutPay: RevolutPay?
            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public var samsungPay: SamsungPay?
            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public var satispay: Satispay?
            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public var scalapay: Scalapay?
            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public var sepaDebit: SepaDebit?
            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public var sequra: Sequra?
            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public var sofort: Sofort?
            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public var sunbit: Sunbit?
            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public var swish: Swish?
            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public var twint: Twint?
            /// The type of the PaymentMethod.
            public var `type`: Type
            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
            public var upi: Upi?
            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public var usBankAccount: UsBankAccount?
            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public var wechatPay: WechatPay?
            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public var zip: Zip?

            public init(
                acssDebit: AcssDebit? = nil,
                affirm: Affirm? = nil,
                afterpayClearpay: AfterpayClearpay? = nil,
                alipay: Alipay? = nil,
                allowRedisplay: AllowRedisplay? = nil,
                alma: Alma? = nil,
                amazonPay: AmazonPay? = nil,
                auBecsDebit: AuBecsDebit? = nil,
                bacsDebit: BacsDebit? = nil,
                bancontact: Bancontact? = nil,
                billie: Billie? = nil,
                billingDetails: BillingDetails? = nil,
                bizum: Bizum? = nil,
                blik: Blik? = nil,
                boleto: Boleto? = nil,
                cashapp: Cashapp? = nil,
                crypto: Crypto? = nil,
                customerBalance: CustomerBalance? = nil,
                eps: Eps? = nil,
                fpx: Fpx? = nil,
                giropay: Giropay? = nil,
                grabpay: Grabpay? = nil,
                ideal: Ideal? = nil,
                interacPresent: InteracPresent? = nil,
                kakaoPay: KakaoPay? = nil,
                klarna: Klarna? = nil,
                konbini: Konbini? = nil,
                krCard: KrCard? = nil,
                link: Link? = nil,
                mbWay: MbWay? = nil,
                metadata: [String: String]? = nil,
                mobilepay: Mobilepay? = nil,
                multibanco: Multibanco? = nil,
                naverPay: NaverPay? = nil,
                nzBankAccount: NzBankAccount? = nil,
                oxxo: Oxxo? = nil,
                p24: P24? = nil,
                payByBank: PayByBank? = nil,
                payco: Payco? = nil,
                paynow: Paynow? = nil,
                paypal: Paypal? = nil,
                paypay: Paypay? = nil,
                payto: Payto? = nil,
                pix: Pix? = nil,
                promptpay: Promptpay? = nil,
                radarOptions: RadarOptions? = nil,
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
                `type`: Type,
                upi: Upi? = nil,
                usBankAccount: UsBankAccount? = nil,
                wechatPay: WechatPay? = nil,
                zip: Zip? = nil
            ) {
                self.acssDebit = acssDebit
                self.affirm = affirm
                self.afterpayClearpay = afterpayClearpay
                self.alipay = alipay
                self.allowRedisplay = allowRedisplay
                self.alma = alma
                self.amazonPay = amazonPay
                self.auBecsDebit = auBecsDebit
                self.bacsDebit = bacsDebit
                self.bancontact = bancontact
                self.billie = billie
                self.billingDetails = billingDetails
                self.bizum = bizum
                self.blik = blik
                self.boleto = boleto
                self.cashapp = cashapp
                self.crypto = crypto
                self.customerBalance = customerBalance
                self.eps = eps
                self.fpx = fpx
                self.giropay = giropay
                self.grabpay = grabpay
                self.ideal = ideal
                self.interacPresent = interacPresent
                self.kakaoPay = kakaoPay
                self.klarna = klarna
                self.konbini = konbini
                self.krCard = krCard
                self.link = link
                self.mbWay = mbWay
                self.metadata = metadata
                self.mobilepay = mobilepay
                self.multibanco = multibanco
                self.naverPay = naverPay
                self.nzBankAccount = nzBankAccount
                self.oxxo = oxxo
                self.p24 = p24
                self.payByBank = payByBank
                self.payco = payco
                self.paynow = paynow
                self.paypal = paypal
                self.paypay = paypay
                self.payto = payto
                self.pix = pix
                self.promptpay = promptpay
                self.radarOptions = radarOptions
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
                self.`type` = `type`
                self.upi = upi
                self.usBankAccount = usBankAccount
                self.wechatPay = wechatPay
                self.zip = zip
            }

            public enum AllowRedisplay: String, Codable, Hashable, Sendable {
                case always
                case limited
                case unspecified
            }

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

            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Customer's bank account number.
                public var accountNumber: String
                /// Institution number of the customer's bank.
                public var institutionNumber: String
                /// Transit number of the customer's bank.
                public var transitNumber: String

                public init(
                    accountNumber: String,
                    institutionNumber: String,
                    transitNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.institutionNumber = institutionNumber
                    self.transitNumber = transitNumber
                }
            }

            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public struct Affirm: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public struct AfterpayClearpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public struct Alipay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public struct Alma: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public struct AmazonPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public struct AuBecsDebit: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String

                public init(
                    accountNumber: String,
                    bsbNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                }
            }

            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Account number of the bank account that the funds will be debited from.
                public var accountNumber: String?
                /// Sort code of the bank account.
                public var sortCode: String?

                public init(
                    accountNumber: String? = nil,
                    sortCode: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.sortCode = sortCode
                }
            }

            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public struct Bancontact: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public struct Billie: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public struct BillingDetails: Codable, Hashable, Sendable {
                /// Billing address.
                public var address: Stripe.Clearable<Address>?
                /// Email address.
                public var email: String?
                /// Full name.
                public var name: String?
                /// Billing phone number (including extension).
                public var phone: String?
                /// Taxpayer identification number.
                public var taxId: String?

                public init(
                    address: Stripe.Clearable<Address>? = nil,
                    email: String? = nil,
                    name: String? = nil,
                    phone: String? = nil,
                    taxId: String? = nil
                ) {
                    self.address = address
                    self.email = email
                    self.name = name
                    self.phone = phone
                    self.taxId = taxId
                }

                public struct Address: Codable, Hashable, Sendable {
                    /// City, district, suburb, town, or village.
                    public var city: String?
                    /// Two-letter country code (ISO 3166-1 alpha-2).
                    public var country: String?
                    /// Address line 1, such as the street, PO Box, or company name.
                    public var line1: String?
                    /// Address line 2, such as the apartment, suite, unit, or building.
                    public var line2: String?
                    /// ZIP or postal code.
                    public var postalCode: String?
                    /// State, county, province, or region (ISO 3166-2).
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

            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public struct Blik: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public struct Boleto: Codable, Hashable, Sendable {
                /// The tax ID of the customer (CPF for individual consumers or CNPJ for businesses consumers).
                public var taxId: String

                public init(
                    taxId: String
                ) {
                    self.taxId = taxId
                }
            }

            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public struct Cashapp: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public struct Crypto: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public struct CustomerBalance: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public struct Eps: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case arzteUndApothekerBank = "arzte_und_apotheker_bank"
                    case austrianAnadiBankAg = "austrian_anadi_bank_ag"
                    case bankAustria = "bank_austria"
                    case bankhausCarlSpangler = "bankhaus_carl_spangler"
                    case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
                    case bawagPskAg = "bawag_psk_ag"
                    case bksBankAg = "bks_bank_ag"
                    case brullKallmusBankAg = "brull_kallmus_bank_ag"
                    case btvVierLanderBank = "btv_vier_lander_bank"
                    case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
                    case deutscheBankAg = "deutsche_bank_ag"
                    case dolomitenbank
                    case easybankAg = "easybank_ag"
                    case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
                    case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
                    case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
                    case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
                    case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
                    case hypoTirolBankAg = "hypo_tirol_bank_ag"
                    case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
                    case marchfelderBank = "marchfelder_bank"
                    case oberbankAg = "oberbank_ag"
                    case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
                    case schoellerbankAg = "schoellerbank_ag"
                    case spardaBankWien = "sparda_bank_wien"
                    case volksbankGruppe = "volksbank_gruppe"
                    case volkskreditbankAg = "volkskreditbank_ag"
                    case vrBankBraunau = "vr_bank_braunau"
                }
            }

            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public struct Fpx: Codable, Hashable, Sendable {
                /// Account holder type for FPX transaction.
                public var accountHolderType: AccountHolderType?
                /// The customer's bank.
                public var bank: Bank

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    bank: Bank
                ) {
                    self.accountHolderType = accountHolderType
                    self.bank = bank
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case affinBank = "affin_bank"
                    case agrobank
                    case allianceBank = "alliance_bank"
                    case ambank
                    case bankIslam = "bank_islam"
                    case bankMuamalat = "bank_muamalat"
                    case bankOfChina = "bank_of_china"
                    case bankRakyat = "bank_rakyat"
                    case bnpParibas = "bnp_paribas"
                    case bsn
                    case cimb
                    case citibank
                    case deutscheBank = "deutsche_bank"
                    case hongLeongBank = "hong_leong_bank"
                    case hsbc
                    case kfh
                    case maybank2e
                    case maybank2u
                    case mbsbBank = "mbsb_bank"
                    case ocbc
                    case pbEnterprise = "pb_enterprise"
                    case publicBank = "public_bank"
                    case rhb
                    case standardChartered = "standard_chartered"
                    case uob
                }
            }

            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public struct Giropay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public struct Grabpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public struct Ideal: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case abnAmro = "abn_amro"
                    case adyen
                    case asnBank = "asn_bank"
                    case bunq
                    case buut
                    case finom
                    case handelsbanken
                    case ing
                    case knab
                    case mollie
                    case moneyou
                    case n26
                    case nn
                    case rabobank
                    case regiobank
                    case revolut
                    case snsBank = "sns_bank"
                    case triodosBank = "triodos_bank"
                    case vanLanschot = "van_lanschot"
                    case yoursafe
                }
            }

            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public struct InteracPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public struct KakaoPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public struct Klarna: Codable, Hashable, Sendable {
                /// Customer's date of birth.
                public var dob: Dob?

                public init(
                    dob: Dob? = nil
                ) {
                    self.dob = dob
                }

                /// Customer's date of birth.
                public struct Dob: Codable, Hashable, Sendable {
                    /// The day of birth, between 1 and 31.
                    public var day: Int
                    /// The month of birth, between 1 and 12.
                    public var month: Int
                    /// The four-digit year of birth.
                    public var year: Int

                    public init(
                        day: Int,
                        month: Int,
                        year: Int
                    ) {
                        self.day = day
                        self.month = month
                        self.year = year
                    }
                }
            }

            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public struct Konbini: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public struct KrCard: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public struct Link: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public struct MbWay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public struct Mobilepay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public struct Multibanco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public struct NaverPay: Codable, Hashable, Sendable {
                /// Whether to use Naver Pay points or a card to fund this transaction.
                public var funding: Funding?

                public init(
                    funding: Funding? = nil
                ) {
                    self.funding = funding
                }

                public enum Funding: String, Codable, Hashable, Sendable {
                    case card
                    case points
                }
            }

            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public struct NzBankAccount: Codable, Hashable, Sendable {
                /// The name on the bank account.
                public var accountHolderName: String?
                /// The account number for the bank account.
                public var accountNumber: String
                /// The numeric code for the bank account's bank.
                public var bankCode: String
                /// The numeric code for the bank account's bank branch.
                public var branchCode: String
                public var reference: String?
                /// The suffix of the bank account number.
                public var suffix: String

                public init(
                    accountHolderName: String? = nil,
                    accountNumber: String,
                    bankCode: String,
                    branchCode: String,
                    reference: String? = nil,
                    suffix: String
                ) {
                    self.accountHolderName = accountHolderName
                    self.accountNumber = accountNumber
                    self.bankCode = bankCode
                    self.branchCode = branchCode
                    self.reference = reference
                    self.suffix = suffix
                }
            }

            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public struct Oxxo: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public struct P24: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case aliorBank = "alior_bank"
                    case bankMillennium = "bank_millennium"
                    case bankNowyBfgSa = "bank_nowy_bfg_sa"
                    case bankPekaoSa = "bank_pekao_sa"
                    case bankiSpbdzielcze = "banki_spbdzielcze"
                    case blik
                    case bnpParibas = "bnp_paribas"
                    case boz
                    case citiHandlowy = "citi_handlowy"
                    case creditAgricole = "credit_agricole"
                    case envelobank
                    case etransferPocztowy24 = "etransfer_pocztowy24"
                    case getinBank = "getin_bank"
                    case ideabank
                    case ing
                    case inteligo
                    case mbankMtransfer = "mbank_mtransfer"
                    case nestPrzelew = "nest_przelew"
                    case noblePay = "noble_pay"
                    case pbacZIpko = "pbac_z_ipko"
                    case plusBank = "plus_bank"
                    case santanderPrzelew24 = "santander_przelew24"
                    case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
                    case toyotaBank = "toyota_bank"
                    case velobank
                    case volkswagenBank = "volkswagen_bank"
                }
            }

            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public struct PayByBank: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public struct Payco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public struct Paynow: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public struct Paypal: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public struct Paypay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public struct Payto: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String?
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String?
                /// The PayID alias for the bank account.
                public var payId: String?

                public init(
                    accountNumber: String? = nil,
                    bsbNumber: String? = nil,
                    payId: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                    self.payId = payId
                }
            }

            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public struct Pix: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public struct Promptpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Options to configure Radar.
            public struct RadarOptions: Codable, Hashable, Sendable {
                /// A Radar Session is a snapshot of the browser metadata and device details that help Radar make more accurate.
                public var session: String?

                public init(
                    session: String? = nil
                ) {
                    self.session = session
                }
            }

            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public struct RevolutPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public struct SamsungPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public struct Satispay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public struct Scalapay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public struct SepaDebit: Codable, Hashable, Sendable {
                /// IBAN of the bank account.
                public var iban: String

                public init(
                    iban: String
                ) {
                    self.iban = iban
                }
            }

            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public struct Sequra: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public struct Sofort: Codable, Hashable, Sendable {
                /// Two-letter ISO code representing the country the bank account is located in.
                public var country: Country

                public init(
                    country: Country
                ) {
                    self.country = country
                }

                public enum Country: String, Codable, Hashable, Sendable {
                    case AT
                    case BE
                    case DE
                    case ES
                    case IT
                    case NL
                }
            }

            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public struct Sunbit: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public struct Swish: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public struct Twint: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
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

            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Account holder type: individual or company.
                public var accountHolderType: AccountHolderType?
                /// Account number of the bank account.
                public var accountNumber: String?
                /// Account type: checkings or savings.
                public var accountType: AccountType?
                /// The ID of a Financial Connections Account to use as a payment method.
                public var financialConnectionsAccount: String?
                /// Routing number of the bank account.
                public var routingNumber: String?

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    accountNumber: String? = nil,
                    accountType: AccountType? = nil,
                    financialConnectionsAccount: String? = nil,
                    routingNumber: String? = nil
                ) {
                    self.accountHolderType = accountHolderType
                    self.accountNumber = accountNumber
                    self.accountType = accountType
                    self.financialConnectionsAccount = financialConnectionsAccount
                    self.routingNumber = routingNumber
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum AccountType: String, Codable, Hashable, Sendable {
                    case checking
                    case savings
                }
            }

            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public struct WechatPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public struct Zip: Codable, Hashable, Sendable {
                public init() {}
            }
        }

        /// Payment method-specific configuration for this SetupIntent.
        public struct PaymentMethodOptions: Codable, Hashable, Sendable {
            /// If this is a `acss_debit` SetupIntent, this sub-hash contains details about the ACSS Debit payment method options.
            public var acssDebit: AcssDebit?
            /// If this is a `amazon_pay` SetupIntent, this sub-hash contains details about the AmazonPay payment method options.
            public var amazonPay: AmazonPay?
            /// If this is a `bacs_debit` SetupIntent, this sub-hash contains details about the Bacs Debit payment method options.
            public var bacsDebit: BacsDebit?
            /// If this is a `bizum` SetupIntent, this sub-hash contains details about the Bizum payment method options.
            public var bizum: Bizum?
            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public var blik: Blik?
            /// Configuration for any card setup attempted on this SetupIntent.
            public var card: Card?
            /// If this is a `card_present` PaymentMethod, this sub-hash contains details about the card-present payment method.
            public var cardPresent: CardPresent?
            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method options.
            public var klarna: Klarna?
            /// If this is a `link` PaymentMethod, this sub-hash contains details about the Link payment method options (Link is also.
            public var link: Link?
            /// If this is a `paypal` PaymentMethod, this sub-hash contains details about the PayPal payment method options.
            public var paypal: Paypal?
            /// If this is a `payto` SetupIntent, this sub-hash contains details about the PayTo payment method options.
            public var payto: Payto?
            /// If this is a `pix` SetupIntent, this sub-hash contains details about the Pix payment method options.
            public var pix: Pix?
            /// If this is a `sepa_debit` SetupIntent, this sub-hash contains details about the SEPA Debit payment method options.
            public var sepaDebit: SepaDebit?
            /// If this is a `upi` SetupIntent, this sub-hash contains details about the UPI payment method options.
            public var upi: Upi?
            /// If this is a `us_bank_account` SetupIntent, this sub-hash contains details about the US bank account payment method.
            public var usBankAccount: UsBankAccount?

            public init(
                acssDebit: AcssDebit? = nil,
                amazonPay: AmazonPay? = nil,
                bacsDebit: BacsDebit? = nil,
                bizum: Bizum? = nil,
                blik: Blik? = nil,
                card: Card? = nil,
                cardPresent: CardPresent? = nil,
                klarna: Klarna? = nil,
                link: Link? = nil,
                paypal: Paypal? = nil,
                payto: Payto? = nil,
                pix: Pix? = nil,
                sepaDebit: SepaDebit? = nil,
                upi: Upi? = nil,
                usBankAccount: UsBankAccount? = nil
            ) {
                self.acssDebit = acssDebit
                self.amazonPay = amazonPay
                self.bacsDebit = bacsDebit
                self.bizum = bizum
                self.blik = blik
                self.card = card
                self.cardPresent = cardPresent
                self.klarna = klarna
                self.link = link
                self.paypal = paypal
                self.payto = payto
                self.pix = pix
                self.sepaDebit = sepaDebit
                self.upi = upi
                self.usBankAccount = usBankAccount
            }

            /// If this is a `acss_debit` SetupIntent, this sub-hash contains details about the ACSS Debit payment method options.
            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Currency?
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    currency: Currency? = nil,
                    mandateOptions: MandateOptions? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.currency = currency
                    self.mandateOptions = mandateOptions
                    self.verificationMethod = verificationMethod
                }

                public enum Currency: String, Codable, Hashable, Sendable {
                    case cad
                    case usd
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

            /// If this is a `amazon_pay` SetupIntent, this sub-hash contains details about the AmazonPay payment method options.
            public struct AmazonPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `bacs_debit` SetupIntent, this sub-hash contains details about the Bacs Debit payment method options.
            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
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

            /// If this is a `bizum` SetupIntent, this sub-hash contains details about the Bizum payment method options.
            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public struct Blik: Codable, Hashable, Sendable {
                /// The 6-digit BLIK code that a customer has generated using their banking application.
                public var code: String?
                /// Details of the BLIK mandate.
                public var mandateOptions: MandateOptions?

                public init(
                    code: String? = nil,
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.code = code
                    self.mandateOptions = mandateOptions
                }

                /// Details of the BLIK mandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Expiry date of the mandate.
                    public var expiresAt: Date?

                    public init(
                        expiresAt: Date? = nil
                    ) {
                        self.expiresAt = expiresAt
                    }
                }
            }

            /// Configuration for any card setup attempted on this SetupIntent.
            public struct Card: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate for cards issued in India.
                public var mandateOptions: MandateOptions?
                /// When specified, this parameter signals that a card has been collected as MOTO (Mail Order Telephone Order) and thus.
                public var moto: Bool?
                /// Selected network to process this SetupIntent on.
                public var network: Network?
                /// We strongly recommend that you rely on our SCA Engine to automatically prompt your customers for authentication based.
                public var requestThreeDSecure: RequestThreeDSecure?
                /// Set to indicate the future transaction type usage for the card being set up.
                public var setupCredentialUsage: SetupCredentialUsage?
                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public var threeDSecure: ThreeDSecure?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    moto: Bool? = nil,
                    network: Network? = nil,
                    requestThreeDSecure: RequestThreeDSecure? = nil,
                    setupCredentialUsage: SetupCredentialUsage? = nil,
                    threeDSecure: ThreeDSecure? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.moto = moto
                    self.network = network
                    self.requestThreeDSecure = requestThreeDSecure
                    self.setupCredentialUsage = setupCredentialUsage
                    self.threeDSecure = threeDSecure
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

                public enum SetupCredentialUsage: String, Codable, Hashable, Sendable {
                    case installment
                    case recurring
                    case unscheduled
                }

                /// Configuration options for setting up an eMandate for cards issued in India.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments, specified in the presentment currency.
                    public var amount: Int
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType
                    /// Currency in which future payments will be charged.
                    public var currency: Stripe.Currency
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?
                    /// Specifies payment frequency.
                    public var interval: Interval
                    /// The number of intervals between payments.
                    public var intervalCount: Int?
                    /// Unique identifier for the mandate or subscription.
                    public var reference: String
                    /// Start date of the mandate or subscription.
                    public var startDate: Date
                    /// Specifies the type of mandates supported.
                    public var supportedTypes: [String]?

                    public init(
                        amount: Int,
                        amountType: AmountType,
                        currency: Stripe.Currency,
                        description: String? = nil,
                        endDate: Date? = nil,
                        interval: Interval,
                        intervalCount: Int? = nil,
                        reference: String,
                        startDate: Date,
                        supportedTypes: [String]? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.currency = currency
                        self.description = description
                        self.endDate = endDate
                        self.interval = interval
                        self.intervalCount = intervalCount
                        self.reference = reference
                        self.startDate = startDate
                        self.supportedTypes = supportedTypes
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case sporadic
                        case week
                        case year
                    }
                }

                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public struct ThreeDSecure: Codable, Hashable, Sendable {
                    /// The `transStatus` returned from the card Issuer’s ACS in the ARes.
                    public var aresTransStatus: AresTransStatus?
                    /// The cryptogram, also known as the "authentication value" (AAV, CAVV or AEVV).
                    public var cryptogram: String?
                    /// The Electronic Commerce Indicator (ECI) is returned by your 3D Secure provider and indicates what degree of.
                    public var electronicCommerceIndicator: ElectronicCommerceIndicator?
                    /// Network specific 3DS fields.
                    public var networkOptions: NetworkOptions?
                    /// The challenge indicator (`threeDSRequestorChallengeInd`) which was requested in the AReq sent to the card Issuer's.
                    public var requestorChallengeIndicator: String?
                    /// For 3D Secure 1, the XID.
                    public var transactionId: String?
                    /// The version of 3D Secure that was performed.
                    public var version: Version?

                    public init(
                        aresTransStatus: AresTransStatus? = nil,
                        cryptogram: String? = nil,
                        electronicCommerceIndicator: ElectronicCommerceIndicator? = nil,
                        networkOptions: NetworkOptions? = nil,
                        requestorChallengeIndicator: String? = nil,
                        transactionId: String? = nil,
                        version: Version? = nil
                    ) {
                        self.aresTransStatus = aresTransStatus
                        self.cryptogram = cryptogram
                        self.electronicCommerceIndicator = electronicCommerceIndicator
                        self.networkOptions = networkOptions
                        self.requestorChallengeIndicator = requestorChallengeIndicator
                        self.transactionId = transactionId
                        self.version = version
                    }

                    public enum AresTransStatus: String, Codable, Hashable, Sendable {
                        case A
                        case C
                        case I
                        case N
                        case R
                        case U
                        case Y
                    }

                    public enum ElectronicCommerceIndicator: String, Codable, Hashable, Sendable {
                        case value01 = "01"
                        case value02 = "02"
                        case value05 = "05"
                        case value06 = "06"
                        case value07 = "07"
                    }

                    public enum Version: String, Codable, Hashable, Sendable {
                        case value1_0_2 = "1.0.2"
                        case value2_1_0 = "2.1.0"
                        case value2_2_0 = "2.2.0"
                        case value2_3_0 = "2.3.0"
                        case value2_3_1 = "2.3.1"
                    }

                    /// Network specific 3DS fields.
                    public struct NetworkOptions: Codable, Hashable, Sendable {
                        /// Cartes Bancaires-specific 3DS fields.
                        public var cartesBancaires: CartesBancaires?

                        public init(
                            cartesBancaires: CartesBancaires? = nil
                        ) {
                            self.cartesBancaires = cartesBancaires
                        }

                        /// Cartes Bancaires-specific 3DS fields.
                        public struct CartesBancaires: Codable, Hashable, Sendable {
                            /// The cryptogram calculation algorithm used by the card Issuer's ACS to calculate the Authentication cryptogram.
                            public var cbAvalgo: CbAvalgo
                            /// The exemption indicator returned from Cartes Bancaires in the ARes.
                            public var cbExemption: String?
                            /// The risk score returned from Cartes Bancaires in the ARes.
                            public var cbScore: Int?

                            public init(
                                cbAvalgo: CbAvalgo,
                                cbExemption: String? = nil,
                                cbScore: Int? = nil
                            ) {
                                self.cbAvalgo = cbAvalgo
                                self.cbExemption = cbExemption
                                self.cbScore = cbScore
                            }

                            public enum CbAvalgo: String, Codable, Hashable, Sendable {
                                case value0 = "0"
                                case value1 = "1"
                                case value2 = "2"
                                case value3 = "3"
                                case value4 = "4"
                                case A
                            }
                        }
                    }
                }
            }

            /// If this is a `card_present` PaymentMethod, this sub-hash contains details about the card-present payment method.
            public struct CardPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method options.
            public struct Klarna: Codable, Hashable, Sendable {
                /// The currency of the SetupIntent.
                public var currency: Stripe.Currency?
                /// On-demand details if setting up a payment method for on-demand payments.
                public var onDemand: OnDemand?
                /// Preferred language of the Klarna authorization page that the customer is redirected to.
                public var preferredLocale: PreferredLocale?
                /// Subscription details if setting up or charging a subscription.
                public var subscriptions: Stripe.Clearable<[Subscriptions]>?

                public init(
                    currency: Stripe.Currency? = nil,
                    onDemand: OnDemand? = nil,
                    preferredLocale: PreferredLocale? = nil,
                    subscriptions: Stripe.Clearable<[Subscriptions]>? = nil
                ) {
                    self.currency = currency
                    self.onDemand = onDemand
                    self.preferredLocale = preferredLocale
                    self.subscriptions = subscriptions
                }

                public enum PreferredLocale: String, Codable, Hashable, Sendable {
                    case csCZ = "cs-CZ"
                    case daDK = "da-DK"
                    case deAT = "de-AT"
                    case deCH = "de-CH"
                    case deDE = "de-DE"
                    case elGR = "el-GR"
                    case enAT = "en-AT"
                    case enAU = "en-AU"
                    case enBE = "en-BE"
                    case enCA = "en-CA"
                    case enCH = "en-CH"
                    case enCZ = "en-CZ"
                    case enDE = "en-DE"
                    case enDK = "en-DK"
                    case enES = "en-ES"
                    case enFI = "en-FI"
                    case enFR = "en-FR"
                    case enGB = "en-GB"
                    case enGR = "en-GR"
                    case enIE = "en-IE"
                    case enIT = "en-IT"
                    case enNL = "en-NL"
                    case enNO = "en-NO"
                    case enNZ = "en-NZ"
                    case enPL = "en-PL"
                    case enPT = "en-PT"
                    case enRO = "en-RO"
                    case enSE = "en-SE"
                    case enUS = "en-US"
                    case esES = "es-ES"
                    case esUS = "es-US"
                    case fiFI = "fi-FI"
                    case frBE = "fr-BE"
                    case frCA = "fr-CA"
                    case frCH = "fr-CH"
                    case frFR = "fr-FR"
                    case itCH = "it-CH"
                    case itIT = "it-IT"
                    case nbNO = "nb-NO"
                    case nlBE = "nl-BE"
                    case nlNL = "nl-NL"
                    case plPL = "pl-PL"
                    case ptPT = "pt-PT"
                    case roRO = "ro-RO"
                    case svFI = "sv-FI"
                    case svSE = "sv-SE"
                }

                /// On-demand details if setting up a payment method for on-demand payments.
                public struct OnDemand: Codable, Hashable, Sendable {
                    /// Your average amount value.
                    public var averageAmount: Int?
                    /// The maximum value you may charge a customer per purchase.
                    public var maximumAmount: Int?
                    /// The lowest or minimum value you may charge a customer per purchase.
                    public var minimumAmount: Int?
                    /// Interval at which the customer is making purchases.
                    public var purchaseInterval: PurchaseInterval?
                    /// The number of `purchase_interval` between charges.
                    public var purchaseIntervalCount: Int?

                    public init(
                        averageAmount: Int? = nil,
                        maximumAmount: Int? = nil,
                        minimumAmount: Int? = nil,
                        purchaseInterval: PurchaseInterval? = nil,
                        purchaseIntervalCount: Int? = nil
                    ) {
                        self.averageAmount = averageAmount
                        self.maximumAmount = maximumAmount
                        self.minimumAmount = minimumAmount
                        self.purchaseInterval = purchaseInterval
                        self.purchaseIntervalCount = purchaseIntervalCount
                    }

                    public enum PurchaseInterval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case week
                        case year
                    }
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

            /// If this is a `link` PaymentMethod, this sub-hash contains details about the Link payment method options (Link is also.
            public struct Link: Codable, Hashable, Sendable {
                /// [Deprecated] This is a legacy parameter that no longer has any function.
                public var persistentToken: String?

                public init(
                    persistentToken: String? = nil
                ) {
                    self.persistentToken = persistentToken
                }
            }

            /// If this is a `paypal` PaymentMethod, this sub-hash contains details about the PayPal payment method options.
            public struct Paypal: Codable, Hashable, Sendable {
                /// The PayPal Billing Agreement ID (BAID).
                public var billingAgreementId: String?

                public init(
                    billingAgreementId: String? = nil
                ) {
                    self.billingAgreementId = billingAgreementId
                }
            }

            /// If this is a `payto` SetupIntent, this sub-hash contains details about the PayTo payment method options.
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

            /// If this is a `pix` SetupIntent, this sub-hash contains details about the Pix payment method options.
            public struct Pix: Codable, Hashable, Sendable {
                /// Additional fields for mandate creation.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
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

            /// If this is a `sepa_debit` SetupIntent, this sub-hash contains details about the SEPA Debit payment method options.
            public struct SepaDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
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

            /// If this is a `upi` SetupIntent, this sub-hash contains details about the UPI payment method options.
            public struct Upi: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate.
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

            /// If this is a `us_bank_account` SetupIntent, this sub-hash contains details about the US bank account payment method.
            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Additional fields for Financial Connections Session creation.
                public var financialConnections: FinancialConnections?
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Additional fields for network related functions.
                public var networks: Networks?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    financialConnections: FinancialConnections? = nil,
                    mandateOptions: MandateOptions? = nil,
                    networks: Networks? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.financialConnections = financialConnections
                    self.mandateOptions = mandateOptions
                    self.networks = networks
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

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// The method used to collect offline mandate customer acceptance.
                    public var collectionMethod: CollectionMethod?

                    public init(
                        collectionMethod: CollectionMethod? = nil
                    ) {
                        self.collectionMethod = collectionMethod
                    }

                    public enum CollectionMethod: String, Codable, Hashable, Sendable {
                        case value = ""
                        case paper
                    }
                }

                /// Additional fields for network related functions.
                public struct Networks: Codable, Hashable, Sendable {
                    /// Triggers validations to run across the selected networks.
                    public var requested: [Requested]?

                    public init(
                        requested: [Requested]? = nil
                    ) {
                        self.requested = requested
                    }

                    public enum Requested: String, Codable, Hashable, Sendable {
                        case ach
                        case usDomesticWire = "us_domestic_wire"
                    }
                }
            }
        }

        /// If you populate this hash, this SetupIntent generates a `single_use` mandate after successful completion.
        public struct SingleUse: Codable, Hashable, Sendable {
            /// Amount the customer is granting permission to collect later.
            public var amount: Int
            /// Three-letter ISO currency code, in lowercase.
            public var currency: Stripe.Currency

            public init(
                amount: Int,
                currency: Stripe.Currency
            ) {
                self.amount = amount
                self.currency = currency
            }
        }
    }

    public typealias Response = Stripe.Setup.Intent
}

// GET /v1/setup_intents
extension Stripe.Setup.Intent.List {
    public struct Request: Codable, Hashable, Sendable {
        /// If present, the SetupIntent's payment method will be attached to the in-context Stripe Account.
        public var attachToSelf: Bool?
        /// A filter on the list, based on the object `created` field.
        public var created: Stripe.RangeQuery?
        /// Only return SetupIntents for the customer specified by this customer ID.
        public var customer: String?
        /// Only return SetupIntents for the account specified by this customer ID.
        public var customerAccount: String?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// Only return SetupIntents that associate with the specified payment method.
        public var paymentMethod: String?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            attachToSelf: Bool? = nil,
            created: Stripe.RangeQuery? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            paymentMethod: String? = nil,
            startingAfter: String? = nil
        ) {
            self.attachToSelf = attachToSelf
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.paymentMethod = paymentMethod
            self.startingAfter = startingAfter
        }
    }

    public typealias Response = Stripe.Page<Stripe.Setup.Intent>
}

// GET /v1/setup_intents/{intent}
extension Stripe.Setup.Intent.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// The client secret of the SetupIntent.
        public var clientSecret: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            clientSecret: String? = nil,
            expand: [String]? = nil
        ) {
            self.clientSecret = clientSecret
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Setup.Intent
}

// POST /v1/setup_intents/{intent}
extension Stripe.Setup.Intent.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// The list of payment method types to allow for this SetupIntent.
        public var allowedPaymentMethodTypes: Stripe.Clearable<[AllowedPaymentMethodTypes]>?
        /// If present, the SetupIntent's payment method will be attached to the in-context Stripe Account.
        public var attachToSelf: Bool?
        /// ID of the Customer this SetupIntent belongs to, if one exists.
        public var customer: String?
        /// ID of the Account this SetupIntent belongs to, if one exists.
        public var customerAccount: String?
        /// An arbitrary string attached to the object.
        public var description: String?
        /// The list of payment method types to exclude from use with this SetupIntent.
        public var excludedPaymentMethodTypes: Stripe.Clearable<[ExcludedPaymentMethodTypes]>?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Indicates the directions of money movement for which this payment method is intended to be used.
        public var flowDirections: [FlowDirections]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// The ID of a PaymentMethod to attach to this SetupIntent.
        public var paymentMethod: String?
        /// The ID of the payment method configuration to use with this SetupIntent.
        public var paymentMethodConfiguration: String?
        /// When included, this hash creates a PaymentMethod that is set as the `payment_method` value in the SetupIntent.
        public var paymentMethodData: PaymentMethodData?
        /// Payment method-specific configuration for this SetupIntent.
        public var paymentMethodOptions: PaymentMethodOptions?

        public init(
            allowedPaymentMethodTypes: Stripe.Clearable<[AllowedPaymentMethodTypes]>? = nil,
            attachToSelf: Bool? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            excludedPaymentMethodTypes: Stripe.Clearable<[ExcludedPaymentMethodTypes]>? = nil,
            expand: [String]? = nil,
            flowDirections: [FlowDirections]? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            paymentMethod: String? = nil,
            paymentMethodConfiguration: String? = nil,
            paymentMethodData: PaymentMethodData? = nil,
            paymentMethodOptions: PaymentMethodOptions? = nil
        ) {
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.attachToSelf = attachToSelf
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.flowDirections = flowDirections
            self.metadata = metadata
            self.paymentMethod = paymentMethod
            self.paymentMethodConfiguration = paymentMethodConfiguration
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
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
            case bokuPromptpay = "boku_promptpay"
            case boleto
            case capchasePay = "capchase_pay"
            case card
            case cardPresent = "card_present"
            case cashapp
            case checkScan = "check_scan"
            case clickToPay = "click_to_pay"
            case crypto
            case customerBalance = "customer_balance"
            case demoPay = "demo_pay"
            case duitnow
            case dummyAuthPush = "dummy_auth_push"
            case dummyPassthroughCard = "dummy_passthrough_card"
            case edenred
            case eps
            case fpx
            case gcash
            case getbalance
            case giftCard = "gift_card"
            case giropay
            case gopay
            case grabpay
            case idBankTransfer = "id_bank_transfer"
            case ideal
            case interacPresent = "interac_present"
            case kakaoPay = "kakao_pay"
            case klarna
            case knet
            case konbini
            case krCard = "kr_card"
            case krMarket = "kr_market"
            case kriya
            case link
            case mbWay = "mb_way"
            case mobilepay
            case momo
            case mondu
            case multibanco
            case naverPay = "naver_pay"
            case netbanking
            case ngBank = "ng_bank"
            case ngBankTransfer = "ng_bank_transfer"
            case ngCard = "ng_card"
            case ngMarket = "ng_market"
            case ngUssd = "ng_ussd"
            case ngWallet = "ng_wallet"
            case nzBankAccount = "nz_bank_account"
            case octopus
            case oxxo
            case p24
            case paperCheck = "paper_check"
            case payByBank = "pay_by_bank"
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case qris
            case rechnung
            case revolutPay = "revolut_pay"
            case samsungPay = "samsung_pay"
            case satispay
            case scalapay
            case sepaDebit = "sepa_debit"
            case sequra
            case shopPay = "shop_pay"
            case shopeepay
            case sofort
            case southKoreaMarket = "south_korea_market"
            case stripeBalance = "stripe_balance"
            case sunbit
            case swish
            case tamara
            case testPay = "test_pay"
            case touchNGo = "touch_n_go"
            case truemoney
            case twint
            case upi
            case usBankAccount = "us_bank_account"
            case usCashVoucher = "us_cash_voucher"
            case vipps
            case wechatPay = "wechat_pay"
            case wero
            case zip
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

        public enum FlowDirections: String, Codable, Hashable, Sendable {
            case inbound
            case outbound
        }

        /// When included, this hash creates a PaymentMethod that is set as the `payment_method` value in the SetupIntent.
        public struct PaymentMethodData: Codable, Hashable, Sendable {
            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public var acssDebit: AcssDebit?
            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public var affirm: Affirm?
            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public var afterpayClearpay: AfterpayClearpay?
            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public var alipay: Alipay?
            /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
            public var allowRedisplay: AllowRedisplay?
            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public var alma: Alma?
            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public var amazonPay: AmazonPay?
            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public var auBecsDebit: AuBecsDebit?
            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public var bacsDebit: BacsDebit?
            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public var bancontact: Bancontact?
            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public var billie: Billie?
            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public var billingDetails: BillingDetails?
            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public var bizum: Bizum?
            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public var blik: Blik?
            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public var boleto: Boleto?
            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public var cashapp: Cashapp?
            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public var crypto: Crypto?
            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public var customerBalance: CustomerBalance?
            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public var eps: Eps?
            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public var fpx: Fpx?
            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public var giropay: Giropay?
            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public var grabpay: Grabpay?
            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public var ideal: Ideal?
            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public var interacPresent: InteracPresent?
            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public var kakaoPay: KakaoPay?
            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public var klarna: Klarna?
            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public var konbini: Konbini?
            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public var krCard: KrCard?
            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public var link: Link?
            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public var mbWay: MbWay?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: [String: String]?
            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public var mobilepay: Mobilepay?
            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public var multibanco: Multibanco?
            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public var naverPay: NaverPay?
            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public var nzBankAccount: NzBankAccount?
            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public var oxxo: Oxxo?
            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public var p24: P24?
            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public var payByBank: PayByBank?
            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public var payco: Payco?
            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public var paynow: Paynow?
            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public var paypal: Paypal?
            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public var paypay: Paypay?
            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public var payto: Payto?
            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public var pix: Pix?
            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public var promptpay: Promptpay?
            /// Options to configure Radar.
            public var radarOptions: RadarOptions?
            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public var revolutPay: RevolutPay?
            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public var samsungPay: SamsungPay?
            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public var satispay: Satispay?
            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public var scalapay: Scalapay?
            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public var sepaDebit: SepaDebit?
            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public var sequra: Sequra?
            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public var sofort: Sofort?
            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public var sunbit: Sunbit?
            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public var swish: Swish?
            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public var twint: Twint?
            /// The type of the PaymentMethod.
            public var `type`: Type
            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
            public var upi: Upi?
            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public var usBankAccount: UsBankAccount?
            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public var wechatPay: WechatPay?
            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public var zip: Zip?

            public init(
                acssDebit: AcssDebit? = nil,
                affirm: Affirm? = nil,
                afterpayClearpay: AfterpayClearpay? = nil,
                alipay: Alipay? = nil,
                allowRedisplay: AllowRedisplay? = nil,
                alma: Alma? = nil,
                amazonPay: AmazonPay? = nil,
                auBecsDebit: AuBecsDebit? = nil,
                bacsDebit: BacsDebit? = nil,
                bancontact: Bancontact? = nil,
                billie: Billie? = nil,
                billingDetails: BillingDetails? = nil,
                bizum: Bizum? = nil,
                blik: Blik? = nil,
                boleto: Boleto? = nil,
                cashapp: Cashapp? = nil,
                crypto: Crypto? = nil,
                customerBalance: CustomerBalance? = nil,
                eps: Eps? = nil,
                fpx: Fpx? = nil,
                giropay: Giropay? = nil,
                grabpay: Grabpay? = nil,
                ideal: Ideal? = nil,
                interacPresent: InteracPresent? = nil,
                kakaoPay: KakaoPay? = nil,
                klarna: Klarna? = nil,
                konbini: Konbini? = nil,
                krCard: KrCard? = nil,
                link: Link? = nil,
                mbWay: MbWay? = nil,
                metadata: [String: String]? = nil,
                mobilepay: Mobilepay? = nil,
                multibanco: Multibanco? = nil,
                naverPay: NaverPay? = nil,
                nzBankAccount: NzBankAccount? = nil,
                oxxo: Oxxo? = nil,
                p24: P24? = nil,
                payByBank: PayByBank? = nil,
                payco: Payco? = nil,
                paynow: Paynow? = nil,
                paypal: Paypal? = nil,
                paypay: Paypay? = nil,
                payto: Payto? = nil,
                pix: Pix? = nil,
                promptpay: Promptpay? = nil,
                radarOptions: RadarOptions? = nil,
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
                `type`: Type,
                upi: Upi? = nil,
                usBankAccount: UsBankAccount? = nil,
                wechatPay: WechatPay? = nil,
                zip: Zip? = nil
            ) {
                self.acssDebit = acssDebit
                self.affirm = affirm
                self.afterpayClearpay = afterpayClearpay
                self.alipay = alipay
                self.allowRedisplay = allowRedisplay
                self.alma = alma
                self.amazonPay = amazonPay
                self.auBecsDebit = auBecsDebit
                self.bacsDebit = bacsDebit
                self.bancontact = bancontact
                self.billie = billie
                self.billingDetails = billingDetails
                self.bizum = bizum
                self.blik = blik
                self.boleto = boleto
                self.cashapp = cashapp
                self.crypto = crypto
                self.customerBalance = customerBalance
                self.eps = eps
                self.fpx = fpx
                self.giropay = giropay
                self.grabpay = grabpay
                self.ideal = ideal
                self.interacPresent = interacPresent
                self.kakaoPay = kakaoPay
                self.klarna = klarna
                self.konbini = konbini
                self.krCard = krCard
                self.link = link
                self.mbWay = mbWay
                self.metadata = metadata
                self.mobilepay = mobilepay
                self.multibanco = multibanco
                self.naverPay = naverPay
                self.nzBankAccount = nzBankAccount
                self.oxxo = oxxo
                self.p24 = p24
                self.payByBank = payByBank
                self.payco = payco
                self.paynow = paynow
                self.paypal = paypal
                self.paypay = paypay
                self.payto = payto
                self.pix = pix
                self.promptpay = promptpay
                self.radarOptions = radarOptions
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
                self.`type` = `type`
                self.upi = upi
                self.usBankAccount = usBankAccount
                self.wechatPay = wechatPay
                self.zip = zip
            }

            public enum AllowRedisplay: String, Codable, Hashable, Sendable {
                case always
                case limited
                case unspecified
            }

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

            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Customer's bank account number.
                public var accountNumber: String
                /// Institution number of the customer's bank.
                public var institutionNumber: String
                /// Transit number of the customer's bank.
                public var transitNumber: String

                public init(
                    accountNumber: String,
                    institutionNumber: String,
                    transitNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.institutionNumber = institutionNumber
                    self.transitNumber = transitNumber
                }
            }

            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public struct Affirm: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public struct AfterpayClearpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public struct Alipay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public struct Alma: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public struct AmazonPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public struct AuBecsDebit: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String

                public init(
                    accountNumber: String,
                    bsbNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                }
            }

            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Account number of the bank account that the funds will be debited from.
                public var accountNumber: String?
                /// Sort code of the bank account.
                public var sortCode: String?

                public init(
                    accountNumber: String? = nil,
                    sortCode: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.sortCode = sortCode
                }
            }

            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public struct Bancontact: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public struct Billie: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public struct BillingDetails: Codable, Hashable, Sendable {
                /// Billing address.
                public var address: Stripe.Clearable<Address>?
                /// Email address.
                public var email: String?
                /// Full name.
                public var name: String?
                /// Billing phone number (including extension).
                public var phone: String?
                /// Taxpayer identification number.
                public var taxId: String?

                public init(
                    address: Stripe.Clearable<Address>? = nil,
                    email: String? = nil,
                    name: String? = nil,
                    phone: String? = nil,
                    taxId: String? = nil
                ) {
                    self.address = address
                    self.email = email
                    self.name = name
                    self.phone = phone
                    self.taxId = taxId
                }

                public struct Address: Codable, Hashable, Sendable {
                    /// City, district, suburb, town, or village.
                    public var city: String?
                    /// Two-letter country code (ISO 3166-1 alpha-2).
                    public var country: String?
                    /// Address line 1, such as the street, PO Box, or company name.
                    public var line1: String?
                    /// Address line 2, such as the apartment, suite, unit, or building.
                    public var line2: String?
                    /// ZIP or postal code.
                    public var postalCode: String?
                    /// State, county, province, or region (ISO 3166-2).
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

            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public struct Blik: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public struct Boleto: Codable, Hashable, Sendable {
                /// The tax ID of the customer (CPF for individual consumers or CNPJ for businesses consumers).
                public var taxId: String

                public init(
                    taxId: String
                ) {
                    self.taxId = taxId
                }
            }

            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public struct Cashapp: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public struct Crypto: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public struct CustomerBalance: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public struct Eps: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case arzteUndApothekerBank = "arzte_und_apotheker_bank"
                    case austrianAnadiBankAg = "austrian_anadi_bank_ag"
                    case bankAustria = "bank_austria"
                    case bankhausCarlSpangler = "bankhaus_carl_spangler"
                    case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
                    case bawagPskAg = "bawag_psk_ag"
                    case bksBankAg = "bks_bank_ag"
                    case brullKallmusBankAg = "brull_kallmus_bank_ag"
                    case btvVierLanderBank = "btv_vier_lander_bank"
                    case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
                    case deutscheBankAg = "deutsche_bank_ag"
                    case dolomitenbank
                    case easybankAg = "easybank_ag"
                    case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
                    case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
                    case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
                    case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
                    case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
                    case hypoTirolBankAg = "hypo_tirol_bank_ag"
                    case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
                    case marchfelderBank = "marchfelder_bank"
                    case oberbankAg = "oberbank_ag"
                    case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
                    case schoellerbankAg = "schoellerbank_ag"
                    case spardaBankWien = "sparda_bank_wien"
                    case volksbankGruppe = "volksbank_gruppe"
                    case volkskreditbankAg = "volkskreditbank_ag"
                    case vrBankBraunau = "vr_bank_braunau"
                }
            }

            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public struct Fpx: Codable, Hashable, Sendable {
                /// Account holder type for FPX transaction.
                public var accountHolderType: AccountHolderType?
                /// The customer's bank.
                public var bank: Bank

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    bank: Bank
                ) {
                    self.accountHolderType = accountHolderType
                    self.bank = bank
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case affinBank = "affin_bank"
                    case agrobank
                    case allianceBank = "alliance_bank"
                    case ambank
                    case bankIslam = "bank_islam"
                    case bankMuamalat = "bank_muamalat"
                    case bankOfChina = "bank_of_china"
                    case bankRakyat = "bank_rakyat"
                    case bnpParibas = "bnp_paribas"
                    case bsn
                    case cimb
                    case citibank
                    case deutscheBank = "deutsche_bank"
                    case hongLeongBank = "hong_leong_bank"
                    case hsbc
                    case kfh
                    case maybank2e
                    case maybank2u
                    case mbsbBank = "mbsb_bank"
                    case ocbc
                    case pbEnterprise = "pb_enterprise"
                    case publicBank = "public_bank"
                    case rhb
                    case standardChartered = "standard_chartered"
                    case uob
                }
            }

            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public struct Giropay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public struct Grabpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public struct Ideal: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case abnAmro = "abn_amro"
                    case adyen
                    case asnBank = "asn_bank"
                    case bunq
                    case buut
                    case finom
                    case handelsbanken
                    case ing
                    case knab
                    case mollie
                    case moneyou
                    case n26
                    case nn
                    case rabobank
                    case regiobank
                    case revolut
                    case snsBank = "sns_bank"
                    case triodosBank = "triodos_bank"
                    case vanLanschot = "van_lanschot"
                    case yoursafe
                }
            }

            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public struct InteracPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public struct KakaoPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public struct Klarna: Codable, Hashable, Sendable {
                /// Customer's date of birth.
                public var dob: Dob?

                public init(
                    dob: Dob? = nil
                ) {
                    self.dob = dob
                }

                /// Customer's date of birth.
                public struct Dob: Codable, Hashable, Sendable {
                    /// The day of birth, between 1 and 31.
                    public var day: Int
                    /// The month of birth, between 1 and 12.
                    public var month: Int
                    /// The four-digit year of birth.
                    public var year: Int

                    public init(
                        day: Int,
                        month: Int,
                        year: Int
                    ) {
                        self.day = day
                        self.month = month
                        self.year = year
                    }
                }
            }

            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public struct Konbini: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public struct KrCard: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public struct Link: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public struct MbWay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public struct Mobilepay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public struct Multibanco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public struct NaverPay: Codable, Hashable, Sendable {
                /// Whether to use Naver Pay points or a card to fund this transaction.
                public var funding: Funding?

                public init(
                    funding: Funding? = nil
                ) {
                    self.funding = funding
                }

                public enum Funding: String, Codable, Hashable, Sendable {
                    case card
                    case points
                }
            }

            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public struct NzBankAccount: Codable, Hashable, Sendable {
                /// The name on the bank account.
                public var accountHolderName: String?
                /// The account number for the bank account.
                public var accountNumber: String
                /// The numeric code for the bank account's bank.
                public var bankCode: String
                /// The numeric code for the bank account's bank branch.
                public var branchCode: String
                public var reference: String?
                /// The suffix of the bank account number.
                public var suffix: String

                public init(
                    accountHolderName: String? = nil,
                    accountNumber: String,
                    bankCode: String,
                    branchCode: String,
                    reference: String? = nil,
                    suffix: String
                ) {
                    self.accountHolderName = accountHolderName
                    self.accountNumber = accountNumber
                    self.bankCode = bankCode
                    self.branchCode = branchCode
                    self.reference = reference
                    self.suffix = suffix
                }
            }

            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public struct Oxxo: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public struct P24: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case aliorBank = "alior_bank"
                    case bankMillennium = "bank_millennium"
                    case bankNowyBfgSa = "bank_nowy_bfg_sa"
                    case bankPekaoSa = "bank_pekao_sa"
                    case bankiSpbdzielcze = "banki_spbdzielcze"
                    case blik
                    case bnpParibas = "bnp_paribas"
                    case boz
                    case citiHandlowy = "citi_handlowy"
                    case creditAgricole = "credit_agricole"
                    case envelobank
                    case etransferPocztowy24 = "etransfer_pocztowy24"
                    case getinBank = "getin_bank"
                    case ideabank
                    case ing
                    case inteligo
                    case mbankMtransfer = "mbank_mtransfer"
                    case nestPrzelew = "nest_przelew"
                    case noblePay = "noble_pay"
                    case pbacZIpko = "pbac_z_ipko"
                    case plusBank = "plus_bank"
                    case santanderPrzelew24 = "santander_przelew24"
                    case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
                    case toyotaBank = "toyota_bank"
                    case velobank
                    case volkswagenBank = "volkswagen_bank"
                }
            }

            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public struct PayByBank: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public struct Payco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public struct Paynow: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public struct Paypal: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public struct Paypay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public struct Payto: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String?
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String?
                /// The PayID alias for the bank account.
                public var payId: String?

                public init(
                    accountNumber: String? = nil,
                    bsbNumber: String? = nil,
                    payId: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                    self.payId = payId
                }
            }

            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public struct Pix: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public struct Promptpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Options to configure Radar.
            public struct RadarOptions: Codable, Hashable, Sendable {
                /// A Radar Session is a snapshot of the browser metadata and device details that help Radar make more accurate.
                public var session: String?

                public init(
                    session: String? = nil
                ) {
                    self.session = session
                }
            }

            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public struct RevolutPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public struct SamsungPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public struct Satispay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public struct Scalapay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public struct SepaDebit: Codable, Hashable, Sendable {
                /// IBAN of the bank account.
                public var iban: String

                public init(
                    iban: String
                ) {
                    self.iban = iban
                }
            }

            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public struct Sequra: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public struct Sofort: Codable, Hashable, Sendable {
                /// Two-letter ISO code representing the country the bank account is located in.
                public var country: Country

                public init(
                    country: Country
                ) {
                    self.country = country
                }

                public enum Country: String, Codable, Hashable, Sendable {
                    case AT
                    case BE
                    case DE
                    case ES
                    case IT
                    case NL
                }
            }

            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public struct Sunbit: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public struct Swish: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public struct Twint: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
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

            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Account holder type: individual or company.
                public var accountHolderType: AccountHolderType?
                /// Account number of the bank account.
                public var accountNumber: String?
                /// Account type: checkings or savings.
                public var accountType: AccountType?
                /// The ID of a Financial Connections Account to use as a payment method.
                public var financialConnectionsAccount: String?
                /// Routing number of the bank account.
                public var routingNumber: String?

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    accountNumber: String? = nil,
                    accountType: AccountType? = nil,
                    financialConnectionsAccount: String? = nil,
                    routingNumber: String? = nil
                ) {
                    self.accountHolderType = accountHolderType
                    self.accountNumber = accountNumber
                    self.accountType = accountType
                    self.financialConnectionsAccount = financialConnectionsAccount
                    self.routingNumber = routingNumber
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum AccountType: String, Codable, Hashable, Sendable {
                    case checking
                    case savings
                }
            }

            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public struct WechatPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public struct Zip: Codable, Hashable, Sendable {
                public init() {}
            }
        }

        /// Payment method-specific configuration for this SetupIntent.
        public struct PaymentMethodOptions: Codable, Hashable, Sendable {
            /// If this is a `acss_debit` SetupIntent, this sub-hash contains details about the ACSS Debit payment method options.
            public var acssDebit: AcssDebit?
            /// If this is a `amazon_pay` SetupIntent, this sub-hash contains details about the AmazonPay payment method options.
            public var amazonPay: AmazonPay?
            /// If this is a `bacs_debit` SetupIntent, this sub-hash contains details about the Bacs Debit payment method options.
            public var bacsDebit: BacsDebit?
            /// If this is a `bizum` SetupIntent, this sub-hash contains details about the Bizum payment method options.
            public var bizum: Bizum?
            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public var blik: Blik?
            /// Configuration for any card setup attempted on this SetupIntent.
            public var card: Card?
            /// If this is a `card_present` PaymentMethod, this sub-hash contains details about the card-present payment method.
            public var cardPresent: CardPresent?
            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method options.
            public var klarna: Klarna?
            /// If this is a `link` PaymentMethod, this sub-hash contains details about the Link payment method options (Link is also.
            public var link: Link?
            /// If this is a `paypal` PaymentMethod, this sub-hash contains details about the PayPal payment method options.
            public var paypal: Paypal?
            /// If this is a `payto` SetupIntent, this sub-hash contains details about the PayTo payment method options.
            public var payto: Payto?
            /// If this is a `pix` SetupIntent, this sub-hash contains details about the Pix payment method options.
            public var pix: Pix?
            /// If this is a `sepa_debit` SetupIntent, this sub-hash contains details about the SEPA Debit payment method options.
            public var sepaDebit: SepaDebit?
            /// If this is a `upi` SetupIntent, this sub-hash contains details about the UPI payment method options.
            public var upi: Upi?
            /// If this is a `us_bank_account` SetupIntent, this sub-hash contains details about the US bank account payment method.
            public var usBankAccount: UsBankAccount?

            public init(
                acssDebit: AcssDebit? = nil,
                amazonPay: AmazonPay? = nil,
                bacsDebit: BacsDebit? = nil,
                bizum: Bizum? = nil,
                blik: Blik? = nil,
                card: Card? = nil,
                cardPresent: CardPresent? = nil,
                klarna: Klarna? = nil,
                link: Link? = nil,
                paypal: Paypal? = nil,
                payto: Payto? = nil,
                pix: Pix? = nil,
                sepaDebit: SepaDebit? = nil,
                upi: Upi? = nil,
                usBankAccount: UsBankAccount? = nil
            ) {
                self.acssDebit = acssDebit
                self.amazonPay = amazonPay
                self.bacsDebit = bacsDebit
                self.bizum = bizum
                self.blik = blik
                self.card = card
                self.cardPresent = cardPresent
                self.klarna = klarna
                self.link = link
                self.paypal = paypal
                self.payto = payto
                self.pix = pix
                self.sepaDebit = sepaDebit
                self.upi = upi
                self.usBankAccount = usBankAccount
            }

            /// If this is a `acss_debit` SetupIntent, this sub-hash contains details about the ACSS Debit payment method options.
            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Currency?
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    currency: Currency? = nil,
                    mandateOptions: MandateOptions? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.currency = currency
                    self.mandateOptions = mandateOptions
                    self.verificationMethod = verificationMethod
                }

                public enum Currency: String, Codable, Hashable, Sendable {
                    case cad
                    case usd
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

            /// If this is a `amazon_pay` SetupIntent, this sub-hash contains details about the AmazonPay payment method options.
            public struct AmazonPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `bacs_debit` SetupIntent, this sub-hash contains details about the Bacs Debit payment method options.
            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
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

            /// If this is a `bizum` SetupIntent, this sub-hash contains details about the Bizum payment method options.
            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public struct Blik: Codable, Hashable, Sendable {
                /// The 6-digit BLIK code that a customer has generated using their banking application.
                public var code: String?
                /// Details of the BLIK mandate.
                public var mandateOptions: MandateOptions?

                public init(
                    code: String? = nil,
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.code = code
                    self.mandateOptions = mandateOptions
                }

                /// Details of the BLIK mandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Expiry date of the mandate.
                    public var expiresAt: Date?

                    public init(
                        expiresAt: Date? = nil
                    ) {
                        self.expiresAt = expiresAt
                    }
                }
            }

            /// Configuration for any card setup attempted on this SetupIntent.
            public struct Card: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate for cards issued in India.
                public var mandateOptions: MandateOptions?
                /// When specified, this parameter signals that a card has been collected as MOTO (Mail Order Telephone Order) and thus.
                public var moto: Bool?
                /// Selected network to process this SetupIntent on.
                public var network: Network?
                /// We strongly recommend that you rely on our SCA Engine to automatically prompt your customers for authentication based.
                public var requestThreeDSecure: RequestThreeDSecure?
                /// Set to indicate the future transaction type usage for the card being set up.
                public var setupCredentialUsage: SetupCredentialUsage?
                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public var threeDSecure: ThreeDSecure?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    moto: Bool? = nil,
                    network: Network? = nil,
                    requestThreeDSecure: RequestThreeDSecure? = nil,
                    setupCredentialUsage: SetupCredentialUsage? = nil,
                    threeDSecure: ThreeDSecure? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.moto = moto
                    self.network = network
                    self.requestThreeDSecure = requestThreeDSecure
                    self.setupCredentialUsage = setupCredentialUsage
                    self.threeDSecure = threeDSecure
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

                public enum SetupCredentialUsage: String, Codable, Hashable, Sendable {
                    case installment
                    case recurring
                    case unscheduled
                }

                /// Configuration options for setting up an eMandate for cards issued in India.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments, specified in the presentment currency.
                    public var amount: Int
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType
                    /// Currency in which future payments will be charged.
                    public var currency: Stripe.Currency
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?
                    /// Specifies payment frequency.
                    public var interval: Interval
                    /// The number of intervals between payments.
                    public var intervalCount: Int?
                    /// Unique identifier for the mandate or subscription.
                    public var reference: String
                    /// Start date of the mandate or subscription.
                    public var startDate: Date
                    /// Specifies the type of mandates supported.
                    public var supportedTypes: [String]?

                    public init(
                        amount: Int,
                        amountType: AmountType,
                        currency: Stripe.Currency,
                        description: String? = nil,
                        endDate: Date? = nil,
                        interval: Interval,
                        intervalCount: Int? = nil,
                        reference: String,
                        startDate: Date,
                        supportedTypes: [String]? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.currency = currency
                        self.description = description
                        self.endDate = endDate
                        self.interval = interval
                        self.intervalCount = intervalCount
                        self.reference = reference
                        self.startDate = startDate
                        self.supportedTypes = supportedTypes
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case sporadic
                        case week
                        case year
                    }
                }

                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public struct ThreeDSecure: Codable, Hashable, Sendable {
                    /// The `transStatus` returned from the card Issuer’s ACS in the ARes.
                    public var aresTransStatus: AresTransStatus?
                    /// The cryptogram, also known as the "authentication value" (AAV, CAVV or AEVV).
                    public var cryptogram: String?
                    /// The Electronic Commerce Indicator (ECI) is returned by your 3D Secure provider and indicates what degree of.
                    public var electronicCommerceIndicator: ElectronicCommerceIndicator?
                    /// Network specific 3DS fields.
                    public var networkOptions: NetworkOptions?
                    /// The challenge indicator (`threeDSRequestorChallengeInd`) which was requested in the AReq sent to the card Issuer's.
                    public var requestorChallengeIndicator: String?
                    /// For 3D Secure 1, the XID.
                    public var transactionId: String?
                    /// The version of 3D Secure that was performed.
                    public var version: Version?

                    public init(
                        aresTransStatus: AresTransStatus? = nil,
                        cryptogram: String? = nil,
                        electronicCommerceIndicator: ElectronicCommerceIndicator? = nil,
                        networkOptions: NetworkOptions? = nil,
                        requestorChallengeIndicator: String? = nil,
                        transactionId: String? = nil,
                        version: Version? = nil
                    ) {
                        self.aresTransStatus = aresTransStatus
                        self.cryptogram = cryptogram
                        self.electronicCommerceIndicator = electronicCommerceIndicator
                        self.networkOptions = networkOptions
                        self.requestorChallengeIndicator = requestorChallengeIndicator
                        self.transactionId = transactionId
                        self.version = version
                    }

                    public enum AresTransStatus: String, Codable, Hashable, Sendable {
                        case A
                        case C
                        case I
                        case N
                        case R
                        case U
                        case Y
                    }

                    public enum ElectronicCommerceIndicator: String, Codable, Hashable, Sendable {
                        case value01 = "01"
                        case value02 = "02"
                        case value05 = "05"
                        case value06 = "06"
                        case value07 = "07"
                    }

                    public enum Version: String, Codable, Hashable, Sendable {
                        case value1_0_2 = "1.0.2"
                        case value2_1_0 = "2.1.0"
                        case value2_2_0 = "2.2.0"
                        case value2_3_0 = "2.3.0"
                        case value2_3_1 = "2.3.1"
                    }

                    /// Network specific 3DS fields.
                    public struct NetworkOptions: Codable, Hashable, Sendable {
                        /// Cartes Bancaires-specific 3DS fields.
                        public var cartesBancaires: CartesBancaires?

                        public init(
                            cartesBancaires: CartesBancaires? = nil
                        ) {
                            self.cartesBancaires = cartesBancaires
                        }

                        /// Cartes Bancaires-specific 3DS fields.
                        public struct CartesBancaires: Codable, Hashable, Sendable {
                            /// The cryptogram calculation algorithm used by the card Issuer's ACS to calculate the Authentication cryptogram.
                            public var cbAvalgo: CbAvalgo
                            /// The exemption indicator returned from Cartes Bancaires in the ARes.
                            public var cbExemption: String?
                            /// The risk score returned from Cartes Bancaires in the ARes.
                            public var cbScore: Int?

                            public init(
                                cbAvalgo: CbAvalgo,
                                cbExemption: String? = nil,
                                cbScore: Int? = nil
                            ) {
                                self.cbAvalgo = cbAvalgo
                                self.cbExemption = cbExemption
                                self.cbScore = cbScore
                            }

                            public enum CbAvalgo: String, Codable, Hashable, Sendable {
                                case value0 = "0"
                                case value1 = "1"
                                case value2 = "2"
                                case value3 = "3"
                                case value4 = "4"
                                case A
                            }
                        }
                    }
                }
            }

            /// If this is a `card_present` PaymentMethod, this sub-hash contains details about the card-present payment method.
            public struct CardPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method options.
            public struct Klarna: Codable, Hashable, Sendable {
                /// The currency of the SetupIntent.
                public var currency: Stripe.Currency?
                /// On-demand details if setting up a payment method for on-demand payments.
                public var onDemand: OnDemand?
                /// Preferred language of the Klarna authorization page that the customer is redirected to.
                public var preferredLocale: PreferredLocale?
                /// Subscription details if setting up or charging a subscription.
                public var subscriptions: Stripe.Clearable<[Subscriptions]>?

                public init(
                    currency: Stripe.Currency? = nil,
                    onDemand: OnDemand? = nil,
                    preferredLocale: PreferredLocale? = nil,
                    subscriptions: Stripe.Clearable<[Subscriptions]>? = nil
                ) {
                    self.currency = currency
                    self.onDemand = onDemand
                    self.preferredLocale = preferredLocale
                    self.subscriptions = subscriptions
                }

                public enum PreferredLocale: String, Codable, Hashable, Sendable {
                    case csCZ = "cs-CZ"
                    case daDK = "da-DK"
                    case deAT = "de-AT"
                    case deCH = "de-CH"
                    case deDE = "de-DE"
                    case elGR = "el-GR"
                    case enAT = "en-AT"
                    case enAU = "en-AU"
                    case enBE = "en-BE"
                    case enCA = "en-CA"
                    case enCH = "en-CH"
                    case enCZ = "en-CZ"
                    case enDE = "en-DE"
                    case enDK = "en-DK"
                    case enES = "en-ES"
                    case enFI = "en-FI"
                    case enFR = "en-FR"
                    case enGB = "en-GB"
                    case enGR = "en-GR"
                    case enIE = "en-IE"
                    case enIT = "en-IT"
                    case enNL = "en-NL"
                    case enNO = "en-NO"
                    case enNZ = "en-NZ"
                    case enPL = "en-PL"
                    case enPT = "en-PT"
                    case enRO = "en-RO"
                    case enSE = "en-SE"
                    case enUS = "en-US"
                    case esES = "es-ES"
                    case esUS = "es-US"
                    case fiFI = "fi-FI"
                    case frBE = "fr-BE"
                    case frCA = "fr-CA"
                    case frCH = "fr-CH"
                    case frFR = "fr-FR"
                    case itCH = "it-CH"
                    case itIT = "it-IT"
                    case nbNO = "nb-NO"
                    case nlBE = "nl-BE"
                    case nlNL = "nl-NL"
                    case plPL = "pl-PL"
                    case ptPT = "pt-PT"
                    case roRO = "ro-RO"
                    case svFI = "sv-FI"
                    case svSE = "sv-SE"
                }

                /// On-demand details if setting up a payment method for on-demand payments.
                public struct OnDemand: Codable, Hashable, Sendable {
                    /// Your average amount value.
                    public var averageAmount: Int?
                    /// The maximum value you may charge a customer per purchase.
                    public var maximumAmount: Int?
                    /// The lowest or minimum value you may charge a customer per purchase.
                    public var minimumAmount: Int?
                    /// Interval at which the customer is making purchases.
                    public var purchaseInterval: PurchaseInterval?
                    /// The number of `purchase_interval` between charges.
                    public var purchaseIntervalCount: Int?

                    public init(
                        averageAmount: Int? = nil,
                        maximumAmount: Int? = nil,
                        minimumAmount: Int? = nil,
                        purchaseInterval: PurchaseInterval? = nil,
                        purchaseIntervalCount: Int? = nil
                    ) {
                        self.averageAmount = averageAmount
                        self.maximumAmount = maximumAmount
                        self.minimumAmount = minimumAmount
                        self.purchaseInterval = purchaseInterval
                        self.purchaseIntervalCount = purchaseIntervalCount
                    }

                    public enum PurchaseInterval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case week
                        case year
                    }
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

            /// If this is a `link` PaymentMethod, this sub-hash contains details about the Link payment method options (Link is also.
            public struct Link: Codable, Hashable, Sendable {
                /// [Deprecated] This is a legacy parameter that no longer has any function.
                public var persistentToken: String?

                public init(
                    persistentToken: String? = nil
                ) {
                    self.persistentToken = persistentToken
                }
            }

            /// If this is a `paypal` PaymentMethod, this sub-hash contains details about the PayPal payment method options.
            public struct Paypal: Codable, Hashable, Sendable {
                /// The PayPal Billing Agreement ID (BAID).
                public var billingAgreementId: String?

                public init(
                    billingAgreementId: String? = nil
                ) {
                    self.billingAgreementId = billingAgreementId
                }
            }

            /// If this is a `payto` SetupIntent, this sub-hash contains details about the PayTo payment method options.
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

            /// If this is a `pix` SetupIntent, this sub-hash contains details about the Pix payment method options.
            public struct Pix: Codable, Hashable, Sendable {
                /// Additional fields for mandate creation.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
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

            /// If this is a `sepa_debit` SetupIntent, this sub-hash contains details about the SEPA Debit payment method options.
            public struct SepaDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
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

            /// If this is a `upi` SetupIntent, this sub-hash contains details about the UPI payment method options.
            public struct Upi: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate.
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

            /// If this is a `us_bank_account` SetupIntent, this sub-hash contains details about the US bank account payment method.
            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Additional fields for Financial Connections Session creation.
                public var financialConnections: FinancialConnections?
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Additional fields for network related functions.
                public var networks: Networks?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    financialConnections: FinancialConnections? = nil,
                    mandateOptions: MandateOptions? = nil,
                    networks: Networks? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.financialConnections = financialConnections
                    self.mandateOptions = mandateOptions
                    self.networks = networks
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

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// The method used to collect offline mandate customer acceptance.
                    public var collectionMethod: CollectionMethod?

                    public init(
                        collectionMethod: CollectionMethod? = nil
                    ) {
                        self.collectionMethod = collectionMethod
                    }

                    public enum CollectionMethod: String, Codable, Hashable, Sendable {
                        case value = ""
                        case paper
                    }
                }

                /// Additional fields for network related functions.
                public struct Networks: Codable, Hashable, Sendable {
                    /// Triggers validations to run across the selected networks.
                    public var requested: [Requested]?

                    public init(
                        requested: [Requested]? = nil
                    ) {
                        self.requested = requested
                    }

                    public enum Requested: String, Codable, Hashable, Sendable {
                        case ach
                        case usDomesticWire = "us_domestic_wire"
                    }
                }
            }
        }
    }

    public typealias Response = Stripe.Setup.Intent
}

// POST /v1/setup_intents/{intent}/verify_microdeposits
extension Stripe.Setup.Intent.VerifyMicrodeposits {
    public struct Request: Codable, Hashable, Sendable {
        /// Two positive integers, in *cents*, equal to the values of the microdeposits sent to the bank account.
        public var amounts: [Int]?
        /// A six-character code starting with SM present in the microdeposit sent to the bank account.
        public var descriptorCode: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            amounts: [Int]? = nil,
            descriptorCode: String? = nil,
            expand: [String]? = nil
        ) {
            self.amounts = amounts
            self.descriptorCode = descriptorCode
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Setup.Intent
}
