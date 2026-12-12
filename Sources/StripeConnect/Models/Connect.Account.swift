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

extension Stripe.Connect {
    /// For new integrations, we recommend using the Accounts v2 API, in place of /v1/accounts and /v1/customers to represent.
    public struct Account: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Business information about the account.
        public var businessProfile: BusinessProfile?
        /// The business type.
        public var businessType: BusinessType?
        public var capabilities: Capabilities?
        /// Whether the account can process charges.
        public var chargesEnabled: Bool?
        public var company: Company?
        public var controller: Controller?
        /// The account's country.
        public var country: String?
        /// Time at which the account was connected.
        public var created: Date?
        /// Three-letter ISO currency code representing the default currency for the account.
        public var defaultCurrency: String?
        /// Whether account details have been submitted.
        public var detailsSubmitted: Bool?
        /// An email address associated with the account.
        public var email: String?
        /// External accounts (bank accounts and debit cards) currently attached to this account.
        public var externalAccounts: ExternalAccounts?
        public var futureRequirements: FutureRequirements?
        /// The groups associated with the account.
        public var groups: Groups?
        @Boxed public var individual: Stripe.Connect.Person?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Whether the funds in this account can be paid out.
        public var payoutsEnabled: Bool?
        public var requirements: Requirements?
        /// Options for customizing how the account functions within Stripe.
        public var settings: Settings?
        public var tosAcceptance: TosAcceptance?
        /// The Stripe account type.
        public var `type`: Type?

        public init(
            id: ID,
            object: String,
            businessProfile: BusinessProfile? = nil,
            businessType: BusinessType? = nil,
            capabilities: Capabilities? = nil,
            chargesEnabled: Bool? = nil,
            company: Company? = nil,
            controller: Controller? = nil,
            country: String? = nil,
            created: Date? = nil,
            defaultCurrency: String? = nil,
            detailsSubmitted: Bool? = nil,
            email: String? = nil,
            externalAccounts: ExternalAccounts? = nil,
            futureRequirements: FutureRequirements? = nil,
            groups: Groups? = nil,
            individual: Stripe.Connect.Person? = nil,
            metadata: [String: String]? = nil,
            payoutsEnabled: Bool? = nil,
            requirements: Requirements? = nil,
            settings: Settings? = nil,
            tosAcceptance: TosAcceptance? = nil,
            `type`: Type? = nil
        ) {
            self.id = id
            self.object = object
            self.businessProfile = businessProfile
            self.businessType = businessType
            self.capabilities = capabilities
            self.chargesEnabled = chargesEnabled
            self.company = company
            self.controller = controller
            self.country = country
            self.created = created
            self.defaultCurrency = defaultCurrency
            self.detailsSubmitted = detailsSubmitted
            self.email = email
            self.externalAccounts = externalAccounts
            self.futureRequirements = futureRequirements
            self.groups = groups
            self._individual = Boxed(wrappedValue: individual)
            self.metadata = metadata
            self.payoutsEnabled = payoutsEnabled
            self.requirements = requirements
            self.settings = settings
            self.tosAcceptance = tosAcceptance
            self.`type` = `type`
        }

        /// The business type.
        public enum BusinessType: String, Codable, Hashable, Sendable {
            case company
            case governmentEntity = "government_entity"
            case individual
            case nonProfit = "non_profit"
        }

