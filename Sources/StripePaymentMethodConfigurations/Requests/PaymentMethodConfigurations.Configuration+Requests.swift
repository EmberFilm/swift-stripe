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
import StripeModels

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.PaymentMethodConfigurations.Configuration {
    public enum Create {}
    public enum List {}
    public enum Retrieve {}
    public enum Update {}
}

// POST /v1/payment_method_configurations
extension Stripe.PaymentMethodConfigurations.Configuration.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// Canadian pre-authorized debit payments, check this page for more details like country availability.
        public var acssDebit: AcssDebit?
        /// Affirm gives your customers a way to split purchases over a series of payments.
        public var affirm: Affirm?
        /// Afterpay gives your customers a way to pay for purchases in installments, check this page for more details like.
        public var afterpayClearpay: AfterpayClearpay?
        /// Alipay is a digital wallet in China that has more than a billion active users worldwide.
        public var alipay: Alipay?
        /// Alma is a Buy Now, Pay Later payment method that offers customers the ability to pay in 2, 3, or 4 installments.
        public var alma: Alma?
        /// Amazon Pay is a wallet payment method that lets your customers check out the same way as on Amazon.
        public var amazonPay: AmazonPay?
        /// Stripe users can accept Apple Pay in iOS applications in iOS 9 and later, and on the web in Safari starting with iOS.
        public var applePay: ApplePay?
        /// Apple Pay Later, a payment method for customers to buy now and pay later, gives your customers a way to split.
        public var applePayLater: ApplePayLater?
        /// Stripe users in Australia can accept Bulk Electronic Clearing System (BECS) direct debit payments from customers with.
        public var auBecsDebit: AuBecsDebit?
        /// Stripe users in the UK can accept Bacs Direct Debit payments from customers with a UK bank account, check this page.
        public var bacsDebit: BacsDebit?
        /// Bancontact is the most popular online payment method in Belgium, with over 15 million cards in circulation.
        public var bancontact: Bancontact?
        /// Billie is a single-use payment method that offers businesses Pay by Invoice where they offer payment terms ranging.
        public var billie: Billie?
        /// To enable Bizum, buyers need a Spanish IBAN from a bank connected to Bizum.
        public var bizum: Bizum?
        /// BLIK is a single use payment method that requires customers to authenticate their payments.
        public var blik: Blik?
        /// Boleto is an official (regulated by the Central Bank of Brazil) payment method in Brazil.
        public var boleto: Boleto?
        /// Cards are a popular way for consumers and businesses to pay online or in person.
        public var card: Card?
        /// Cartes Bancaires is France's local card network.
        public var cartesBancaires: CartesBancaires?
        /// Cash App is a popular consumer app in the US that allows customers to bank, invest, send, and receive money using.
        public var cashapp: Cashapp?
        /// Stablecoin payments enable customers to pay in stablecoins like USDC from 100s of wallets including Phantom and.
        public var crypto: Crypto?
        /// Uses a customer’s cash balance for the payment.
        public var customerBalance: CustomerBalance?
        /// EPS is an Austria-based payment method that allows customers to complete transactions online using their bank.
        public var eps: Eps?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Financial Process Exchange (FPX) is a Malaysia-based payment method that allows customers to complete transactions.
        public var fpx: Fpx?
        /// Meal vouchers in France, or “titres-restaurant”, is a local benefits program commonly offered by employers for their.
        public var frMealVoucherConecs: FrMealVoucherConecs?
        /// giropay is a German payment method based on online banking, introduced in 2006.
        public var giropay: Giropay?
        /// Google Pay allows customers to make payments in your app or website using any credit or debit card saved to their.
        public var googlePay: GooglePay?
        /// GrabPay is a payment method developed by Grab.
        public var grabpay: Grabpay?
        /// iDEAL is a Netherlands-based payment method that allows customers to complete transactions online using their bank.
        public var ideal: Ideal?
        /// JCB is a credit card company based in Japan.
        public var jcb: Jcb?
        /// Kakao Pay is a popular local wallet available in South Korea.
        public var kakaoPay: KakaoPay?
        /// Klarna gives customers a range of payment options during checkout.
        public var klarna: Klarna?
        /// Konbini allows customers in Japan to pay for bills and online purchases at convenience stores with cash.
        public var konbini: Konbini?
        /// Korean cards let users pay using locally issued cards from South Korea.
        public var krCard: KrCard?
        /// Link is a payment method network.
        public var link: Link?
        /// MB WAY is the most popular wallet in Portugal.
        public var mbWay: MbWay?
        /// MobilePay is a single-use card wallet payment method used in Denmark and Finland.
        public var mobilepay: Mobilepay?
        /// Stripe users in Europe and the United States can accept Multibanco payments from customers in Portugal using.
        public var multibanco: Multibanco?
        /// Configuration name.
        public var name: String?
        /// Naver Pay is a popular local wallet available in South Korea.
        public var naverPay: NaverPay?
        /// Stripe users in New Zealand can accept Bulk Electronic Clearing System (BECS) direct debit payments from customers.
        public var nzBankAccount: NzBankAccount?
        /// OXXO is a Mexican chain of convenience stores with thousands of locations across Latin America and represents nearly.
        public var oxxo: Oxxo?
        /// Przelewy24 is a Poland-based payment method aggregator that allows customers to complete transactions online using.
        public var p24: P24?
        /// Configuration's parent configuration.
        public var parent: String?
        /// Pay by bank is a redirect payment method backed by bank transfers.
        public var payByBank: PayByBank?
        /// PAYCO is a [single-use](https://docs.stripe.com/payments/payment-methods#usage local wallet available in South Korea.
        public var payco: Payco?
        /// PayNow is a Singapore-based payment method that allows customers to make a payment using their preferred app from.
        public var paynow: Paynow?
        /// PayPal, a digital wallet popular with customers in Europe, allows your customers worldwide to pay using their PayPal.
        public var paypal: Paypal?
        /// Customers can pay with PayPay online or using the PayPay app.
        public var paypay: Paypay?
        /// PayTo is a real-time payment method that enables customers in Australia to pay by providing their bank account.
        public var payto: Payto?
        /// Pix is a payment method popular in Brazil.
        public var pix: Pix?
        /// PromptPay is a Thailand-based payment method that allows customers to make a payment using their preferred app from.
        public var promptpay: Promptpay?
        /// Revolut Pay, developed by Revolut, a global finance app, is a digital wallet payment method.
        public var revolutPay: RevolutPay?
        /// Samsung Pay is a [single-use](https://docs.stripe.com/payments/payment-methods#usage local wallet available in South.
        public var samsungPay: SamsungPay?
        /// Satispay is a single-use payment method where customers are required to authenticate their payment.
        public var satispay: Satispay?
        /// Scalapay is a single-use payment method that lets customers pay in 3 or 4 installments.
        public var scalapay: Scalapay?
        /// The Single Euro Payments Area (SEPA) is an initiative of the European Union to simplify payments within and across.
        public var sepaDebit: SepaDebit?
        /// SeQura is a single-use payment method that offers customers payment terms ranging from 7-120 days.
        public var sequra: Sequra?
        /// Stripe users in Europe and the United States can use the Payment Intents API—a single integration path for creating.
        public var sofort: Sofort?
        /// Sunbit is a single-use payment method where customers choose to pay in 3, 6, or 12 installments.
        public var sunbit: Sunbit?
        /// Swish is a real-time payment method popular in Sweden.
        public var swish: Swish?
        /// Twint is a payment method popular in Switzerland.
        public var twint: Twint?
        /// Unified Payment Interface (UPI) is India's leading payment method with exponential growth since it launched in 2016.
        public var upi: Upi?
        /// Stripe users in the United States can accept ACH direct debit payments from customers with a US bank account using.
        public var usBankAccount: UsBankAccount?
        /// WeChat, owned by Tencent, is China's leading mobile app with over 1 billion monthly active users.
        public var wechatPay: WechatPay?
        /// Zip gives your customers a way to split purchases over a series of payments.
        public var zip: Zip?

        public init(
            acssDebit: AcssDebit? = nil,
            affirm: Affirm? = nil,
            afterpayClearpay: AfterpayClearpay? = nil,
            alipay: Alipay? = nil,
            alma: Alma? = nil,
            amazonPay: AmazonPay? = nil,
            applePay: ApplePay? = nil,
            applePayLater: ApplePayLater? = nil,
            auBecsDebit: AuBecsDebit? = nil,
            bacsDebit: BacsDebit? = nil,
            bancontact: Bancontact? = nil,
            billie: Billie? = nil,
            bizum: Bizum? = nil,
            blik: Blik? = nil,
            boleto: Boleto? = nil,
            card: Card? = nil,
            cartesBancaires: CartesBancaires? = nil,
            cashapp: Cashapp? = nil,
            crypto: Crypto? = nil,
            customerBalance: CustomerBalance? = nil,
            eps: Eps? = nil,
            expand: [String]? = nil,
            fpx: Fpx? = nil,
            frMealVoucherConecs: FrMealVoucherConecs? = nil,
            giropay: Giropay? = nil,
            googlePay: GooglePay? = nil,
            grabpay: Grabpay? = nil,
            ideal: Ideal? = nil,
            jcb: Jcb? = nil,
            kakaoPay: KakaoPay? = nil,
            klarna: Klarna? = nil,
            konbini: Konbini? = nil,
            krCard: KrCard? = nil,
            link: Link? = nil,
            mbWay: MbWay? = nil,
            mobilepay: Mobilepay? = nil,
            multibanco: Multibanco? = nil,
            name: String? = nil,
            naverPay: NaverPay? = nil,
            nzBankAccount: NzBankAccount? = nil,
            oxxo: Oxxo? = nil,
            p24: P24? = nil,
            parent: String? = nil,
            payByBank: PayByBank? = nil,
            payco: Payco? = nil,
            paynow: Paynow? = nil,
            paypal: Paypal? = nil,
            paypay: Paypay? = nil,
            payto: Payto? = nil,
            pix: Pix? = nil,
            promptpay: Promptpay? = nil,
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
            wechatPay: WechatPay? = nil,
            zip: Zip? = nil
        ) {
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.applePay = applePay
            self.applePayLater = applePayLater
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cartesBancaires = cartesBancaires
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.expand = expand
            self.fpx = fpx
            self.frMealVoucherConecs = frMealVoucherConecs
            self.giropay = giropay
            self.googlePay = googlePay
            self.grabpay = grabpay
            self.ideal = ideal
            self.jcb = jcb
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.name = name
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.parent = parent
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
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
            self.zip = zip
        }

        /// Canadian pre-authorized debit payments, check this page for more details like country availability.
        public struct AcssDebit: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Affirm gives your customers a way to split purchases over a series of payments.
        public struct Affirm: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Afterpay gives your customers a way to pay for purchases in installments, check this page for more details like.
        public struct AfterpayClearpay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Alipay is a digital wallet in China that has more than a billion active users worldwide.
        public struct Alipay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Alma is a Buy Now, Pay Later payment method that offers customers the ability to pay in 2, 3, or 4 installments.
        public struct Alma: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Amazon Pay is a wallet payment method that lets your customers check out the same way as on Amazon.
        public struct AmazonPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users can accept Apple Pay in iOS applications in iOS 9 and later, and on the web in Safari starting with iOS.
        public struct ApplePay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Apple Pay Later, a payment method for customers to buy now and pay later, gives your customers a way to split.
        public struct ApplePayLater: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in Australia can accept Bulk Electronic Clearing System (BECS) direct debit payments from customers with.
        public struct AuBecsDebit: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in the UK can accept Bacs Direct Debit payments from customers with a UK bank account, check this page.
        public struct BacsDebit: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Bancontact is the most popular online payment method in Belgium, with over 15 million cards in circulation.
        public struct Bancontact: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Billie is a single-use payment method that offers businesses Pay by Invoice where they offer payment terms ranging.
        public struct Billie: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// To enable Bizum, buyers need a Spanish IBAN from a bank connected to Bizum.
        public struct Bizum: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// BLIK is a single use payment method that requires customers to authenticate their payments.
        public struct Blik: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Boleto is an official (regulated by the Central Bank of Brazil) payment method in Brazil.
        public struct Boleto: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Cards are a popular way for consumers and businesses to pay online or in person.
        public struct Card: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Cartes Bancaires is France's local card network.
        public struct CartesBancaires: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Cash App is a popular consumer app in the US that allows customers to bank, invest, send, and receive money using.
        public struct Cashapp: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stablecoin payments enable customers to pay in stablecoins like USDC from 100s of wallets including Phantom and.
        public struct Crypto: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Uses a customer’s cash balance for the payment.
        public struct CustomerBalance: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// EPS is an Austria-based payment method that allows customers to complete transactions online using their bank.
        public struct Eps: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Financial Process Exchange (FPX) is a Malaysia-based payment method that allows customers to complete transactions.
        public struct Fpx: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Meal vouchers in France, or “titres-restaurant”, is a local benefits program commonly offered by employers for their.
        public struct FrMealVoucherConecs: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// giropay is a German payment method based on online banking, introduced in 2006.
        public struct Giropay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Google Pay allows customers to make payments in your app or website using any credit or debit card saved to their.
        public struct GooglePay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// GrabPay is a payment method developed by Grab.
        public struct Grabpay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// iDEAL is a Netherlands-based payment method that allows customers to complete transactions online using their bank.
        public struct Ideal: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// JCB is a credit card company based in Japan.
        public struct Jcb: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Kakao Pay is a popular local wallet available in South Korea.
        public struct KakaoPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Klarna gives customers a range of payment options during checkout.
        public struct Klarna: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Konbini allows customers in Japan to pay for bills and online purchases at convenience stores with cash.
        public struct Konbini: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Korean cards let users pay using locally issued cards from South Korea.
        public struct KrCard: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Link is a payment method network.
        public struct Link: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// MB WAY is the most popular wallet in Portugal.
        public struct MbWay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// MobilePay is a single-use card wallet payment method used in Denmark and Finland.
        public struct Mobilepay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in Europe and the United States can accept Multibanco payments from customers in Portugal using.
        public struct Multibanco: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Naver Pay is a popular local wallet available in South Korea.
        public struct NaverPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in New Zealand can accept Bulk Electronic Clearing System (BECS) direct debit payments from customers.
        public struct NzBankAccount: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// OXXO is a Mexican chain of convenience stores with thousands of locations across Latin America and represents nearly.
        public struct Oxxo: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Przelewy24 is a Poland-based payment method aggregator that allows customers to complete transactions online using.
        public struct P24: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Pay by bank is a redirect payment method backed by bank transfers.
        public struct PayByBank: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// PAYCO is a [single-use](https://docs.stripe.com/payments/payment-methods#usage local wallet available in South Korea.
        public struct Payco: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// PayNow is a Singapore-based payment method that allows customers to make a payment using their preferred app from.
        public struct Paynow: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// PayPal, a digital wallet popular with customers in Europe, allows your customers worldwide to pay using their PayPal.
        public struct Paypal: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Customers can pay with PayPay online or using the PayPay app.
        public struct Paypay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// PayTo is a real-time payment method that enables customers in Australia to pay by providing their bank account.
        public struct Payto: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Pix is a payment method popular in Brazil.
        public struct Pix: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// PromptPay is a Thailand-based payment method that allows customers to make a payment using their preferred app from.
        public struct Promptpay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Revolut Pay, developed by Revolut, a global finance app, is a digital wallet payment method.
        public struct RevolutPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Samsung Pay is a [single-use](https://docs.stripe.com/payments/payment-methods#usage local wallet available in South.
        public struct SamsungPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Satispay is a single-use payment method where customers are required to authenticate their payment.
        public struct Satispay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Scalapay is a single-use payment method that lets customers pay in 3 or 4 installments.
        public struct Scalapay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// The Single Euro Payments Area (SEPA) is an initiative of the European Union to simplify payments within and across.
        public struct SepaDebit: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// SeQura is a single-use payment method that offers customers payment terms ranging from 7-120 days.
        public struct Sequra: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in Europe and the United States can use the Payment Intents API—a single integration path for creating.
        public struct Sofort: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Sunbit is a single-use payment method where customers choose to pay in 3, 6, or 12 installments.
        public struct Sunbit: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Swish is a real-time payment method popular in Sweden.
        public struct Swish: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Twint is a payment method popular in Switzerland.
        public struct Twint: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Unified Payment Interface (UPI) is India's leading payment method with exponential growth since it launched in 2016.
        public struct Upi: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in the United States can accept ACH direct debit payments from customers with a US bank account using.
        public struct UsBankAccount: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// WeChat, owned by Tencent, is China's leading mobile app with over 1 billion monthly active users.
        public struct WechatPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Zip gives your customers a way to split purchases over a series of payments.
        public struct Zip: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }
    }

    public typealias Response = Stripe.PaymentMethodConfigurations.Configuration
}