        /// The Stripe account type.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case custom
            case express
            case none
            case standard
        }

        public struct BusinessProfile: Codable, Hashable, Sendable {
            /// The applicant's gross annual revenue for its preceding fiscal year.
            public var annualRevenue: AnnualRevenue?
            /// An estimated upper bound of employees, contractors, vendors, etc.
            public var estimatedWorkerCount: Int?
            /// The merchant category code for the account.
            public var mcc: String?
            /// Whether the business is a minority-owned, women-owned, and/or LGBTQI+ -owned business.
            public var minorityOwnedBusinessDesignation: [MinorityOwnedBusinessDesignation]?
            public var monthlyEstimatedRevenue: MonthlyEstimatedRevenue?
            /// The customer-facing business name.
            public var name: String?
            /// Internal-only description of the product sold or service provided by the business.
            public var productDescription: String?
            /// A link to the business's publicly available terms related to the Specified Commercial Transaction Act.
            public var specifiedCommercialTransactionsActUrl: String?
            /// A publicly available mailing address for sending support issues to.
            public var supportAddress: Address?
            /// A publicly available email address for sending support issues to.
            public var supportEmail: String?
            /// A publicly available phone number to call with support issues.
            public var supportPhone: String?
            /// A publicly available website for handling support issues.
            public var supportUrl: String?
            /// The business's publicly available website.
            public var url: String?

            public init(
                annualRevenue: AnnualRevenue? = nil,
                estimatedWorkerCount: Int? = nil,
                mcc: String? = nil,
                minorityOwnedBusinessDesignation: [MinorityOwnedBusinessDesignation]? = nil,
                monthlyEstimatedRevenue: MonthlyEstimatedRevenue? = nil,
                name: String? = nil,
                productDescription: String? = nil,
                specifiedCommercialTransactionsActUrl: String? = nil,
                supportAddress: Address? = nil,
                supportEmail: String? = nil,
                supportPhone: String? = nil,
                supportUrl: String? = nil,
                url: String? = nil
            ) {
                self.annualRevenue = annualRevenue
                self.estimatedWorkerCount = estimatedWorkerCount
                self.mcc = mcc
                self.minorityOwnedBusinessDesignation = minorityOwnedBusinessDesignation
                self.monthlyEstimatedRevenue = monthlyEstimatedRevenue
                self.name = name
                self.productDescription = productDescription
                self.specifiedCommercialTransactionsActUrl = specifiedCommercialTransactionsActUrl
                self.supportAddress = supportAddress
                self.supportEmail = supportEmail
                self.supportPhone = supportPhone
                self.supportUrl = supportUrl
                self.url = url
            }

            public enum MinorityOwnedBusinessDesignation: String, Codable, Hashable, Sendable {
                case lgbtqiOwnedBusiness = "lgbtqi_owned_business"
                case minorityOwnedBusiness = "minority_owned_business"
                case noneOfTheseApply = "none_of_these_apply"
                case preferNotToAnswer = "prefer_not_to_answer"
                case womenOwnedBusiness = "women_owned_business"
            }

            public struct AnnualRevenue: Codable, Hashable, Sendable {
                /// A non-negative integer representing the amount in the smallest currency unit.
                public var amount: Int?
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Stripe.Currency?
                /// The close-out date of the preceding fiscal year in ISO 8601 format.
                public var fiscalYearEnd: String?

                public init(
                    amount: Int? = nil,
                    currency: Stripe.Currency? = nil,
                    fiscalYearEnd: String? = nil
                ) {
                    self.amount = amount
                    self.currency = currency
                    self.fiscalYearEnd = fiscalYearEnd
                }
            }

            public struct MonthlyEstimatedRevenue: Codable, Hashable, Sendable {
                /// A non-negative integer representing how much to charge in the smallest currency unit.
                public var amount: Int?
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Stripe.Currency?

                public init(
                    amount: Int? = nil,
                    currency: Stripe.Currency? = nil
                ) {
                    self.amount = amount
                    self.currency = currency
                }
            }
        }

        public struct Capabilities: Codable, Hashable, Sendable {
            /// The status of the Canadian pre-authorized debits payments capability of the account, or whether the account can.
            public var acssDebitPayments: AcssDebitPayments?
            /// The status of the Affirm capability of the account, or whether the account can directly process Affirm charges.
            public var affirmPayments: AffirmPayments?
            /// The status of the Afterpay Clearpay capability of the account, or whether the account can directly process Afterpay.
            public var afterpayClearpayPayments: AfterpayClearpayPayments?
            /// The status of the Alma capability of the account, or whether the account can directly process Alma payments.
            public var almaPayments: AlmaPayments?
            /// The status of the AmazonPay capability of the account, or whether the account can directly process AmazonPay payments.
            public var amazonPayPayments: AmazonPayPayments?
            /// The status of the `app_distribution` capability of the account, or whether the platform can distribute apps to other.
            public var appDistribution: AppDistribution?
            /// The status of the BECS Direct Debit (AU) payments capability of the account, or whether the account can directly.
            public var auBecsDebitPayments: AuBecsDebitPayments?
            /// The status of the Bacs Direct Debits payments capability of the account, or whether the account can directly process.
            public var bacsDebitPayments: BacsDebitPayments?
            /// The status of the Bancontact payments capability of the account, or whether the account can directly process.
            public var bancontactPayments: BancontactPayments?
            /// The status of the customer_balance payments capability of the account, or whether the account can directly process.
            public var bankTransferPayments: BankTransferPayments?
            /// The status of the Billie capability of the account, or whether the account can directly process Billie payments.
            public var billiePayments: BilliePayments?
            /// The status of the Bizum capability of the account, or whether the account can directly process Bizum payments.
            public var bizumPayments: BizumPayments?
            /// The status of the blik payments capability of the account, or whether the account can directly process blik charges.
            public var blikPayments: BlikPayments?
            /// The status of the BLIK recurring payments capability of the account, or whether the account can accept recurring and.
            public var blikRecurringPayments: BlikRecurringPayments?
            /// The status of the boleto payments capability of the account, or whether the account can directly process boleto.
            public var boletoPayments: BoletoPayments?
            /// The status of the card issuing capability of the account, or whether you can use Issuing to distribute funds on cards.
            public var cardIssuing: CardIssuing?
            /// The status of the card payments capability of the account, or whether the account can directly process credit and.
            public var cardPayments: CardPayments?
            /// The status of the Cartes Bancaires payments capability of the account, or whether the account can directly process.
            public var cartesBancairesPayments: CartesBancairesPayments?
            /// The status of the Cash App Pay capability of the account, or whether the account can directly process Cash App Pay.
            public var cashappPayments: CashappPayments?
            /// The status of the Crypto capability of the account, or whether the account can directly process Crypto payments.
            public var cryptoPayments: CryptoPayments?
            /// The status of the EPS payments capability of the account, or whether the account can directly process EPS charges.
            public var epsPayments: EpsPayments?
            /// The status of the FPX payments capability of the account, or whether the account can directly process FPX charges.
            public var fpxPayments: FpxPayments?
            /// The status of the GB customer_balance payments (GBP currency) capability of the account, or whether the account can.
            public var gbBankTransferPayments: GbBankTransferPayments?
            /// The status of the giropay payments capability of the account, or whether the account can directly process giropay.
            public var giropayPayments: GiropayPayments?
            /// The status of the GrabPay payments capability of the account, or whether the account can directly process GrabPay.
            public var grabpayPayments: GrabpayPayments?
            /// The status of the iDEAL payments capability of the account, or whether the account can directly process iDEAL charges.
            public var idealPayments: IdealPayments?
            /// The status of the india_international_payments capability of the account, or whether the account can process.
            public var indiaInternationalPayments: IndiaInternationalPayments?
            /// The status of the JCB payments capability of the account, or whether the account (Japan only) can directly process.
            public var jcbPayments: JcbPayments?
            /// The status of the Japanese customer_balance payments (JPY currency) capability of the account, or whether the account.
            public var jpBankTransferPayments: JpBankTransferPayments?
            /// The status of the KakaoPay capability of the account, or whether the account can directly process KakaoPay payments.
            public var kakaoPayPayments: KakaoPayPayments?
            /// The status of the Klarna payments capability of the account, or whether the account can directly process Klarna.
            public var klarnaPayments: KlarnaPayments?
            /// The status of the konbini payments capability of the account, or whether the account can directly process konbini.
            public var konbiniPayments: KonbiniPayments?
            /// The status of the KrCard capability of the account, or whether the account can directly process KrCard payments.
            public var krCardPayments: KrCardPayments?
            /// The status of the legacy payments capability of the account.
            public var legacyPayments: LegacyPayments?
            /// The status of the link_payments capability of the account, or whether the account can directly process Link charges.
            public var linkPayments: LinkPayments?
            /// The status of the MB WAY payments capability of the account, or whether the account can directly process MB WAY.
            public var mbWayPayments: MbWayPayments?
            /// The status of the MobilePay capability of the account, or whether the account can directly process MobilePay charges.
            public var mobilepayPayments: MobilepayPayments?
            /// The status of the Multibanco payments capability of the account, or whether the account can directly process.
            public var multibancoPayments: MultibancoPayments?
            /// The status of the Mexican customer_balance payments (MXN currency) capability of the account, or whether the account.
            public var mxBankTransferPayments: MxBankTransferPayments?
            /// The status of the NaverPay capability of the account, or whether the account can directly process NaverPay payments.
            public var naverPayPayments: NaverPayPayments?
            /// The status of the New Zealand BECS Direct Debit payments capability of the account, or whether the account can.
            public var nzBankAccountBecsDebitPayments: NzBankAccountBecsDebitPayments?
            /// The status of the OXXO payments capability of the account, or whether the account can directly process OXXO charges.
            public var oxxoPayments: OxxoPayments?
            /// The status of the P24 payments capability of the account, or whether the account can directly process P24 charges.
            public var p24Payments: P24Payments?
            /// The status of the pay_by_bank payments capability of the account, or whether the account can directly process.
            public var payByBankPayments: PayByBankPayments?
            /// The status of the Payco capability of the account, or whether the account can directly process Payco payments.
            public var paycoPayments: PaycoPayments?
            /// The status of the paynow payments capability of the account, or whether the account can directly process paynow.
            public var paynowPayments: PaynowPayments?
            /// The status of the Paypay capability of the account, or whether the account can directly process Paypay payments.
            public var paypayPayments: PaypayPayments?
            /// The status of the PayTo capability of the account, or whether the account can directly process PayTo charges.
            public var paytoPayments: PaytoPayments?
            /// The status of the pix payments capability of the account, or whether the account can directly process pix charges.
            public var pixPayments: PixPayments?
            /// The status of the promptpay payments capability of the account, or whether the account can directly process promptpay.
            public var promptpayPayments: PromptpayPayments?
            /// The status of the RevolutPay capability of the account, or whether the account can directly process RevolutPay.
            public var revolutPayPayments: RevolutPayPayments?
            /// The status of the SamsungPay capability of the account, or whether the account can directly process SamsungPay.
            public var samsungPayPayments: SamsungPayPayments?
            /// The status of the Satispay capability of the account, or whether the account can directly process Satispay payments.
            public var satispayPayments: SatispayPayments?
            /// The status of the Scalapay capability of the account, or whether the account can directly process Scalapay payments.
            public var scalapayPayments: ScalapayPayments?
            /// The status of the SEPA customer_balance payments (EUR currency) capability of the account, or whether the account can.
            public var sepaBankTransferPayments: SepaBankTransferPayments?
            /// The status of the SEPA Direct Debits payments capability of the account, or whether the account can directly process.
            public var sepaDebitPayments: SepaDebitPayments?
            /// The status of the SeQura capability of the account, or whether the account can directly process SeQura payments.
            public var sequraPayments: SequraPayments?
            /// The status of the Sofort payments capability of the account, or whether the account can directly process Sofort.
            public var sofortPayments: SofortPayments?
            /// The status of the Sunbit capability of the account, or whether the account can directly process Sunbit payments.
            public var sunbitPayments: SunbitPayments?
            /// The status of the Swish capability of the account, or whether the account can directly process Swish payments.
            public var swishPayments: SwishPayments?
            /// The status of the tax reporting 1099-K (US) capability of the account.
            public var taxReportingUs1099K: TaxReportingUs1099K?
            /// The status of the tax reporting 1099-MISC (US) capability of the account.
            public var taxReportingUs1099Misc: TaxReportingUs1099Misc?
            /// The status of the transfers capability of the account, or whether your platform can transfer funds to the account.
            public var transfers: Transfers?
            /// The status of the banking capability, or whether the account can have bank accounts.
            public var treasury: Treasury?
            /// The status of the TWINT capability of the account, or whether the account can directly process TWINT charges.
            public var twintPayments: TwintPayments?
            /// The status of the upi payments capability of the account, or whether the account can directly process upi charges.
            public var upiPayments: UpiPayments?
            /// The status of the US bank account ACH payments capability of the account, or whether the account can directly process.
            public var usBankAccountAchPayments: UsBankAccountAchPayments?
            /// The status of the US customer_balance payments (USD currency) capability of the account, or whether the account can.
            public var usBankTransferPayments: UsBankTransferPayments?
            /// The status of the Wero capability of the account, or whether the account can directly process Wero payments.
            public var weroPayments: WeroPayments?
            /// The status of the Zip capability of the account, or whether the account can directly process Zip charges.
            public var zipPayments: ZipPayments?

            public init(
                acssDebitPayments: AcssDebitPayments? = nil,
                affirmPayments: AffirmPayments? = nil,
                afterpayClearpayPayments: AfterpayClearpayPayments? = nil,
                almaPayments: AlmaPayments? = nil,
                amazonPayPayments: AmazonPayPayments? = nil,
                appDistribution: AppDistribution? = nil,
                auBecsDebitPayments: AuBecsDebitPayments? = nil,
                bacsDebitPayments: BacsDebitPayments? = nil,
                bancontactPayments: BancontactPayments? = nil,
                bankTransferPayments: BankTransferPayments? = nil,
                billiePayments: BilliePayments? = nil,
                bizumPayments: BizumPayments? = nil,
                blikPayments: BlikPayments? = nil,
                blikRecurringPayments: BlikRecurringPayments? = nil,
                boletoPayments: BoletoPayments? = nil,
                cardIssuing: CardIssuing? = nil,
                cardPayments: CardPayments? = nil,
                cartesBancairesPayments: CartesBancairesPayments? = nil,
                cashappPayments: CashappPayments? = nil,
                cryptoPayments: CryptoPayments? = nil,
                epsPayments: EpsPayments? = nil,
                fpxPayments: FpxPayments? = nil,
                gbBankTransferPayments: GbBankTransferPayments? = nil,
                giropayPayments: GiropayPayments? = nil,
                grabpayPayments: GrabpayPayments? = nil,
                idealPayments: IdealPayments? = nil,
                indiaInternationalPayments: IndiaInternationalPayments? = nil,
                jcbPayments: JcbPayments? = nil,
                jpBankTransferPayments: JpBankTransferPayments? = nil,
                kakaoPayPayments: KakaoPayPayments? = nil,
                klarnaPayments: KlarnaPayments? = nil,
                konbiniPayments: KonbiniPayments? = nil,
                krCardPayments: KrCardPayments? = nil,
                legacyPayments: LegacyPayments? = nil,
                linkPayments: LinkPayments? = nil,
                mbWayPayments: MbWayPayments? = nil,
                mobilepayPayments: MobilepayPayments? = nil,
                multibancoPayments: MultibancoPayments? = nil,
                mxBankTransferPayments: MxBankTransferPayments? = nil,
                naverPayPayments: NaverPayPayments? = nil,
                nzBankAccountBecsDebitPayments: NzBankAccountBecsDebitPayments? = nil,
                oxxoPayments: OxxoPayments? = nil,
                p24Payments: P24Payments? = nil,
                payByBankPayments: PayByBankPayments? = nil,
                paycoPayments: PaycoPayments? = nil,
                paynowPayments: PaynowPayments? = nil,
                paypayPayments: PaypayPayments? = nil,
                paytoPayments: PaytoPayments? = nil,
                pixPayments: PixPayments? = nil,
                promptpayPayments: PromptpayPayments? = nil,
                revolutPayPayments: RevolutPayPayments? = nil,
                samsungPayPayments: SamsungPayPayments? = nil,
                satispayPayments: SatispayPayments? = nil,
                scalapayPayments: ScalapayPayments? = nil,
                sepaBankTransferPayments: SepaBankTransferPayments? = nil,
                sepaDebitPayments: SepaDebitPayments? = nil,
                sequraPayments: SequraPayments? = nil,
                sofortPayments: SofortPayments? = nil,
                sunbitPayments: SunbitPayments? = nil,
                swishPayments: SwishPayments? = nil,
                taxReportingUs1099K: TaxReportingUs1099K? = nil,
                taxReportingUs1099Misc: TaxReportingUs1099Misc? = nil,
                transfers: Transfers? = nil,
                treasury: Treasury? = nil,
                twintPayments: TwintPayments? = nil,
                upiPayments: UpiPayments? = nil,
                usBankAccountAchPayments: UsBankAccountAchPayments? = nil,
                usBankTransferPayments: UsBankTransferPayments? = nil,
                weroPayments: WeroPayments? = nil,
                zipPayments: ZipPayments? = nil
            ) {
                self.acssDebitPayments = acssDebitPayments
                self.affirmPayments = affirmPayments
                self.afterpayClearpayPayments = afterpayClearpayPayments
                self.almaPayments = almaPayments
                self.amazonPayPayments = amazonPayPayments
                self.appDistribution = appDistribution
                self.auBecsDebitPayments = auBecsDebitPayments
                self.bacsDebitPayments = bacsDebitPayments
                self.bancontactPayments = bancontactPayments
                self.bankTransferPayments = bankTransferPayments
                self.billiePayments = billiePayments
                self.bizumPayments = bizumPayments
                self.blikPayments = blikPayments
                self.blikRecurringPayments = blikRecurringPayments
                self.boletoPayments = boletoPayments
                self.cardIssuing = cardIssuing
                self.cardPayments = cardPayments
                self.cartesBancairesPayments = cartesBancairesPayments
                self.cashappPayments = cashappPayments
                self.cryptoPayments = cryptoPayments
                self.epsPayments = epsPayments
                self.fpxPayments = fpxPayments
                self.gbBankTransferPayments = gbBankTransferPayments
                self.giropayPayments = giropayPayments
                self.grabpayPayments = grabpayPayments
                self.idealPayments = idealPayments
                self.indiaInternationalPayments = indiaInternationalPayments
                self.jcbPayments = jcbPayments
                self.jpBankTransferPayments = jpBankTransferPayments
                self.kakaoPayPayments = kakaoPayPayments
                self.klarnaPayments = klarnaPayments
                self.konbiniPayments = konbiniPayments
                self.krCardPayments = krCardPayments
                self.legacyPayments = legacyPayments
                self.linkPayments = linkPayments
                self.mbWayPayments = mbWayPayments
                self.mobilepayPayments = mobilepayPayments
                self.multibancoPayments = multibancoPayments
                self.mxBankTransferPayments = mxBankTransferPayments
                self.naverPayPayments = naverPayPayments
                self.nzBankAccountBecsDebitPayments = nzBankAccountBecsDebitPayments
                self.oxxoPayments = oxxoPayments
                self.p24Payments = p24Payments
                self.payByBankPayments = payByBankPayments
                self.paycoPayments = paycoPayments
                self.paynowPayments = paynowPayments
                self.paypayPayments = paypayPayments
                self.paytoPayments = paytoPayments
                self.pixPayments = pixPayments
                self.promptpayPayments = promptpayPayments
                self.revolutPayPayments = revolutPayPayments
                self.samsungPayPayments = samsungPayPayments
                self.satispayPayments = satispayPayments
                self.scalapayPayments = scalapayPayments
                self.sepaBankTransferPayments = sepaBankTransferPayments
                self.sepaDebitPayments = sepaDebitPayments
                self.sequraPayments = sequraPayments
                self.sofortPayments = sofortPayments
                self.sunbitPayments = sunbitPayments
                self.swishPayments = swishPayments
                self.taxReportingUs1099K = taxReportingUs1099K
                self.taxReportingUs1099Misc = taxReportingUs1099Misc
                self.transfers = transfers
                self.treasury = treasury
                self.twintPayments = twintPayments
                self.upiPayments = upiPayments
                self.usBankAccountAchPayments = usBankAccountAchPayments
                self.usBankTransferPayments = usBankTransferPayments
                self.weroPayments = weroPayments
                self.zipPayments = zipPayments
            }

            /// The status of the Canadian pre-authorized debits payments capability of the account, or whether the account can.
            public enum AcssDebitPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Affirm capability of the account, or whether the account can directly process Affirm charges.
            public enum AffirmPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Afterpay Clearpay capability of the account, or whether the account can directly process Afterpay.
            public enum AfterpayClearpayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Alma capability of the account, or whether the account can directly process Alma payments.
            public enum AlmaPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the AmazonPay capability of the account, or whether the account can directly process AmazonPay payments.
            public enum AmazonPayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the `app_distribution` capability of the account, or whether the platform can distribute apps to other.
            public enum AppDistribution: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the BECS Direct Debit (AU) payments capability of the account, or whether the account can directly.
            public enum AuBecsDebitPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Bacs Direct Debits payments capability of the account, or whether the account can directly process.
            public enum BacsDebitPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Bancontact payments capability of the account, or whether the account can directly process.
            public enum BancontactPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the customer_balance payments capability of the account, or whether the account can directly process.
            public enum BankTransferPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Billie capability of the account, or whether the account can directly process Billie payments.
            public enum BilliePayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Bizum capability of the account, or whether the account can directly process Bizum payments.
            public enum BizumPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the blik payments capability of the account, or whether the account can directly process blik charges.
            public enum BlikPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the BLIK recurring payments capability of the account, or whether the account can accept recurring and.
            public enum BlikRecurringPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the boleto payments capability of the account, or whether the account can directly process boleto.
            public enum BoletoPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the card issuing capability of the account, or whether you can use Issuing to distribute funds on cards.
            public enum CardIssuing: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the card payments capability of the account, or whether the account can directly process credit and.
            public enum CardPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Cartes Bancaires payments capability of the account, or whether the account can directly process.
            public enum CartesBancairesPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Cash App Pay capability of the account, or whether the account can directly process Cash App Pay.
            public enum CashappPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Crypto capability of the account, or whether the account can directly process Crypto payments.
            public enum CryptoPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the EPS payments capability of the account, or whether the account can directly process EPS charges.
            public enum EpsPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the FPX payments capability of the account, or whether the account can directly process FPX charges.
            public enum FpxPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the GB customer_balance payments (GBP currency) capability of the account, or whether the account can.
            public enum GbBankTransferPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the giropay payments capability of the account, or whether the account can directly process giropay.
            public enum GiropayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the GrabPay payments capability of the account, or whether the account can directly process GrabPay.
            public enum GrabpayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the iDEAL payments capability of the account, or whether the account can directly process iDEAL charges.
            public enum IdealPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the india_international_payments capability of the account, or whether the account can process.
            public enum IndiaInternationalPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the JCB payments capability of the account, or whether the account (Japan only) can directly process.
            public enum JcbPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Japanese customer_balance payments (JPY currency) capability of the account, or whether the account.
            public enum JpBankTransferPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the KakaoPay capability of the account, or whether the account can directly process KakaoPay payments.
            public enum KakaoPayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Klarna payments capability of the account, or whether the account can directly process Klarna.
            public enum KlarnaPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the konbini payments capability of the account, or whether the account can directly process konbini.
            public enum KonbiniPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the KrCard capability of the account, or whether the account can directly process KrCard payments.
            public enum KrCardPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the legacy payments capability of the account.
            public enum LegacyPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the link_payments capability of the account, or whether the account can directly process Link charges.
            public enum LinkPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the MB WAY payments capability of the account, or whether the account can directly process MB WAY.
            public enum MbWayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the MobilePay capability of the account, or whether the account can directly process MobilePay charges.
            public enum MobilepayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Multibanco payments capability of the account, or whether the account can directly process.
            public enum MultibancoPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Mexican customer_balance payments (MXN currency) capability of the account, or whether the account.
            public enum MxBankTransferPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the NaverPay capability of the account, or whether the account can directly process NaverPay payments.
            public enum NaverPayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the New Zealand BECS Direct Debit payments capability of the account, or whether the account can.
            public enum NzBankAccountBecsDebitPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the OXXO payments capability of the account, or whether the account can directly process OXXO charges.
            public enum OxxoPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the P24 payments capability of the account, or whether the account can directly process P24 charges.
            public enum P24Payments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the pay_by_bank payments capability of the account, or whether the account can directly process.
            public enum PayByBankPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Payco capability of the account, or whether the account can directly process Payco payments.
            public enum PaycoPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the paynow payments capability of the account, or whether the account can directly process paynow.
            public enum PaynowPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Paypay capability of the account, or whether the account can directly process Paypay payments.
            public enum PaypayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the PayTo capability of the account, or whether the account can directly process PayTo charges.
            public enum PaytoPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the pix payments capability of the account, or whether the account can directly process pix charges.
            public enum PixPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the promptpay payments capability of the account, or whether the account can directly process promptpay.
            public enum PromptpayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the RevolutPay capability of the account, or whether the account can directly process RevolutPay.
            public enum RevolutPayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the SamsungPay capability of the account, or whether the account can directly process SamsungPay.
            public enum SamsungPayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Satispay capability of the account, or whether the account can directly process Satispay payments.
            public enum SatispayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Scalapay capability of the account, or whether the account can directly process Scalapay payments.
            public enum ScalapayPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the SEPA customer_balance payments (EUR currency) capability of the account, or whether the account can.
            public enum SepaBankTransferPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the SEPA Direct Debits payments capability of the account, or whether the account can directly process.
            public enum SepaDebitPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the SeQura capability of the account, or whether the account can directly process SeQura payments.
            public enum SequraPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Sofort payments capability of the account, or whether the account can directly process Sofort.
            public enum SofortPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Sunbit capability of the account, or whether the account can directly process Sunbit payments.
            public enum SunbitPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Swish capability of the account, or whether the account can directly process Swish payments.
            public enum SwishPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the tax reporting 1099-K (US) capability of the account.
            public enum TaxReportingUs1099K: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the tax reporting 1099-MISC (US) capability of the account.
            public enum TaxReportingUs1099Misc: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the transfers capability of the account, or whether your platform can transfer funds to the account.
            public enum Transfers: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the banking capability, or whether the account can have bank accounts.
            public enum Treasury: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the TWINT capability of the account, or whether the account can directly process TWINT charges.
            public enum TwintPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the upi payments capability of the account, or whether the account can directly process upi charges.
            public enum UpiPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the US bank account ACH payments capability of the account, or whether the account can directly process.
            public enum UsBankAccountAchPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the US customer_balance payments (USD currency) capability of the account, or whether the account can.
            public enum UsBankTransferPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Wero capability of the account, or whether the account can directly process Wero payments.
            public enum WeroPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }

            /// The status of the Zip capability of the account, or whether the account can directly process Zip charges.
            public enum ZipPayments: String, Codable, Hashable, Sendable {
                case active
                case inactive
                case pending
            }
        }

        public struct Company: Codable, Hashable, Sendable {
            public var address: Address?
            /// The Kana variation of the company's primary address (Japan only).
            public var addressKana: Stripe.Shared.LegalEntityJapanAddress?
            /// The Kanji variation of the company's primary address (Japan only).
            public var addressKanji: Stripe.Shared.LegalEntityJapanAddress?
            public var administrativeAddress: Address?
            /// Whether the company's directors have been provided.
            public var directorsProvided: Bool?
            /// This hash is used to attest that the director information provided to Stripe is both current and correct.
            public var directorshipDeclaration: DirectorshipDeclaration?
            /// Whether the company's executives have been provided.
            public var executivesProvided: Bool?
            /// The export license ID number of the company, also referred as Import Export Code (India only).
            public var exportLicenseId: String?
            /// The purpose code to use for export transactions (India only).
            public var exportPurposeCode: String?
            /// The company's legal name.
            public var name: String?
            /// The Kana variation of the company's legal name (Japan only).
            public var nameKana: String?
            /// The Kanji variation of the company's legal name (Japan only).
            public var nameKanji: String?
            /// Whether the company's owners have been provided.
            public var ownersProvided: Bool?
            /// This hash is used to attest that the beneficial owner information provided to Stripe is both current and correct.
            public var ownershipDeclaration: OwnershipDeclaration?
            /// This value is used to determine if a business is exempt from providing ultimate beneficial owners.
            public var ownershipExemptionReason: OwnershipExemptionReason?
            /// The company's phone number (used for verification).
            public var phone: String?
            public var physicalAddress: Address?
            public var principalPlaceOfBusiness: Address?
            public var registrationDate: RegistrationDate?
            /// This hash is used to attest that the representative is authorized to act as the representative of their legal entity.
            public var representativeDeclaration: RepresentativeDeclaration?
            /// The category identifying the legal structure of the company or legal entity.
            public var structure: Structure?
            /// Whether the company's business ID number was provided.
            public var taxIdProvided: Bool?
            /// The jurisdiction in which the `tax_id` is registered (Germany-based companies only).
            public var taxIdRegistrar: String?
            /// Whether the company's business VAT number was provided.
            public var vatIdProvided: Bool?
            /// Information on the verification state of the company.
            public var verification: Verification?

            public init(
                address: Address? = nil,
                addressKana: Stripe.Shared.LegalEntityJapanAddress? = nil,
                addressKanji: Stripe.Shared.LegalEntityJapanAddress? = nil,
                administrativeAddress: Address? = nil,
                directorsProvided: Bool? = nil,
                directorshipDeclaration: DirectorshipDeclaration? = nil,
                executivesProvided: Bool? = nil,
                exportLicenseId: String? = nil,
                exportPurposeCode: String? = nil,
                name: String? = nil,
                nameKana: String? = nil,
                nameKanji: String? = nil,
                ownersProvided: Bool? = nil,
                ownershipDeclaration: OwnershipDeclaration? = nil,
                ownershipExemptionReason: OwnershipExemptionReason? = nil,
                phone: String? = nil,
                physicalAddress: Address? = nil,
                principalPlaceOfBusiness: Address? = nil,
                registrationDate: RegistrationDate? = nil,
                representativeDeclaration: RepresentativeDeclaration? = nil,
                structure: Structure? = nil,
                taxIdProvided: Bool? = nil,
                taxIdRegistrar: String? = nil,
                vatIdProvided: Bool? = nil,
                verification: Verification? = nil
            ) {
                self.address = address
                self.addressKana = addressKana
                self.addressKanji = addressKanji
                self.administrativeAddress = administrativeAddress
                self.directorsProvided = directorsProvided
                self.directorshipDeclaration = directorshipDeclaration
                self.executivesProvided = executivesProvided
                self.exportLicenseId = exportLicenseId
                self.exportPurposeCode = exportPurposeCode
                self.name = name
                self.nameKana = nameKana
                self.nameKanji = nameKanji
                self.ownersProvided = ownersProvided
                self.ownershipDeclaration = ownershipDeclaration
                self.ownershipExemptionReason = ownershipExemptionReason
                self.phone = phone
                self.physicalAddress = physicalAddress
                self.principalPlaceOfBusiness = principalPlaceOfBusiness
                self.registrationDate = registrationDate
                self.representativeDeclaration = representativeDeclaration
                self.structure = structure
                self.taxIdProvided = taxIdProvided
                self.taxIdRegistrar = taxIdRegistrar
                self.vatIdProvided = vatIdProvided
                self.verification = verification
            }

            /// This value is used to determine if a business is exempt from providing ultimate beneficial owners.
            public enum OwnershipExemptionReason: String, Codable, Hashable, Sendable {
                case qualifiedEntityExceedsOwnershipThreshold = "qualified_entity_exceeds_ownership_threshold"
                case qualifiesAsFinancialInstitution = "qualifies_as_financial_institution"
            }

            /// The category identifying the legal structure of the company or legal entity.
            public enum Structure: String, Codable, Hashable, Sendable {
                case freeZoneEstablishment = "free_zone_establishment"
                case freeZoneLlc = "free_zone_llc"
                case governmentInstrumentality = "government_instrumentality"
                case governmentalUnit = "governmental_unit"
                case incorporatedNonProfit = "incorporated_non_profit"
                case incorporatedPartnership = "incorporated_partnership"
                case limitedLiabilityPartnership = "limited_liability_partnership"
                case llc
                case multiMemberLlc = "multi_member_llc"
                case privateCompany = "private_company"
                case privateCorporation = "private_corporation"
                case privatePartnership = "private_partnership"
                case publicCompany = "public_company"
                case publicCorporation = "public_corporation"
                case publicPartnership = "public_partnership"
                case registeredCharity = "registered_charity"
                case singleMemberLlc = "single_member_llc"
                case soleEstablishment = "sole_establishment"
                case soleProprietorship = "sole_proprietorship"
                case taxExemptGovernmentInstrumentality = "tax_exempt_government_instrumentality"
                case unincorporatedAssociation = "unincorporated_association"
                case unincorporatedNonProfit = "unincorporated_non_profit"
                case unincorporatedPartnership = "unincorporated_partnership"
            }

            public struct DirectorshipDeclaration: Codable, Hashable, Sendable {
                /// The Unix timestamp marking when the directorship declaration attestation was made.
                public var date: Date?
                /// The IP address from which the directorship declaration attestation was made.
                public var ip: String?
                /// The user-agent string from the browser where the directorship declaration attestation was made.
                public var userAgent: String?

                public init(
                    date: Date? = nil,
                    ip: String? = nil,
                    userAgent: String? = nil
                ) {
                    self.date = date
                    self.ip = ip
                    self.userAgent = userAgent
                }
            }

            public struct OwnershipDeclaration: Codable, Hashable, Sendable {
                /// The Unix timestamp marking when the beneficial owner attestation was made.
                public var date: Date?
                /// The IP address from which the beneficial owner attestation was made.
                public var ip: String?
                /// The user-agent string from the browser where the beneficial owner attestation was made.
                public var userAgent: String?

                public init(
                    date: Date? = nil,
                    ip: String? = nil,
                    userAgent: String? = nil
                ) {
                    self.date = date
                    self.ip = ip
                    self.userAgent = userAgent
                }
            }

            public struct RegistrationDate: Codable, Hashable, Sendable {
                /// The day of registration, between 1 and 31.
                public var day: Int?
                /// The month of registration, between 1 and 12.
                public var month: Int?
                /// The four-digit year of registration.
                public var year: Int?

                public init(
                    day: Int? = nil,
                    month: Int? = nil,
                    year: Int? = nil
                ) {
                    self.day = day
                    self.month = month
                    self.year = year
                }
            }

            public struct RepresentativeDeclaration: Codable, Hashable, Sendable {
                /// The Unix timestamp marking when the representative declaration attestation was made.
                public var date: Date?
                /// The IP address from which the representative declaration attestation was made.
                public var ip: String?
                /// The user-agent string from the browser where the representative declaration attestation was made.
                public var userAgent: String?

                public init(
                    date: Date? = nil,
                    ip: String? = nil,
                    userAgent: String? = nil
                ) {
                    self.date = date
                    self.ip = ip
                    self.userAgent = userAgent
                }
            }

            public struct Verification: Codable, Hashable, Sendable {
                public var document: Document?

                public init(
                    document: Document? = nil
                ) {
                    self.document = document
                }

                public struct Document: Codable, Hashable, Sendable {
                    /// The back of a document returned by a file upload with a `purpose` value of `additional_verification`.
                    @Expandable<Stripe.Ref.File> public var back: String?
                    /// A user-displayable string describing the verification state of this document.
                    public var details: String?
                    /// One of `document_corrupt`, `document_expired`, `document_failed_copy`, `document_failed_greyscale`.
                    public var detailsCode: String?
                    /// The front of a document returned by a file upload with a `purpose` value of `additional_verification`.
                    @Expandable<Stripe.Ref.File> public var front: String?

                    public init(
                        back: String? = nil,
                        details: String? = nil,
                        detailsCode: String? = nil,
                        front: String? = nil
                    ) {
                        self._back = Expandable(id: back)
                        self.details = details
                        self.detailsCode = detailsCode
                        self._front = Expandable(id: front)
                    }
                }
            }
        }

        public struct Controller: Codable, Hashable, Sendable {
            public var fees: Fees?
            /// `true` if the Connect application retrieving the resource controls the account and can therefore exercise platform.
            public var isController: Bool?
            public var losses: Losses?
            /// A value indicating responsibility for collecting requirements on this account.
            public var requirementCollection: RequirementCollection?
            public var stripeDashboard: StripeDashboard?
            /// The controller type.
            public var `type`: Type?

            public init(
                fees: Fees? = nil,
                isController: Bool? = nil,
                losses: Losses? = nil,
                requirementCollection: RequirementCollection? = nil,
                stripeDashboard: StripeDashboard? = nil,
                `type`: Type? = nil
            ) {
                self.fees = fees
                self.isController = isController
                self.losses = losses
                self.requirementCollection = requirementCollection
                self.stripeDashboard = stripeDashboard
                self.`type` = `type`
            }

            /// A value indicating responsibility for collecting requirements on this account.
            public enum RequirementCollection: String, Codable, Hashable, Sendable {
                case application
                case stripe
            }

            /// The controller type.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case account
                case application
            }

            public struct Fees: Codable, Hashable, Sendable {
                /// A value indicating the responsible payer of a bundle of Stripe fees for pricing-control eligible products on this.
                public var payer: Payer?

                public init(
                    payer: Payer? = nil
                ) {
                    self.payer = payer
                }

                /// A value indicating the responsible payer of a bundle of Stripe fees for pricing-control eligible products on this.
                public enum Payer: String, Codable, Hashable, Sendable {
                    case account
                    case application
                    case applicationCustom = "application_custom"
                    case applicationExpress = "application_express"
                }
            }

            public struct Losses: Codable, Hashable, Sendable {
                /// A value indicating who is liable when this account can't pay back negative balances from payments.
                public var payments: Payments?

                public init(
                    payments: Payments? = nil
                ) {
                    self.payments = payments
                }

                /// A value indicating who is liable when this account can't pay back negative balances from payments.
                public enum Payments: String, Codable, Hashable, Sendable {
                    case application
                    case stripe
                }
            }

            public struct StripeDashboard: Codable, Hashable, Sendable {
                /// A value indicating the Stripe dashboard this account has access to independent of the Connect application.
                public var `type`: Type?

                public init(
                    `type`: Type? = nil
                ) {
                    self.`type` = `type`
                }

                /// A value indicating the Stripe dashboard this account has access to independent of the Connect application.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case express
                    case full
                    case none
                }
            }
        }

        /// External accounts (bank accounts and debit cards) currently attached to this account.
        public struct ExternalAccounts: Codable, Hashable, Sendable {
            /// String representing the object's type.
            public let object: String
            /// The list contains all external accounts that have been attached to the Stripe account.
            public var data: [Stripe.ExternalAccount]?
            /// True if this list has another page of items after this one that can be fetched.
            public var hasMore: Bool?
            /// The URL where this list can be accessed.
            public var url: String?

            public init(
                object: String,
                data: [Stripe.ExternalAccount]? = nil,
                hasMore: Bool? = nil,
                url: String? = nil
            ) {
                self.object = object
                self.data = data
                self.hasMore = hasMore
                self.url = url
            }
        }

        public struct FutureRequirements: Codable, Hashable, Sendable {
            /// Fields that are due and can be resolved by providing the corresponding alternative fields instead.
            public var alternatives: [Stripe.Shared.Alternatives]?
            /// Date on which `future_requirements` becomes the main `requirements` hash and `future_requirements` becomes empty.
            public var currentDeadline: Date?
            /// Fields that need to be resolved to keep the account enabled.
            public var currentlyDue: [String]?
            /// This is typed as an enum for consistency with `requirements.disabled_reason`.
            public var disabledReason: DisabledReason?
            /// Fields that are `currently_due` and need to be collected again because validation or verification failed.
            public var errors: [Stripe.Shared.Errors]?
            /// Fields you must collect when all thresholds are reached.
            public var eventuallyDue: [String]?
            /// Fields that haven't been resolved by `requirements.current_deadline`.
            public var pastDue: [String]?
            /// Fields that are being reviewed, or might become required depending on the results of a review.
            public var pendingVerification: [String]?

            public init(
                alternatives: [Stripe.Shared.Alternatives]? = nil,
                currentDeadline: Date? = nil,
                currentlyDue: [String]? = nil,
                disabledReason: DisabledReason? = nil,
                errors: [Stripe.Shared.Errors]? = nil,
                eventuallyDue: [String]? = nil,
                pastDue: [String]? = nil,
                pendingVerification: [String]? = nil
            ) {
                self.alternatives = alternatives
                self.currentDeadline = currentDeadline
                self.currentlyDue = currentlyDue
                self.disabledReason = disabledReason
                self.errors = errors
                self.eventuallyDue = eventuallyDue
                self.pastDue = pastDue
                self.pendingVerification = pendingVerification
            }

            /// This is typed as an enum for consistency with `requirements.disabled_reason`.
            public enum DisabledReason: String, Codable, Hashable, Sendable {
                case actionRequiredRequestedCapabilities = "action_required.requested_capabilities"
                case listed
                case other
                case platformPaused = "platform_paused"
                case rejectedFraud = "rejected.fraud"
                case rejectedIncompleteVerification = "rejected.incomplete_verification"
                case rejectedListed = "rejected.listed"
                case rejectedOther = "rejected.other"
                case rejectedPlatformFraud = "rejected.platform_fraud"
                case rejectedPlatformOther = "rejected.platform_other"
                case rejectedPlatformTermsOfService = "rejected.platform_terms_of_service"
                case rejectedTermsOfService = "rejected.terms_of_service"
                case requirementsPastDue = "requirements.past_due"
                case requirementsPendingVerification = "requirements.pending_verification"
                case underReview = "under_review"
            }
        }

        public struct Groups: Codable, Hashable, Sendable {
            /// The group the account is in to determine their payments pricing, and null if the account is on customized pricing.
            public var paymentsPricing: String?

            public init(
                paymentsPricing: String? = nil
            ) {
                self.paymentsPricing = paymentsPricing
            }
        }

        public struct Requirements: Codable, Hashable, Sendable {
            /// Fields that are due and can be resolved by providing the corresponding alternative fields instead.
            public var alternatives: [Stripe.Shared.Alternatives]?
            /// Date by which the fields in `currently_due` must be collected to keep the account enabled.
            public var currentDeadline: Date?
            /// Fields that need to be resolved to keep the account enabled.
            public var currentlyDue: [String]?
            /// If the account is disabled, this enum describes why.
            public var disabledReason: DisabledReason?
            /// Fields that are `currently_due` and need to be collected again because validation or verification failed.
            public var errors: [Stripe.Shared.Errors]?
            /// Fields you must collect when all thresholds are reached.
            public var eventuallyDue: [String]?
            /// Fields that haven't been resolved by `current_deadline`.
            public var pastDue: [String]?
            /// Fields that are being reviewed, or might become required depending on the results of a review.
            public var pendingVerification: [String]?

            public init(
                alternatives: [Stripe.Shared.Alternatives]? = nil,
                currentDeadline: Date? = nil,
                currentlyDue: [String]? = nil,
                disabledReason: DisabledReason? = nil,
                errors: [Stripe.Shared.Errors]? = nil,
                eventuallyDue: [String]? = nil,
                pastDue: [String]? = nil,
                pendingVerification: [String]? = nil
            ) {
                self.alternatives = alternatives
                self.currentDeadline = currentDeadline
                self.currentlyDue = currentlyDue
                self.disabledReason = disabledReason
                self.errors = errors
                self.eventuallyDue = eventuallyDue
                self.pastDue = pastDue
                self.pendingVerification = pendingVerification
            }

            /// If the account is disabled, this enum describes why.
            public enum DisabledReason: String, Codable, Hashable, Sendable {
                case actionRequiredRequestedCapabilities = "action_required.requested_capabilities"
                case listed
                case other
                case platformPaused = "platform_paused"
                case rejectedFraud = "rejected.fraud"
                case rejectedIncompleteVerification = "rejected.incomplete_verification"
                case rejectedListed = "rejected.listed"
                case rejectedOther = "rejected.other"
                case rejectedPlatformFraud = "rejected.platform_fraud"
                case rejectedPlatformOther = "rejected.platform_other"
                case rejectedPlatformTermsOfService = "rejected.platform_terms_of_service"
                case rejectedTermsOfService = "rejected.terms_of_service"
                case requirementsPastDue = "requirements.past_due"
                case requirementsPendingVerification = "requirements.pending_verification"
                case underReview = "under_review"
            }
        }

        public struct Settings: Codable, Hashable, Sendable {
            public var bacsDebitPayments: BacsDebitPayments?
            public var branding: Branding?
            public var cardIssuing: CardIssuing?
            public var cardPayments: CardPayments?
            public var dashboard: Dashboard?
            public var invoices: Invoices?
            public var payments: Payments?
            public var payouts: Payouts?
            public var paypayPayments: PaypayPayments?
            public var sepaDebitPayments: SepaDebitPayments?
            public var treasury: Treasury?

            public init(
                bacsDebitPayments: BacsDebitPayments? = nil,
                branding: Branding? = nil,
                cardIssuing: CardIssuing? = nil,
                cardPayments: CardPayments? = nil,
                dashboard: Dashboard? = nil,
                invoices: Invoices? = nil,
                payments: Payments? = nil,
                payouts: Payouts? = nil,
                paypayPayments: PaypayPayments? = nil,
                sepaDebitPayments: SepaDebitPayments? = nil,
                treasury: Treasury? = nil
            ) {
                self.bacsDebitPayments = bacsDebitPayments
                self.branding = branding
                self.cardIssuing = cardIssuing
                self.cardPayments = cardPayments
                self.dashboard = dashboard
                self.invoices = invoices
                self.payments = payments
                self.payouts = payouts
                self.paypayPayments = paypayPayments
                self.sepaDebitPayments = sepaDebitPayments
                self.treasury = treasury
            }

            public struct BacsDebitPayments: Codable, Hashable, Sendable {
                /// The Bacs Direct Debit display name for this account.
                public var displayName: String?
                /// The Bacs Direct Debit Service user number for this account.
                public var serviceUserNumber: String?

                public init(
                    displayName: String? = nil,
                    serviceUserNumber: String? = nil
                ) {
                    self.displayName = displayName
                    self.serviceUserNumber = serviceUserNumber
                }
            }

            public struct Branding: Codable, Hashable, Sendable {
                /// An icon for the account.
                @Expandable<Stripe.Ref.File> public var icon: String?
                /// A logo for the account that will be used in Checkout instead of the icon and without the account's name next to it if.
                @Expandable<Stripe.Ref.File> public var logo: String?
                /// A CSS hex color value representing the primary branding color for this account.
                public var primaryColor: String?
                /// A CSS hex color value representing the secondary branding color for this account.
                public var secondaryColor: String?

                public init(
                    icon: String? = nil,
                    logo: String? = nil,
                    primaryColor: String? = nil,
                    secondaryColor: String? = nil
                ) {
                    self._icon = Expandable(id: icon)
                    self._logo = Expandable(id: logo)
                    self.primaryColor = primaryColor
                    self.secondaryColor = secondaryColor
                }
            }

            public struct CardIssuing: Codable, Hashable, Sendable {
                public var tosAcceptance: TosAcceptance?

                public init(
                    tosAcceptance: TosAcceptance? = nil
                ) {
                    self.tosAcceptance = tosAcceptance
                }

                public struct TosAcceptance: Codable, Hashable, Sendable {
                    /// The Unix timestamp marking when the account representative accepted the service agreement.
                    public var date: Int?
                    /// The IP address from which the account representative accepted the service agreement.
                    public var ip: String?
                    /// The user agent of the browser from which the account representative accepted the service agreement.
                    public var userAgent: String?

                    public init(
                        date: Int? = nil,
                        ip: String? = nil,
                        userAgent: String? = nil
                    ) {
                        self.date = date
                        self.ip = ip
                        self.userAgent = userAgent
                    }
                }
            }

            public struct CardPayments: Codable, Hashable, Sendable {
                public var declineOn: DeclineOn?
                /// The default text that appears on credit card statements when a charge is made.
                public var statementDescriptorPrefix: String?
                /// The Kana variation of the default text that appears on credit card statements when a charge is made (Japan only).
                public var statementDescriptorPrefixKana: String?
                /// The Kanji variation of the default text that appears on credit card statements when a charge is made (Japan only).
                public var statementDescriptorPrefixKanji: String?

                public init(
                    declineOn: DeclineOn? = nil,
                    statementDescriptorPrefix: String? = nil,
                    statementDescriptorPrefixKana: String? = nil,
                    statementDescriptorPrefixKanji: String? = nil
                ) {
                    self.declineOn = declineOn
                    self.statementDescriptorPrefix = statementDescriptorPrefix
                    self.statementDescriptorPrefixKana = statementDescriptorPrefixKana
                    self.statementDescriptorPrefixKanji = statementDescriptorPrefixKanji
                }

                public struct DeclineOn: Codable, Hashable, Sendable {
                    /// Whether Stripe automatically declines charges with an incorrect ZIP or postal code.
                    public var avsFailure: Bool?
                    /// Whether Stripe automatically declines charges with an incorrect CVC.
                    public var cvcFailure: Bool?

                    public init(
                        avsFailure: Bool? = nil,
                        cvcFailure: Bool? = nil
                    ) {
                        self.avsFailure = avsFailure
                        self.cvcFailure = cvcFailure
                    }
                }
            }

            public struct Dashboard: Codable, Hashable, Sendable {
                /// The display name for this account.
                public var displayName: String?
                /// The timezone used in the Stripe Dashboard for this account.
                public var timezone: String?

                public init(
                    displayName: String? = nil,
                    timezone: String? = nil
                ) {
                    self.displayName = displayName
                    self.timezone = timezone
                }
            }

            public struct Invoices: Codable, Hashable, Sendable {
                /// The list of default Account Tax IDs to automatically include on invoices.
                @ExpandableCollection<Stripe.Ref.TaxId> public var defaultAccountTaxIds: [String]?
                /// Whether to save the payment method after a payment is completed for a one-time invoice or a subscription invoice when.
                public var hostedPaymentMethodSave: HostedPaymentMethodSave?

                public init(
                    defaultAccountTaxIds: [String]? = nil,
                    hostedPaymentMethodSave: HostedPaymentMethodSave? = nil
                ) {
                    self._defaultAccountTaxIds = ExpandableCollection(ids: defaultAccountTaxIds)
                    self.hostedPaymentMethodSave = hostedPaymentMethodSave
                }

                /// Whether to save the payment method after a payment is completed for a one-time invoice or a subscription invoice when.
                public enum HostedPaymentMethodSave: String, Codable, Hashable, Sendable {
                    case always
                    case never
                    case offer
                }
            }

            public struct Payments: Codable, Hashable, Sendable {
                /// The default text that appears on credit card statements when a charge is made.
                public var statementDescriptor: String?
                /// The Kana variation of `statement_descriptor` used for charges in Japan.
                public var statementDescriptorKana: String?
                /// The Kanji variation of `statement_descriptor` used for charges in Japan.
                public var statementDescriptorKanji: String?
                /// The Kana variation of `statement_descriptor_prefix` used for card charges in Japan.
                public var statementDescriptorPrefixKana: String?
                /// The Kanji variation of `statement_descriptor_prefix` used for card charges in Japan.
                public var statementDescriptorPrefixKanji: String?

                public init(
                    statementDescriptor: String? = nil,
                    statementDescriptorKana: String? = nil,
                    statementDescriptorKanji: String? = nil,
                    statementDescriptorPrefixKana: String? = nil,
                    statementDescriptorPrefixKanji: String? = nil
                ) {
                    self.statementDescriptor = statementDescriptor
                    self.statementDescriptorKana = statementDescriptorKana
                    self.statementDescriptorKanji = statementDescriptorKanji
                    self.statementDescriptorPrefixKana = statementDescriptorPrefixKana
                    self.statementDescriptorPrefixKanji = statementDescriptorPrefixKanji
                }
            }

            public struct Payouts: Codable, Hashable, Sendable {
                /// A Boolean indicating if Stripe should try to reclaim negative balances from an attached bank account.
                public var debitNegativeBalances: Bool?
                public var schedule: Schedule?
                /// The text that appears on the bank account statement for payouts.
                public var statementDescriptor: String?

                public init(
                    debitNegativeBalances: Bool? = nil,
                    schedule: Schedule? = nil,
                    statementDescriptor: String? = nil
                ) {
                    self.debitNegativeBalances = debitNegativeBalances
                    self.schedule = schedule
                    self.statementDescriptor = statementDescriptor
                }

                public struct Schedule: Codable, Hashable, Sendable {
                    /// The number of days charges for the account will be held before being paid out.
                    public var delayDays: Int?
                    /// How frequently funds will be paid out.
                    public var interval: String?
                    /// The day of the month funds will be paid out.
                    public var monthlyAnchor: Int?
                    /// The days of the month funds will be paid out.
                    public var monthlyPayoutDays: [Int]?
                    /// The day of the week funds will be paid out, of the style 'monday', 'tuesday', etc.
                    public var weeklyAnchor: String?
                    /// The days of the week when available funds are paid out, specified as an array, for example, [`monday`, `tuesday`].
                    public var weeklyPayoutDays: [WeeklyPayoutDays]?

                    public init(
                        delayDays: Int? = nil,
                        interval: String? = nil,
                        monthlyAnchor: Int? = nil,
                        monthlyPayoutDays: [Int]? = nil,
                        weeklyAnchor: String? = nil,
                        weeklyPayoutDays: [WeeklyPayoutDays]? = nil
                    ) {
                        self.delayDays = delayDays
                        self.interval = interval
                        self.monthlyAnchor = monthlyAnchor
                        self.monthlyPayoutDays = monthlyPayoutDays
                        self.weeklyAnchor = weeklyAnchor
                        self.weeklyPayoutDays = weeklyPayoutDays
                    }

                    public enum WeeklyPayoutDays: String, Codable, Hashable, Sendable {
                        case friday
                        case monday
                        case thursday
                        case tuesday
                        case wednesday
                    }
                }
            }

            public struct PaypayPayments: Codable, Hashable, Sendable {
                /// Additional files that are required to support the onboarding process of your business.
                public var additionalFiles: [String]?
                /// The type of goods your business sells.
                public var goodsType: GoodsType?
                public var site: Site?

                public init(
                    additionalFiles: [String]? = nil,
                    goodsType: GoodsType? = nil,
                    site: Site? = nil
                ) {
                    self.additionalFiles = additionalFiles
                    self.goodsType = goodsType
                    self.site = site
                }

                /// The type of goods your business sells.
                public enum GoodsType: String, Codable, Hashable, Sendable {
                    case digitalContent = "digital_content"
                    case other
                }

                public struct Site: Codable, Hashable, Sendable {
                    public var accessible: Accessible?
                    public var inDevelopment: InDevelopment?
                    public var restricted: Restricted?
                    /// The status of your business's website.
                    public var `type`: Type?

                    public init(
                        accessible: Accessible? = nil,
                        inDevelopment: InDevelopment? = nil,
                        restricted: Restricted? = nil,
                        `type`: Type? = nil
                    ) {
                        self.accessible = accessible
                        self.inDevelopment = inDevelopment
                        self.restricted = restricted
                        self.`type` = `type`
                    }

                    /// The status of your business's website.
                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case accessible
                        case inDevelopment = "in_development"
                        case restricted
                    }

                    public struct Accessible: Codable, Hashable, Sendable {
                        public init() {}
                    }

                    public struct InDevelopment: Codable, Hashable, Sendable {
                        /// Field to indicate that the website password has been provided.
                        public var passwordProvided: Bool?
                        /// The username needed to access your business's website.
                        public var username: String?

                        public init(
                            passwordProvided: Bool? = nil,
                            username: String? = nil
                        ) {
                            self.passwordProvided = passwordProvided
                            self.username = username
                        }
                    }

                    public struct Restricted: Codable, Hashable, Sendable {
                        /// File explaining the payment flow for your business.
                        public var paymentFlowFile: String?

                        public init(
                            paymentFlowFile: String? = nil
                        ) {
                            self.paymentFlowFile = paymentFlowFile
                        }
                    }
                }
            }

            public struct SepaDebitPayments: Codable, Hashable, Sendable {
                /// SEPA creditor identifier that identifies the company making the payment.
                public var creditorId: String?

                public init(
                    creditorId: String? = nil
                ) {
                    self.creditorId = creditorId
                }
            }

            public struct Treasury: Codable, Hashable, Sendable {
                public var tosAcceptance: TosAcceptance?

                public init(
                    tosAcceptance: TosAcceptance? = nil
                ) {
                    self.tosAcceptance = tosAcceptance
                }

                public struct TosAcceptance: Codable, Hashable, Sendable {
                    /// The Unix timestamp marking when the account representative accepted the service agreement.
                    public var date: Int?
                    /// The IP address from which the account representative accepted the service agreement.
                    public var ip: String?
                    /// The user agent of the browser from which the account representative accepted the service agreement.
                    public var userAgent: String?

                    public init(
                        date: Int? = nil,
                        ip: String? = nil,
                        userAgent: String? = nil
                    ) {
                        self.date = date
                        self.ip = ip
                        self.userAgent = userAgent
                    }
                }
            }
        }

        public struct TosAcceptance: Codable, Hashable, Sendable {
            /// The Unix timestamp marking when the account representative accepted their service agreement.
            public var date: Date?
            /// The IP address from which the account representative accepted their service agreement.
            public var ip: String?
            /// The user's service agreement type.
            public var serviceAgreement: String?
            /// The user agent of the browser from which the account representative accepted their service agreement.
            public var userAgent: String?

            public init(
                date: Date? = nil,
                ip: String? = nil,
                serviceAgreement: String? = nil,
                userAgent: String? = nil
            ) {
                self.date = date
                self.ip = ip
                self.serviceAgreement = serviceAgreement
                self.userAgent = userAgent
            }
        }
    }
}

extension Stripe.Ref.Account: Stripe.ResourceReference {
    public typealias Model = Stripe.Connect.Account
}