// GET /v1/payment_method_configurations
extension Stripe.PaymentMethodConfigurations.Configuration.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Whether the configuration is active.
        public var active: Bool?
        /// The Connect application to filter by.
        public var application: String?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            active: Bool? = nil,
            application: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil
        ) {
            self.active = active
            self.application = application
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }

    public typealias Response = Stripe.Page<Stripe.PaymentMethodConfigurations.Configuration>
}

// GET /v1/payment_method_configurations/{configuration}
extension Stripe.PaymentMethodConfigurations.Configuration.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.PaymentMethodConfigurations.Configuration
}

// POST /v1/payment_method_configurations/{configuration}
extension Stripe.PaymentMethodConfigurations.Configuration.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// Canadian pre-authorized debit payments, check this page for more details like country availability.
        public var acssDebit: AcssDebit?
        /// Whether the configuration can be used for new payments.
        public var active: Bool?
        /// Affirm gives your customers a way to split purchases over a series of payments.
        public var affirm: Affirm?
        /// Afterpay gives your customers a way to pay for purchases in installments, check this page for more details like.
        public var afterpayClearpay: AfterpayClearpay?
        /// Alipay is a digital wallet in China that has more than a billion active users worldwide.
        public var alipay: Alipay?
        /// Alma is a Buy Now, Pay Later payment method that offers customers the ability to pay in 2, 3, or 4 installments.
        public var alma: Alma?
        /// Amazon Pay is a wallet payment method that lets your customers check out the same way as on Amazon.
        public var amazonPay: AmazonPay?
        /// Stripe users can accept Apple Pay in iOS applications in iOS 9 and later, and on the web in Safari starting with iOS.
        public var applePay: ApplePay?
        /// Apple Pay Later, a payment method for customers to buy now and pay later, gives your customers a way to split.
        public var applePayLater: ApplePayLater?
        /// Stripe users in Australia can accept Bulk Electronic Clearing System (BECS) direct debit payments from customers with.
        public var auBecsDebit: AuBecsDebit?
        /// Stripe users in the UK can accept Bacs Direct Debit payments from customers with a UK bank account, check this page.
        public var bacsDebit: BacsDebit?
        /// Bancontact is the most popular online payment method in Belgium, with over 15 million cards in circulation.
        public var bancontact: Bancontact?
        /// Billie is a single-use payment method that offers businesses Pay by Invoice where they offer payment terms ranging.
        public var billie: Billie?
        /// To enable Bizum, buyers need a Spanish IBAN from a bank connected to Bizum.
        public var bizum: Bizum?
        /// BLIK is a single use payment method that requires customers to authenticate their payments.
        public var blik: Blik?
        /// Boleto is an official (regulated by the Central Bank of Brazil) payment method in Brazil.
        public var boleto: Boleto?
        /// Cards are a popular way for consumers and businesses to pay online or in person.
        public var card: Card?
        /// Cartes Bancaires is France's local card network.
        public var cartesBancaires: CartesBancaires?
        /// Cash App is a popular consumer app in the US that allows customers to bank, invest, send, and receive money using.
        public var cashapp: Cashapp?
        /// Stablecoin payments enable customers to pay in stablecoins like USDC from 100s of wallets including Phantom and.
        public var crypto: Crypto?
        /// Uses a customer’s cash balance for the payment.
        public var customerBalance: CustomerBalance?
        /// EPS is an Austria-based payment method that allows customers to complete transactions online using their bank.
        public var eps: Eps?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Financial Process Exchange (FPX) is a Malaysia-based payment method that allows customers to complete transactions.
        public var fpx: Fpx?
        /// Meal vouchers in France, or “titres-restaurant”, is a local benefits program commonly offered by employers for their.
        public var frMealVoucherConecs: FrMealVoucherConecs?
        /// giropay is a German payment method based on online banking, introduced in 2006.
        public var giropay: Giropay?
        /// Google Pay allows customers to make payments in your app or website using any credit or debit card saved to their.
        public var googlePay: GooglePay?
        /// GrabPay is a payment method developed by Grab.
        public var grabpay: Grabpay?
        /// iDEAL is a Netherlands-based payment method that allows customers to complete transactions online using their bank.
        public var ideal: Ideal?
        /// JCB is a credit card company based in Japan.
        public var jcb: Jcb?
        /// Kakao Pay is a popular local wallet available in South Korea.
        public var kakaoPay: KakaoPay?
        /// Klarna gives customers a range of payment options during checkout.
        public var klarna: Klarna?
        /// Konbini allows customers in Japan to pay for bills and online purchases at convenience stores with cash.
        public var konbini: Konbini?
        /// Korean cards let users pay using locally issued cards from South Korea.
        public var krCard: KrCard?
        /// Link is a payment method network.
        public var link: Link?
        /// MB WAY is the most popular wallet in Portugal.
        public var mbWay: MbWay?
        /// MobilePay is a single-use card wallet payment method used in Denmark and Finland.
        public var mobilepay: Mobilepay?
        /// Stripe users in Europe and the United States can accept Multibanco payments from customers in Portugal using.
        public var multibanco: Multibanco?
        /// Configuration name.
        public var name: String?
        /// Naver Pay is a popular local wallet available in South Korea.
        public var naverPay: NaverPay?
        /// Stripe users in New Zealand can accept Bulk Electronic Clearing System (BECS) direct debit payments from customers.
        public var nzBankAccount: NzBankAccount?
        /// OXXO is a Mexican chain of convenience stores with thousands of locations across Latin America and represents nearly.
        public var oxxo: Oxxo?
        /// Przelewy24 is a Poland-based payment method aggregator that allows customers to complete transactions online using.
        public var p24: P24?
        /// Pay by bank is a redirect payment method backed by bank transfers.
        public var payByBank: PayByBank?
        /// PAYCO is a [single-use](https://docs.stripe.com/payments/payment-methods#usage local wallet available in South Korea.
        public var payco: Payco?
        /// PayNow is a Singapore-based payment method that allows customers to make a payment using their preferred app from.
        public var paynow: Paynow?
        /// PayPal, a digital wallet popular with customers in Europe, allows your customers worldwide to pay using their PayPal.
        public var paypal: Paypal?
        /// Customers can pay with PayPay online or using the PayPay app.
        public var paypay: Paypay?
        /// PayTo is a real-time payment method that enables customers in Australia to pay by providing their bank account.
        public var payto: Payto?
        /// Pix is a payment method popular in Brazil.
        public var pix: Pix?
        /// PromptPay is a Thailand-based payment method that allows customers to make a payment using their preferred app from.
        public var promptpay: Promptpay?
        /// Revolut Pay, developed by Revolut, a global finance app, is a digital wallet payment method.
        public var revolutPay: RevolutPay?
        /// Samsung Pay is a [single-use](https://docs.stripe.com/payments/payment-methods#usage local wallet available in South.
        public var samsungPay: SamsungPay?
        /// Satispay is a single-use payment method where customers are required to authenticate their payment.
        public var satispay: Satispay?
        /// Scalapay is a single-use payment method that lets customers pay in 3 or 4 installments.
        public var scalapay: Scalapay?
        /// The Single Euro Payments Area (SEPA) is an initiative of the European Union to simplify payments within and across.
        public var sepaDebit: SepaDebit?
        /// SeQura is a single-use payment method that offers customers payment terms ranging from 7-120 days.
        public var sequra: Sequra?
        /// Stripe users in Europe and the United States can use the Payment Intents API—a single integration path for creating.
        public var sofort: Sofort?
        /// Sunbit is a single-use payment method where customers choose to pay in 3, 6, or 12 installments.
        public var sunbit: Sunbit?
        /// Swish is a real-time payment method popular in Sweden.
        public var swish: Swish?
        /// Twint is a payment method popular in Switzerland.
        public var twint: Twint?
        /// Unified Payment Interface (UPI) is India's leading payment method with exponential growth since it launched in 2016.
        public var upi: Upi?
        /// Stripe users in the United States can accept ACH direct debit payments from customers with a US bank account using.
        public var usBankAccount: UsBankAccount?
        /// WeChat, owned by Tencent, is China's leading mobile app with over 1 billion monthly active users.
        public var wechatPay: WechatPay?
        /// Zip gives your customers a way to split purchases over a series of payments.
        public var zip: Zip?

        public init(
            acssDebit: AcssDebit? = nil,
            active: Bool? = nil,
            affirm: Affirm? = nil,
            afterpayClearpay: AfterpayClearpay? = nil,
            alipay: Alipay? = nil,
            alma: Alma? = nil,
            amazonPay: AmazonPay? = nil,
            applePay: ApplePay? = nil,
            applePayLater: ApplePayLater? = nil,
            auBecsDebit: AuBecsDebit? = nil,
            bacsDebit: BacsDebit? = nil,
            bancontact: Bancontact? = nil,
            billie: Billie? = nil,
            bizum: Bizum? = nil,
            blik: Blik? = nil,
            boleto: Boleto? = nil,
            card: Card? = nil,
            cartesBancaires: CartesBancaires? = nil,
            cashapp: Cashapp? = nil,
            crypto: Crypto? = nil,
            customerBalance: CustomerBalance? = nil,
            eps: Eps? = nil,
            expand: [String]? = nil,
            fpx: Fpx? = nil,
            frMealVoucherConecs: FrMealVoucherConecs? = nil,
            giropay: Giropay? = nil,
            googlePay: GooglePay? = nil,
            grabpay: Grabpay? = nil,
            ideal: Ideal? = nil,
            jcb: Jcb? = nil,
            kakaoPay: KakaoPay? = nil,
            klarna: Klarna? = nil,
            konbini: Konbini? = nil,
            krCard: KrCard? = nil,
            link: Link? = nil,
            mbWay: MbWay? = nil,
            mobilepay: Mobilepay? = nil,
            multibanco: Multibanco? = nil,
            name: String? = nil,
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
            wechatPay: WechatPay? = nil,
            zip: Zip? = nil
        ) {
            self.acssDebit = acssDebit
            self.active = active
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.applePay = applePay
            self.applePayLater = applePayLater
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cartesBancaires = cartesBancaires
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.expand = expand
            self.fpx = fpx
            self.frMealVoucherConecs = frMealVoucherConecs
            self.giropay = giropay
            self.googlePay = googlePay
            self.grabpay = grabpay
            self.ideal = ideal
            self.jcb = jcb
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.name = name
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
            self.zip = zip
        }

        /// Canadian pre-authorized debit payments, check this page for more details like country availability.
        public struct AcssDebit: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Affirm gives your customers a way to split purchases over a series of payments.
        public struct Affirm: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Afterpay gives your customers a way to pay for purchases in installments, check this page for more details like.
        public struct AfterpayClearpay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Alipay is a digital wallet in China that has more than a billion active users worldwide.
        public struct Alipay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Alma is a Buy Now, Pay Later payment method that offers customers the ability to pay in 2, 3, or 4 installments.
        public struct Alma: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Amazon Pay is a wallet payment method that lets your customers check out the same way as on Amazon.
        public struct AmazonPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users can accept Apple Pay in iOS applications in iOS 9 and later, and on the web in Safari starting with iOS.
        public struct ApplePay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Apple Pay Later, a payment method for customers to buy now and pay later, gives your customers a way to split.
        public struct ApplePayLater: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in Australia can accept Bulk Electronic Clearing System (BECS) direct debit payments from customers with.
        public struct AuBecsDebit: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in the UK can accept Bacs Direct Debit payments from customers with a UK bank account, check this page.
        public struct BacsDebit: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Bancontact is the most popular online payment method in Belgium, with over 15 million cards in circulation.
        public struct Bancontact: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Billie is a single-use payment method that offers businesses Pay by Invoice where they offer payment terms ranging.
        public struct Billie: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// To enable Bizum, buyers need a Spanish IBAN from a bank connected to Bizum.
        public struct Bizum: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// BLIK is a single use payment method that requires customers to authenticate their payments.
        public struct Blik: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Boleto is an official (regulated by the Central Bank of Brazil) payment method in Brazil.
        public struct Boleto: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Cards are a popular way for consumers and businesses to pay online or in person.
        public struct Card: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Cartes Bancaires is France's local card network.
        public struct CartesBancaires: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Cash App is a popular consumer app in the US that allows customers to bank, invest, send, and receive money using.
        public struct Cashapp: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stablecoin payments enable customers to pay in stablecoins like USDC from 100s of wallets including Phantom and.
        public struct Crypto: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Uses a customer’s cash balance for the payment.
        public struct CustomerBalance: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// EPS is an Austria-based payment method that allows customers to complete transactions online using their bank.
        public struct Eps: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Financial Process Exchange (FPX) is a Malaysia-based payment method that allows customers to complete transactions.
        public struct Fpx: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Meal vouchers in France, or “titres-restaurant”, is a local benefits program commonly offered by employers for their.
        public struct FrMealVoucherConecs: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// giropay is a German payment method based on online banking, introduced in 2006.
        public struct Giropay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Google Pay allows customers to make payments in your app or website using any credit or debit card saved to their.
        public struct GooglePay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// GrabPay is a payment method developed by Grab.
        public struct Grabpay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// iDEAL is a Netherlands-based payment method that allows customers to complete transactions online using their bank.
        public struct Ideal: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// JCB is a credit card company based in Japan.
        public struct Jcb: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Kakao Pay is a popular local wallet available in South Korea.
        public struct KakaoPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Klarna gives customers a range of payment options during checkout.
        public struct Klarna: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Konbini allows customers in Japan to pay for bills and online purchases at convenience stores with cash.
        public struct Konbini: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Korean cards let users pay using locally issued cards from South Korea.
        public struct KrCard: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Link is a payment method network.
        public struct Link: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// MB WAY is the most popular wallet in Portugal.
        public struct MbWay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// MobilePay is a single-use card wallet payment method used in Denmark and Finland.
        public struct Mobilepay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in Europe and the United States can accept Multibanco payments from customers in Portugal using.
        public struct Multibanco: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Naver Pay is a popular local wallet available in South Korea.
        public struct NaverPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in New Zealand can accept Bulk Electronic Clearing System (BECS) direct debit payments from customers.
        public struct NzBankAccount: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// OXXO is a Mexican chain of convenience stores with thousands of locations across Latin America and represents nearly.
        public struct Oxxo: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Przelewy24 is a Poland-based payment method aggregator that allows customers to complete transactions online using.
        public struct P24: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Pay by bank is a redirect payment method backed by bank transfers.
        public struct PayByBank: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// PAYCO is a [single-use](https://docs.stripe.com/payments/payment-methods#usage local wallet available in South Korea.
        public struct Payco: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// PayNow is a Singapore-based payment method that allows customers to make a payment using their preferred app from.
        public struct Paynow: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// PayPal, a digital wallet popular with customers in Europe, allows your customers worldwide to pay using their PayPal.
        public struct Paypal: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Customers can pay with PayPay online or using the PayPay app.
        public struct Paypay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// PayTo is a real-time payment method that enables customers in Australia to pay by providing their bank account.
        public struct Payto: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Pix is a payment method popular in Brazil.
        public struct Pix: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// PromptPay is a Thailand-based payment method that allows customers to make a payment using their preferred app from.
        public struct Promptpay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Revolut Pay, developed by Revolut, a global finance app, is a digital wallet payment method.
        public struct RevolutPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Samsung Pay is a [single-use](https://docs.stripe.com/payments/payment-methods#usage local wallet available in South.
        public struct SamsungPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Satispay is a single-use payment method where customers are required to authenticate their payment.
        public struct Satispay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Scalapay is a single-use payment method that lets customers pay in 3 or 4 installments.
        public struct Scalapay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// The Single Euro Payments Area (SEPA) is an initiative of the European Union to simplify payments within and across.
        public struct SepaDebit: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// SeQura is a single-use payment method that offers customers payment terms ranging from 7-120 days.
        public struct Sequra: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in Europe and the United States can use the Payment Intents API—a single integration path for creating.
        public struct Sofort: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Sunbit is a single-use payment method where customers choose to pay in 3, 6, or 12 installments.
        public struct Sunbit: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Swish is a real-time payment method popular in Sweden.
        public struct Swish: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Twint is a payment method popular in Switzerland.
        public struct Twint: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Unified Payment Interface (UPI) is India's leading payment method with exponential growth since it launched in 2016.
        public struct Upi: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Stripe users in the United States can accept ACH direct debit payments from customers with a US bank account using.
        public struct UsBankAccount: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// WeChat, owned by Tencent, is China's leading mobile app with over 1 billion monthly active users.
        public struct WechatPay: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }

        /// Zip gives your customers a way to split purchases over a series of payments.
        public struct Zip: Codable, Hashable, Sendable {
            /// Whether or not the payment method should be displayed.
            public var displayPreference: DisplayPreference?

            public init(
                displayPreference: DisplayPreference? = nil
            ) {
                self.displayPreference = displayPreference
            }

            /// Whether or not the payment method should be displayed.
            public struct DisplayPreference: Codable, Hashable, Sendable {
                /// The account's preference for whether or not to display this payment method.
                public var preference: Preference?

                public init(
                    preference: Preference? = nil
                ) {
                    self.preference = preference
                }

                public enum Preference: String, Codable, Hashable, Sendable {
                    case none
                    case off
                    case on
                }
            }
        }
    }

    public typealias Response = Stripe.PaymentMethodConfigurations.Configuration
}
