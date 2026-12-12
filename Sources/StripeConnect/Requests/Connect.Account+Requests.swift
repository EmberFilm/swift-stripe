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

extension Stripe.Connect.Account {
    public enum Create {}
    public enum Delete {}
    public enum List {}
    public enum Reject {}
    public enum Retrieve {}
    public enum RetrieveCurrent {}
    public enum Unreject {}
    public enum Update {}
}

// POST /v1/accounts
extension Stripe.Connect.Account.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// An account token, used to securely provide details to the account.
        public var accountToken: String?
        /// Business information about the account.
        public var businessProfile: BusinessProfile?
        /// The business type.
        public var businessType: BusinessType?
        /// Each key of the dictionary represents a capability, and each capability maps to its settings (for example, whether it.
        public var capabilities: Capabilities?
        /// Information about the company or business.
        public var company: Company?
        /// Configures the account's Dashboard access, loss liability, requirements collection, and Stripe fee responsibility.
        public var controller: Controller?
        /// The country in which the account holder resides, or in which the business is legally established.
        public var country: String?
        /// Three-letter ISO currency code representing the default currency for the account.
        public var defaultCurrency: Stripe.Currency?
        /// Documents that may be submitted to satisfy various informational requests.
        public var documents: Documents?
        /// The email address of the account holder.
        public var email: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A card or bank account to attach to the account for receiving payouts (you won’t be able to use it for top-ups).
        public var externalAccount: String?
        /// A hash of account group type to tokens.
        public var groups: Groups?
        /// Information about the person represented by the account.
        public var individual: Individual?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// Options for customizing how the account functions within Stripe.
        public var settings: Settings?
        /// Details on the account's acceptance of the Stripe Services Agreement.
        public var tosAcceptance: TosAcceptance?
        /// The `type` parameter is deprecated.
        public var `type`: Type?

        public init(
            accountToken: String? = nil,
            businessProfile: BusinessProfile? = nil,
            businessType: BusinessType? = nil,
            capabilities: Capabilities? = nil,
            company: Company? = nil,
            controller: Controller? = nil,
            country: String? = nil,
            defaultCurrency: Stripe.Currency? = nil,
            documents: Documents? = nil,
            email: String? = nil,
            expand: [String]? = nil,
            externalAccount: String? = nil,
            groups: Groups? = nil,
            individual: Individual? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            settings: Settings? = nil,
            tosAcceptance: TosAcceptance? = nil,
            `type`: Type? = nil
        ) {
            self.accountToken = accountToken
            self.businessProfile = businessProfile
            self.businessType = businessType
            self.capabilities = capabilities
            self.company = company
            self.controller = controller
            self.country = country
            self.defaultCurrency = defaultCurrency
            self.documents = documents
            self.email = email
            self.expand = expand
            self.externalAccount = externalAccount
            self.groups = groups
            self.individual = individual
            self.metadata = metadata
            self.settings = settings
            self.tosAcceptance = tosAcceptance
            self.`type` = `type`
        }

        public enum BusinessType: String, Codable, Hashable, Sendable {
            case company
            case governmentEntity = "government_entity"
            case individual
            case nonProfit = "non_profit"
        }

        public enum `Type`: String, Codable, Hashable, Sendable {
            case custom
            case express
            case standard
        }

        /// Business information about the account.
        public struct BusinessProfile: Codable, Hashable, Sendable {
            /// The applicant's gross annual revenue for its preceding fiscal year.
            public var annualRevenue: AnnualRevenue?
            /// An estimated upper bound of employees, contractors, vendors, etc.
            public var estimatedWorkerCount: Int?
            /// The merchant category code for the account.
            public var mcc: String?
            /// Whether the business is a minority-owned, women-owned, and/or LGBTQI+ -owned business.
            public var minorityOwnedBusinessDesignation: [MinorityOwnedBusinessDesignation]?
            /// An estimate of the monthly revenue of the business.
            public var monthlyEstimatedRevenue: MonthlyEstimatedRevenue?
            /// The customer-facing business name.
            public var name: String?
            /// Internal-only description of the product sold by, or service provided by, the business.
            public var productDescription: String?
            /// A link to the business's publicly available terms related to the Specified Commercial Transaction Act.
            public var specifiedCommercialTransactionsActUrl: String?
            /// A publicly available mailing address for sending support issues to.
            public var supportAddress: SupportAddress?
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
                supportAddress: SupportAddress? = nil,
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

            /// The applicant's gross annual revenue for its preceding fiscal year.
            public struct AnnualRevenue: Codable, Hashable, Sendable {
                /// A non-negative integer representing the amount in the smallest currency unit.
                public var amount: Int
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Stripe.Currency
                /// The close-out date of the preceding fiscal year in ISO 8601 format.
                public var fiscalYearEnd: String

                public init(
                    amount: Int,
                    currency: Stripe.Currency,
                    fiscalYearEnd: String
                ) {
                    self.amount = amount
                    self.currency = currency
                    self.fiscalYearEnd = fiscalYearEnd
                }
            }

            /// An estimate of the monthly revenue of the business.
            public struct MonthlyEstimatedRevenue: Codable, Hashable, Sendable {
                /// A non-negative integer representing how much to charge in the smallest currency unit.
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

            /// A publicly available mailing address for sending support issues to.
            public struct SupportAddress: Codable, Hashable, Sendable {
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

        /// Each key of the dictionary represents a capability, and each capability maps to its settings (for example, whether it.
        public struct Capabilities: Codable, Hashable, Sendable {
            /// The acss_debit_payments capability.
            public var acssDebitPayments: AcssDebitPayments?
            /// The affirm_payments capability.
            public var affirmPayments: AffirmPayments?
            /// The afterpay_clearpay_payments capability.
            public var afterpayClearpayPayments: AfterpayClearpayPayments?
            /// The alma_payments capability.
            public var almaPayments: AlmaPayments?
            /// The amazon_pay_payments capability.
            public var amazonPayPayments: AmazonPayPayments?
            /// The app_distribution capability.
            public var appDistribution: AppDistribution?
            /// The au_becs_debit_payments capability.
            public var auBecsDebitPayments: AuBecsDebitPayments?
            /// The bacs_debit_payments capability.
            public var bacsDebitPayments: BacsDebitPayments?
            /// The bancontact_payments capability.
            public var bancontactPayments: BancontactPayments?
            /// The bank_transfer_payments capability.
            public var bankTransferPayments: BankTransferPayments?
            /// The billie_payments capability.
            public var billiePayments: BilliePayments?
            /// The bizum_payments capability.
            public var bizumPayments: BizumPayments?
            /// The blik_payments capability.
            public var blikPayments: BlikPayments?
            /// The blik_recurring_payments capability.
            public var blikRecurringPayments: BlikRecurringPayments?
            /// The boleto_payments capability.
            public var boletoPayments: BoletoPayments?
            /// The card_issuing capability.
            public var cardIssuing: CardIssuing?
            /// The card_payments capability.
            public var cardPayments: CardPayments?
            /// The cartes_bancaires_payments capability.
            public var cartesBancairesPayments: CartesBancairesPayments?
            /// The cashapp_payments capability.
            public var cashappPayments: CashappPayments?
            /// The crypto_payments capability.
            public var cryptoPayments: CryptoPayments?
            /// The eps_payments capability.
            public var epsPayments: EpsPayments?
            /// The fpx_payments capability.
            public var fpxPayments: FpxPayments?
            /// The gb_bank_transfer_payments capability.
            public var gbBankTransferPayments: GbBankTransferPayments?
            /// The giropay_payments capability.
            public var giropayPayments: GiropayPayments?
            /// The grabpay_payments capability.
            public var grabpayPayments: GrabpayPayments?
            /// The ideal_payments capability.
            public var idealPayments: IdealPayments?
            /// The india_international_payments capability.
            public var indiaInternationalPayments: IndiaInternationalPayments?
            /// The jcb_payments capability.
            public var jcbPayments: JcbPayments?
            /// The jp_bank_transfer_payments capability.
            public var jpBankTransferPayments: JpBankTransferPayments?
            /// The kakao_pay_payments capability.
            public var kakaoPayPayments: KakaoPayPayments?
            /// The klarna_payments capability.
            public var klarnaPayments: KlarnaPayments?
            /// The konbini_payments capability.
            public var konbiniPayments: KonbiniPayments?
            /// The kr_card_payments capability.
            public var krCardPayments: KrCardPayments?
            /// The legacy_payments capability.
            public var legacyPayments: LegacyPayments?
            /// The link_payments capability.
            public var linkPayments: LinkPayments?
            /// The mb_way_payments capability.
            public var mbWayPayments: MbWayPayments?
            /// The mobilepay_payments capability.
            public var mobilepayPayments: MobilepayPayments?
            /// The multibanco_payments capability.
            public var multibancoPayments: MultibancoPayments?
            /// The mx_bank_transfer_payments capability.
            public var mxBankTransferPayments: MxBankTransferPayments?
            /// The naver_pay_payments capability.
            public var naverPayPayments: NaverPayPayments?
            /// The nz_bank_account_becs_debit_payments capability.
            public var nzBankAccountBecsDebitPayments: NzBankAccountBecsDebitPayments?
            /// The oxxo_payments capability.
            public var oxxoPayments: OxxoPayments?
            /// The p24_payments capability.
            public var p24Payments: P24Payments?
            /// The pay_by_bank_payments capability.
            public var payByBankPayments: PayByBankPayments?
            /// The payco_payments capability.
            public var paycoPayments: PaycoPayments?
            /// The paynow_payments capability.
            public var paynowPayments: PaynowPayments?
            /// The paypay_payments capability.
            public var paypayPayments: PaypayPayments?
            /// The payto_payments capability.
            public var paytoPayments: PaytoPayments?
            /// The pix_payments capability.
            public var pixPayments: PixPayments?
            /// The promptpay_payments capability.
            public var promptpayPayments: PromptpayPayments?
            /// The revolut_pay_payments capability.
            public var revolutPayPayments: RevolutPayPayments?
            /// The samsung_pay_payments capability.
            public var samsungPayPayments: SamsungPayPayments?
            /// The satispay_payments capability.
            public var satispayPayments: SatispayPayments?
            /// The scalapay_payments capability.
            public var scalapayPayments: ScalapayPayments?
            /// The sepa_bank_transfer_payments capability.
            public var sepaBankTransferPayments: SepaBankTransferPayments?
            /// The sepa_debit_payments capability.
            public var sepaDebitPayments: SepaDebitPayments?
            /// The sequra_payments capability.
            public var sequraPayments: SequraPayments?
            /// The sofort_payments capability.
            public var sofortPayments: SofortPayments?
            /// The sunbit_payments capability.
            public var sunbitPayments: SunbitPayments?
            /// The swish_payments capability.
            public var swishPayments: SwishPayments?
            /// The tax_reporting_us_1099_k capability.
            public var taxReportingUs1099K: TaxReportingUs1099K?
            /// The tax_reporting_us_1099_misc capability.
            public var taxReportingUs1099Misc: TaxReportingUs1099Misc?
            /// The transfers capability.
            public var transfers: Transfers?
            /// The treasury capability.
            public var treasury: Treasury?
            /// The twint_payments capability.
            public var twintPayments: TwintPayments?
            /// The upi_payments capability.
            public var upiPayments: UpiPayments?
            /// The us_bank_account_ach_payments capability.
            public var usBankAccountAchPayments: UsBankAccountAchPayments?
            /// The us_bank_transfer_payments capability.
            public var usBankTransferPayments: UsBankTransferPayments?
            /// The wero_payments capability.
            public var weroPayments: WeroPayments?
            /// The zip_payments capability.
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

            /// The acss_debit_payments capability.
            public struct AcssDebitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The affirm_payments capability.
            public struct AffirmPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The afterpay_clearpay_payments capability.
            public struct AfterpayClearpayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The alma_payments capability.
            public struct AlmaPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The amazon_pay_payments capability.
            public struct AmazonPayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The app_distribution capability.
            public struct AppDistribution: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The au_becs_debit_payments capability.
            public struct AuBecsDebitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The bacs_debit_payments capability.
            public struct BacsDebitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The bancontact_payments capability.
            public struct BancontactPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The bank_transfer_payments capability.
            public struct BankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The billie_payments capability.
            public struct BilliePayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The bizum_payments capability.
            public struct BizumPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The blik_payments capability.
            public struct BlikPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The blik_recurring_payments capability.
            public struct BlikRecurringPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The boleto_payments capability.
            public struct BoletoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The card_issuing capability.
            public struct CardIssuing: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The card_payments capability.
            public struct CardPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The cartes_bancaires_payments capability.
            public struct CartesBancairesPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The cashapp_payments capability.
            public struct CashappPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The crypto_payments capability.
            public struct CryptoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The eps_payments capability.
            public struct EpsPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The fpx_payments capability.
            public struct FpxPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The gb_bank_transfer_payments capability.
            public struct GbBankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The giropay_payments capability.
            public struct GiropayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The grabpay_payments capability.
            public struct GrabpayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The ideal_payments capability.
            public struct IdealPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The india_international_payments capability.
            public struct IndiaInternationalPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The jcb_payments capability.
            public struct JcbPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The jp_bank_transfer_payments capability.
            public struct JpBankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The kakao_pay_payments capability.
            public struct KakaoPayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The klarna_payments capability.
            public struct KlarnaPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The konbini_payments capability.
            public struct KonbiniPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The kr_card_payments capability.
            public struct KrCardPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The legacy_payments capability.
            public struct LegacyPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The link_payments capability.
            public struct LinkPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The mb_way_payments capability.
            public struct MbWayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The mobilepay_payments capability.
            public struct MobilepayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The multibanco_payments capability.
            public struct MultibancoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The mx_bank_transfer_payments capability.
            public struct MxBankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The naver_pay_payments capability.
            public struct NaverPayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The nz_bank_account_becs_debit_payments capability.
            public struct NzBankAccountBecsDebitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The oxxo_payments capability.
            public struct OxxoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The p24_payments capability.
            public struct P24Payments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The pay_by_bank_payments capability.
            public struct PayByBankPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The payco_payments capability.
            public struct PaycoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The paynow_payments capability.
            public struct PaynowPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The paypay_payments capability.
            public struct PaypayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The payto_payments capability.
            public struct PaytoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The pix_payments capability.
            public struct PixPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The promptpay_payments capability.
            public struct PromptpayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The revolut_pay_payments capability.
            public struct RevolutPayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The samsung_pay_payments capability.
            public struct SamsungPayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The satispay_payments capability.
            public struct SatispayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The scalapay_payments capability.
            public struct ScalapayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The sepa_bank_transfer_payments capability.
            public struct SepaBankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The sepa_debit_payments capability.
            public struct SepaDebitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The sequra_payments capability.
            public struct SequraPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The sofort_payments capability.
            public struct SofortPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The sunbit_payments capability.
            public struct SunbitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The swish_payments capability.
            public struct SwishPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The tax_reporting_us_1099_k capability.
            public struct TaxReportingUs1099K: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The tax_reporting_us_1099_misc capability.
            public struct TaxReportingUs1099Misc: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The transfers capability.
            public struct Transfers: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The treasury capability.
            public struct Treasury: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The twint_payments capability.
            public struct TwintPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The upi_payments capability.
            public struct UpiPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The us_bank_account_ach_payments capability.
            public struct UsBankAccountAchPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The us_bank_transfer_payments capability.
            public struct UsBankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The wero_payments capability.
            public struct WeroPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The zip_payments capability.
            public struct ZipPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }
        }

        /// Information about the company or business.
        public struct Company: Codable, Hashable, Sendable {
            /// The company's primary address.
            public var address: Address?
            /// The Kana variation of the company's primary address (Japan only).
            public var addressKana: AddressKana?
            /// The Kanji variation of the company's primary address (Japan only).
            public var addressKanji: AddressKanji?
            /// The location where the business is administered.
            public var administrativeAddress: AdministrativeAddress?
            /// Whether the company's directors have been provided.
            public var directorsProvided: Bool?
            /// This hash is used to attest that the directors information provided to Stripe is both current and correct.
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
            /// A location where the business has a meaningful physical operating presence.
            public var physicalAddress: PhysicalAddress?
            /// The primary location where the business conducts operations.
            public var principalPlaceOfBusiness: PrincipalPlaceOfBusiness?
            /// When the business was incorporated or registered.
            public var registrationDate: Stripe.Clearable<RegistrationDate>?
            /// The identification number given to a company when it is registered or incorporated, if distinct from the.
            public var registrationNumber: String?
            /// This hash is used to attest that the representative is authorized to act as the representative of their legal entity.
            public var representativeDeclaration: RepresentativeDeclaration?
            /// The category identifying the legal structure of the company or legal entity.
            public var structure: Structure?
            /// The business ID number of the company, as appropriate for the company’s country.
            public var taxId: String?
            /// The jurisdiction in which the `tax_id` is registered (Germany-based companies only).
            public var taxIdRegistrar: String?
            /// The VAT number of the company.
            public var vatId: String?
            /// Information on the verification state of the company.
            public var verification: Verification?

            public init(
                address: Address? = nil,
                addressKana: AddressKana? = nil,
                addressKanji: AddressKanji? = nil,
                administrativeAddress: AdministrativeAddress? = nil,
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
                physicalAddress: PhysicalAddress? = nil,
                principalPlaceOfBusiness: PrincipalPlaceOfBusiness? = nil,
                registrationDate: Stripe.Clearable<RegistrationDate>? = nil,
                registrationNumber: String? = nil,
                representativeDeclaration: RepresentativeDeclaration? = nil,
                structure: Structure? = nil,
                taxId: String? = nil,
                taxIdRegistrar: String? = nil,
                vatId: String? = nil,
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
                self.registrationNumber = registrationNumber
                self.representativeDeclaration = representativeDeclaration
                self.structure = structure
                self.taxId = taxId
                self.taxIdRegistrar = taxIdRegistrar
                self.vatId = vatId
                self.verification = verification
            }

            public enum OwnershipExemptionReason: String, Codable, Hashable, Sendable {
                case value = ""
                case qualifiedEntityExceedsOwnershipThreshold = "qualified_entity_exceeds_ownership_threshold"
                case qualifiesAsFinancialInstitution = "qualifies_as_financial_institution"
            }

            public enum Structure: String, Codable, Hashable, Sendable {
                case value = ""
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

            /// The company's primary address.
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

            /// The Kana variation of the company's primary address (Japan only).
            public struct AddressKana: Codable, Hashable, Sendable {
                /// City or ward.
                public var city: String?
                /// Two-letter country code (ISO 3166-1 alpha-2).
                public var country: String?
                /// Block or building number.
                public var line1: String?
                /// Building details.
                public var line2: String?
                /// Postal code.
                public var postalCode: String?
                /// Prefecture.
                public var state: String?
                /// Town or cho-me.
                public var town: String?

                public init(
                    city: String? = nil,
                    country: String? = nil,
                    line1: String? = nil,
                    line2: String? = nil,
                    postalCode: String? = nil,
                    state: String? = nil,
                    town: String? = nil
                ) {
                    self.city = city
                    self.country = country
                    self.line1 = line1
                    self.line2 = line2
                    self.postalCode = postalCode
                    self.state = state
                    self.town = town
                }
            }

            /// The Kanji variation of the company's primary address (Japan only).
            public struct AddressKanji: Codable, Hashable, Sendable {
                /// City or ward.
                public var city: String?
                /// Two-letter country code (ISO 3166-1 alpha-2).
                public var country: String?
                /// Block or building number.
                public var line1: String?
                /// Building details.
                public var line2: String?
                /// Postal code.
                public var postalCode: String?
                /// Prefecture.
                public var state: String?
                /// Town or cho-me.
                public var town: String?

                public init(
                    city: String? = nil,
                    country: String? = nil,
                    line1: String? = nil,
                    line2: String? = nil,
                    postalCode: String? = nil,
                    state: String? = nil,
                    town: String? = nil
                ) {
                    self.city = city
                    self.country = country
                    self.line1 = line1
                    self.line2 = line2
                    self.postalCode = postalCode
                    self.state = state
                    self.town = town
                }
            }

            /// The location where the business is administered.
            public struct AdministrativeAddress: Codable, Hashable, Sendable {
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

            /// This hash is used to attest that the directors information provided to Stripe is both current and correct.
            public struct DirectorshipDeclaration: Codable, Hashable, Sendable {
                /// The Unix timestamp marking when the directorship declaration attestation was made.
                public var date: Date?
                /// The IP address from which the directorship declaration attestation was made.
                public var ip: String?
                /// The user agent of the browser from which the directorship declaration attestation was made.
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

            /// This hash is used to attest that the beneficial owner information provided to Stripe is both current and correct.
            public struct OwnershipDeclaration: Codable, Hashable, Sendable {
                /// The Unix timestamp marking when the beneficial owner attestation was made.
                public var date: Date?
                /// The IP address from which the beneficial owner attestation was made.
                public var ip: String?
                /// The user agent of the browser from which the beneficial owner attestation was made.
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

            /// A location where the business has a meaningful physical operating presence.
            public struct PhysicalAddress: Codable, Hashable, Sendable {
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

            /// The primary location where the business conducts operations.
            public struct PrincipalPlaceOfBusiness: Codable, Hashable, Sendable {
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

            public struct RegistrationDate: Codable, Hashable, Sendable {
                /// The day of registration, between 1 and 31.
                public var day: Int
                /// The month of registration, between 1 and 12.
                public var month: Int
                /// The four-digit year of registration.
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

            /// This hash is used to attest that the representative is authorized to act as the representative of their legal entity.
            public struct RepresentativeDeclaration: Codable, Hashable, Sendable {
                /// The Unix timestamp marking when the representative declaration attestation was made.
                public var date: Date?
                /// The IP address from which the representative declaration attestation was made.
                public var ip: String?
                /// The user agent of the browser from which the representative declaration attestation was made.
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

            /// Information on the verification state of the company.
            public struct Verification: Codable, Hashable, Sendable {
                /// A document verifying the business.
                public var document: Document?

                public init(
                    document: Document? = nil
                ) {
                    self.document = document
                }

                /// A document verifying the business.
                public struct Document: Codable, Hashable, Sendable {
                    /// The back of a document returned by a file upload with a `purpose` value of `additional_verification`.
                    public var back: String?
                    /// The front of a document returned by a file upload with a `purpose` value of `additional_verification`.
                    public var front: String?

                    public init(
                        back: String? = nil,
                        front: String? = nil
                    ) {
                        self.back = back
                        self.front = front
                    }
                }
            }
        }

        /// Configures the account's Dashboard access, loss liability, requirements collection, and Stripe fee responsibility.
        public struct Controller: Codable, Hashable, Sendable {
            /// A hash of configuration for who pays Stripe fees for product usage on this account.
            public var fees: Fees?
            /// A hash of configuration for products that have negative balance liability, and whether Stripe or a Connect.
            public var losses: Losses?
            /// A value indicating responsibility for collecting updated information when requirements on the account are due or.
            public var requirementCollection: RequirementCollection?
            /// A hash of configuration for Stripe-hosted dashboards.
            public var stripeDashboard: StripeDashboard?

            public init(
                fees: Fees? = nil,
                losses: Losses? = nil,
                requirementCollection: RequirementCollection? = nil,
                stripeDashboard: StripeDashboard? = nil
            ) {
                self.fees = fees
                self.losses = losses
                self.requirementCollection = requirementCollection
                self.stripeDashboard = stripeDashboard
            }

            public enum RequirementCollection: String, Codable, Hashable, Sendable {
                case application
                case stripe
            }

            /// A hash of configuration for who pays Stripe fees for product usage on this account.
            public struct Fees: Codable, Hashable, Sendable {
                /// Controls who pays Stripe fees for direct charges and other pricing-control-eligible Stripe products.
                public var payer: Payer?

                public init(
                    payer: Payer? = nil
                ) {
                    self.payer = payer
                }

                public enum Payer: String, Codable, Hashable, Sendable {
                    case account
                    case application
                }
            }

            /// A hash of configuration for products that have negative balance liability, and whether Stripe or a Connect.
            public struct Losses: Codable, Hashable, Sendable {
                /// Controls who is responsible for payment-related negative balances on this account.
                public var payments: Payments?

                public init(
                    payments: Payments? = nil
                ) {
                    self.payments = payments
                }

                public enum Payments: String, Codable, Hashable, Sendable {
                    case application
                    case stripe
                }
            }

            /// A hash of configuration for Stripe-hosted dashboards.
            public struct StripeDashboard: Codable, Hashable, Sendable {
                /// Whether this account should have access to the full Stripe Dashboard (`full`), to the Express Dashboard (`express`).
                public var `type`: Type?

                public init(
                    `type`: Type? = nil
                ) {
                    self.`type` = `type`
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case express
                    case full
                    case none
                }
            }
        }

        /// Documents that may be submitted to satisfy various informational requests.
        public struct Documents: Codable, Hashable, Sendable {
            /// One or more documents that support the Bank account ownership verification requirement.
            public var bankAccountOwnershipVerification: BankAccountOwnershipVerification?
            /// One or more documents that demonstrate proof of a company's license to operate.
            public var companyLicense: CompanyLicense?
            /// One or more documents showing the company's governing document (for example, a memorandum of association.
            public var companyMemorandumOfAssociation: CompanyMemorandumOfAssociation?
            /// One or more documents showing the ministerial decree legalizing the company's establishment.
            public var companyMinisterialDecree: CompanyMinisterialDecree?
            /// One or more documents that demonstrate proof of a company's registration with the appropriate local authorities.
            public var companyRegistrationVerification: CompanyRegistrationVerification?
            /// One or more documents that demonstrate proof of a company's tax ID.
            public var companyTaxIdVerification: CompanyTaxIdVerification?
            /// One or more documents that demonstrate proof of address.
            public var proofOfAddress: ProofOfAddress?
            /// One or more documents that demonstrate proof of business presence.
            public var proofOfBusinessPresence: ProofOfBusinessPresence?
            /// One or more documents that demonstrate proof of ultimate beneficial ownership.
            public var proofOfUltimateBeneficialOwnership: ProofOfUltimateBeneficialOwnership?

            public init(
                bankAccountOwnershipVerification: BankAccountOwnershipVerification? = nil,
                companyLicense: CompanyLicense? = nil,
                companyMemorandumOfAssociation: CompanyMemorandumOfAssociation? = nil,
                companyMinisterialDecree: CompanyMinisterialDecree? = nil,
                companyRegistrationVerification: CompanyRegistrationVerification? = nil,
                companyTaxIdVerification: CompanyTaxIdVerification? = nil,
                proofOfAddress: ProofOfAddress? = nil,
                proofOfBusinessPresence: ProofOfBusinessPresence? = nil,
                proofOfUltimateBeneficialOwnership: ProofOfUltimateBeneficialOwnership? = nil
            ) {
                self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
                self.companyLicense = companyLicense
                self.companyMemorandumOfAssociation = companyMemorandumOfAssociation
                self.companyMinisterialDecree = companyMinisterialDecree
                self.companyRegistrationVerification = companyRegistrationVerification
                self.companyTaxIdVerification = companyTaxIdVerification
                self.proofOfAddress = proofOfAddress
                self.proofOfBusinessPresence = proofOfBusinessPresence
                self.proofOfUltimateBeneficialOwnership = proofOfUltimateBeneficialOwnership
            }

            /// One or more documents that support the Bank account ownership verification requirement.
            public struct BankAccountOwnershipVerification: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents that demonstrate proof of a company's license to operate.
            public struct CompanyLicense: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents showing the company's governing document (for example, a memorandum of association.
            public struct CompanyMemorandumOfAssociation: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents showing the ministerial decree legalizing the company's establishment.
            public struct CompanyMinisterialDecree: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents that demonstrate proof of a company's registration with the appropriate local authorities.
            public struct CompanyRegistrationVerification: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents that demonstrate proof of a company's tax ID.
            public struct CompanyTaxIdVerification: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents that demonstrate proof of address.
            public struct ProofOfAddress: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents that demonstrate proof of business presence.
            public struct ProofOfBusinessPresence: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents that demonstrate proof of ultimate beneficial ownership.
            public struct ProofOfUltimateBeneficialOwnership: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?
                /// Information regarding the person signing the document if applicable.
                public var signer: Signer?

                public init(
                    files: [String]? = nil,
                    signer: Signer? = nil
                ) {
                    self.files = files
                    self.signer = signer
                }

                /// Information regarding the person signing the document if applicable.
                public struct Signer: Codable, Hashable, Sendable {
                    /// The token of the person signing the document, if applicable.
                    public var person: String?

                    public init(
                        person: String? = nil
                    ) {
                        self.person = person
                    }
                }
            }
        }

        /// A hash of account group type to tokens.
        public struct Groups: Codable, Hashable, Sendable {
            /// The group the account is in to determine their payments pricing, and null if the account is on customized pricing.
            public var paymentsPricing: String?

            public init(
                paymentsPricing: String? = nil
            ) {
                self.paymentsPricing = paymentsPricing
            }
        }

        /// Information about the person represented by the account.
        public struct Individual: Codable, Hashable, Sendable {
            /// The individual's primary address.
            public var address: Address?
            /// The Kana variation of the individual's primary address (Japan only).
            public var addressKana: AddressKana?
            /// The Kanji variation of the individual's primary address (Japan only).
            public var addressKanji: AddressKanji?
            /// The individual's date of birth.
            public var dob: Stripe.Clearable<Dob>?
            /// The individual's email address.
            public var email: String?
            /// The individual's first name.
            public var firstName: String?
            /// The Kana variation of the individual's first name (Japan only).
            public var firstNameKana: String?
            /// The Kanji variation of the individual's first name (Japan only).
            public var firstNameKanji: String?
            /// A list of alternate names or aliases that the individual is known by.
            public var fullNameAliases: Stripe.Clearable<[String]>?
            /// The individual's gender.
            public var gender: String?
            /// The government-issued ID number of the individual, as appropriate for the representative's country.
            public var idNumber: String?
            /// The government-issued secondary ID number of the individual, as appropriate for the representative's country, will be.
            public var idNumberSecondary: String?
            /// The individual's last name.
            public var lastName: String?
            /// The Kana variation of the individual's last name (Japan only).
            public var lastNameKana: String?
            /// The Kanji variation of the individual's last name (Japan only).
            public var lastNameKanji: String?
            /// The individual's maiden name.
            public var maidenName: String?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: Stripe.Clearable<[String: String]>?
            /// The individual's phone number.
            public var phone: String?
            /// Indicates if the person or any of their representatives, family members, or other closely related persons, declares.
            public var politicalExposure: PoliticalExposure?
            /// The individual's registered address.
            public var registeredAddress: RegisteredAddress?
            /// Describes the person’s relationship to the account.
            public var relationship: Relationship?
            /// The last four digits of the individual's Social Security Number (U.S.
            public var ssnLast4: String?
            /// The individual's verification document information.
            public var verification: Verification?

            public init(
                address: Address? = nil,
                addressKana: AddressKana? = nil,
                addressKanji: AddressKanji? = nil,
                dob: Stripe.Clearable<Dob>? = nil,
                email: String? = nil,
                firstName: String? = nil,
                firstNameKana: String? = nil,
                firstNameKanji: String? = nil,
                fullNameAliases: Stripe.Clearable<[String]>? = nil,
                gender: String? = nil,
                idNumber: String? = nil,
                idNumberSecondary: String? = nil,
                lastName: String? = nil,
                lastNameKana: String? = nil,
                lastNameKanji: String? = nil,
                maidenName: String? = nil,
                metadata: Stripe.Clearable<[String: String]>? = nil,
                phone: String? = nil,
                politicalExposure: PoliticalExposure? = nil,
                registeredAddress: RegisteredAddress? = nil,
                relationship: Relationship? = nil,
                ssnLast4: String? = nil,
                verification: Verification? = nil
            ) {
                self.address = address
                self.addressKana = addressKana
                self.addressKanji = addressKanji
                self.dob = dob
                self.email = email
                self.firstName = firstName
                self.firstNameKana = firstNameKana
                self.firstNameKanji = firstNameKanji
                self.fullNameAliases = fullNameAliases
                self.gender = gender
                self.idNumber = idNumber
                self.idNumberSecondary = idNumberSecondary
                self.lastName = lastName
                self.lastNameKana = lastNameKana
                self.lastNameKanji = lastNameKanji
                self.maidenName = maidenName
                self.metadata = metadata
                self.phone = phone
                self.politicalExposure = politicalExposure
                self.registeredAddress = registeredAddress
                self.relationship = relationship
                self.ssnLast4 = ssnLast4
                self.verification = verification
            }

            public enum PoliticalExposure: String, Codable, Hashable, Sendable {
                case existing
                case none
            }

            /// The individual's primary address.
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

            /// The Kana variation of the individual's primary address (Japan only).
            public struct AddressKana: Codable, Hashable, Sendable {
                /// City or ward.
                public var city: String?
                /// Two-letter country code (ISO 3166-1 alpha-2).
                public var country: String?
                /// Block or building number.
                public var line1: String?
                /// Building details.
                public var line2: String?
                /// Postal code.
                public var postalCode: String?
                /// Prefecture.
                public var state: String?
                /// Town or cho-me.
                public var town: String?

                public init(
                    city: String? = nil,
                    country: String? = nil,
                    line1: String? = nil,
                    line2: String? = nil,
                    postalCode: String? = nil,
                    state: String? = nil,
                    town: String? = nil
                ) {
                    self.city = city
                    self.country = country
                    self.line1 = line1
                    self.line2 = line2
                    self.postalCode = postalCode
                    self.state = state
                    self.town = town
                }
            }

            /// The Kanji variation of the individual's primary address (Japan only).
            public struct AddressKanji: Codable, Hashable, Sendable {
                /// City or ward.
                public var city: String?
                /// Two-letter country code (ISO 3166-1 alpha-2).
                public var country: String?
                /// Block or building number.
                public var line1: String?
                /// Building details.
                public var line2: String?
                /// Postal code.
                public var postalCode: String?
                /// Prefecture.
                public var state: String?
                /// Town or cho-me.
                public var town: String?

                public init(
                    city: String? = nil,
                    country: String? = nil,
                    line1: String? = nil,
                    line2: String? = nil,
                    postalCode: String? = nil,
                    state: String? = nil,
                    town: String? = nil
                ) {
                    self.city = city
                    self.country = country
                    self.line1 = line1
                    self.line2 = line2
                    self.postalCode = postalCode
                    self.state = state
                    self.town = town
                }
            }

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

            /// The individual's registered address.
            public struct RegisteredAddress: Codable, Hashable, Sendable {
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

            /// Describes the person’s relationship to the account.
            public struct Relationship: Codable, Hashable, Sendable {
                /// Whether the person is a director of the account's legal entity.
                public var director: Bool?
                /// Whether the person has significant responsibility to control, manage, or direct the organization.
                public var executive: Bool?
                /// Whether the person is an owner of the account’s legal entity.
                public var owner: Bool?
                /// The percent owned by the person of the account's legal entity.
                public var percentOwnership: Stripe.Clearable<Decimal>?
                /// The person's title (e.g., CEO, Support Engineer).
                public var title: String?

                public init(
                    director: Bool? = nil,
                    executive: Bool? = nil,
                    owner: Bool? = nil,
                    percentOwnership: Stripe.Clearable<Decimal>? = nil,
                    title: String? = nil
                ) {
                    self.director = director
                    self.executive = executive
                    self.owner = owner
                    self.percentOwnership = percentOwnership
                    self.title = title
                }
            }

            /// The individual's verification document information.
            public struct Verification: Codable, Hashable, Sendable {
                /// A document showing address, either a passport, local ID card, or utility bill from a well-known utility company.
                public var additionalDocument: AdditionalDocument?
                /// An identifying document, either a passport or local ID card.
                public var document: Document?

                public init(
                    additionalDocument: AdditionalDocument? = nil,
                    document: Document? = nil
                ) {
                    self.additionalDocument = additionalDocument
                    self.document = document
                }

                /// A document showing address, either a passport, local ID card, or utility bill from a well-known utility company.
                public struct AdditionalDocument: Codable, Hashable, Sendable {
                    /// The back of an ID returned by a file upload with a `purpose` value of `identity_document`.
                    public var back: String?
                    /// The front of an ID returned by a file upload with a `purpose` value of `identity_document`.
                    public var front: String?

                    public init(
                        back: String? = nil,
                        front: String? = nil
                    ) {
                        self.back = back
                        self.front = front
                    }
                }

                /// An identifying document, either a passport or local ID card.
                public struct Document: Codable, Hashable, Sendable {
                    /// The back of an ID returned by a file upload with a `purpose` value of `identity_document`.
                    public var back: String?
                    /// The front of an ID returned by a file upload with a `purpose` value of `identity_document`.
                    public var front: String?

                    public init(
                        back: String? = nil,
                        front: String? = nil
                    ) {
                        self.back = back
                        self.front = front
                    }
                }
            }
        }

        /// Options for customizing how the account functions within Stripe.
        public struct Settings: Codable, Hashable, Sendable {
            /// Settings specific to Bacs Direct Debit.
            public var bacsDebitPayments: BacsDebitPayments?
            /// Settings used to apply the account's branding to email receipts, invoices, Checkout, and other products.
            public var branding: Branding?
            /// Settings specific to the account's use of the Card Issuing product.
            public var cardIssuing: CardIssuing?
            /// Settings specific to card charging on the account.
            public var cardPayments: CardPayments?
            /// Settings specific to the account’s use of Invoices.
            public var invoices: Invoices?
            /// Settings that apply across payment methods for charging on the account.
            public var payments: Payments?
            /// Settings specific to the account's payouts.
            public var payouts: Payouts?
            /// Settings specific to the PayPay payments method.
            public var paypayPayments: PaypayPayments?
            /// Settings specific to SEPA Direct Debit payments.
            public var sepaDebitPayments: SepaDebitPayments?
            /// Settings specific to the account's Treasury FinancialAccounts.
            public var treasury: Treasury?

            public init(
                bacsDebitPayments: BacsDebitPayments? = nil,
                branding: Branding? = nil,
                cardIssuing: CardIssuing? = nil,
                cardPayments: CardPayments? = nil,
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
                self.invoices = invoices
                self.payments = payments
                self.payouts = payouts
                self.paypayPayments = paypayPayments
                self.sepaDebitPayments = sepaDebitPayments
                self.treasury = treasury
            }

            /// Settings specific to Bacs Direct Debit.
            public struct BacsDebitPayments: Codable, Hashable, Sendable {
                /// The Bacs Direct Debit Display Name for this account.
                public var displayName: String?

                public init(
                    displayName: String? = nil
                ) {
                    self.displayName = displayName
                }
            }

            /// Settings used to apply the account's branding to email receipts, invoices, Checkout, and other products.
            public struct Branding: Codable, Hashable, Sendable {
                /// An icon for the account.
                public var icon: String?
                /// A logo for the account that will be used in Checkout instead of the icon and without the account's name next to it if.
                public var logo: String?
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
                    self.icon = icon
                    self.logo = logo
                    self.primaryColor = primaryColor
                    self.secondaryColor = secondaryColor
                }
            }

            /// Settings specific to the account's use of the Card Issuing product.
            public struct CardIssuing: Codable, Hashable, Sendable {
                /// Details on the account's acceptance of the Stripe Issuing Terms and Disclosures.
                public var tosAcceptance: TosAcceptance?

                public init(
                    tosAcceptance: TosAcceptance? = nil
                ) {
                    self.tosAcceptance = tosAcceptance
                }

                /// Details on the account's acceptance of the Stripe Issuing Terms and Disclosures.
                public struct TosAcceptance: Codable, Hashable, Sendable {
                    /// The Unix timestamp marking when the account representative accepted the service agreement.
                    public var date: Date?
                    /// The IP address from which the account representative accepted the service agreement.
                    public var ip: String?
                    /// The user agent of the browser from which the account representative accepted the service agreement.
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
            }

            /// Settings specific to card charging on the account.
            public struct CardPayments: Codable, Hashable, Sendable {
                /// Automatically declines certain charge types regardless of whether the card issuer accepted or declined the charge.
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

                /// Automatically declines certain charge types regardless of whether the card issuer accepted or declined the charge.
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

            /// Settings specific to the account’s use of Invoices.
            public struct Invoices: Codable, Hashable, Sendable {
                /// Whether to save the payment method after a payment is completed for a one-time invoice or a subscription invoice when.
                public var hostedPaymentMethodSave: HostedPaymentMethodSave?

                public init(
                    hostedPaymentMethodSave: HostedPaymentMethodSave? = nil
                ) {
                    self.hostedPaymentMethodSave = hostedPaymentMethodSave
                }

                public enum HostedPaymentMethodSave: String, Codable, Hashable, Sendable {
                    case always
                    case never
                    case offer
                }
            }

            /// Settings that apply across payment methods for charging on the account.
            public struct Payments: Codable, Hashable, Sendable {
                /// The default text that appears on statements for non-card charges outside of Japan.
                public var statementDescriptor: String?
                /// The Kana variation of `statement_descriptor` used for charges in Japan.
                public var statementDescriptorKana: String?
                /// The Kanji variation of `statement_descriptor` used for charges in Japan.
                public var statementDescriptorKanji: String?

                public init(
                    statementDescriptor: String? = nil,
                    statementDescriptorKana: String? = nil,
                    statementDescriptorKanji: String? = nil
                ) {
                    self.statementDescriptor = statementDescriptor
                    self.statementDescriptorKana = statementDescriptorKana
                    self.statementDescriptorKanji = statementDescriptorKanji
                }
            }

            /// Settings specific to the account's payouts.
            public struct Payouts: Codable, Hashable, Sendable {
                /// A Boolean indicating whether Stripe should try to reclaim negative balances from an attached bank account.
                public var debitNegativeBalances: Bool?
                /// Details on when funds from charges are available, and when they are paid out to an external account.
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

                /// Details on when funds from charges are available, and when they are paid out to an external account.
                public struct Schedule: Codable, Hashable, Sendable {
                    /// The number of days charge funds are held before being paid out.
                    public var delayDays: DelayDays?
                    /// How frequently available funds are paid out.
                    public var interval: Interval?
                    /// The day of the month when available funds are paid out, specified as a number between 1--31.
                    public var monthlyAnchor: Int?
                    /// The days of the month when available funds are paid out, specified as an array of numbers between 1--31.
                    public var monthlyPayoutDays: [Int]?
                    /// The day of the week when available funds are paid out, specified as `monday`, `tuesday`, etc.
                    public var weeklyAnchor: WeeklyAnchor?
                    /// The days of the week when available funds are paid out, specified as an array, e.g., [`monday`, `tuesday`].
                    public var weeklyPayoutDays: [WeeklyPayoutDays]?

                    public init(
                        delayDays: DelayDays? = nil,
                        interval: Interval? = nil,
                        monthlyAnchor: Int? = nil,
                        monthlyPayoutDays: [Int]? = nil,
                        weeklyAnchor: WeeklyAnchor? = nil,
                        weeklyPayoutDays: [WeeklyPayoutDays]? = nil
                    ) {
                        self.delayDays = delayDays
                        self.interval = interval
                        self.monthlyAnchor = monthlyAnchor
                        self.monthlyPayoutDays = monthlyPayoutDays
                        self.weeklyAnchor = weeklyAnchor
                        self.weeklyPayoutDays = weeklyPayoutDays
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case daily
                        case manual
                        case monthly
                        case weekly
                    }

                    public enum WeeklyAnchor: String, Codable, Hashable, Sendable {
                        case friday
                        case monday
                        case saturday
                        case sunday
                        case thursday
                        case tuesday
                        case wednesday
                    }

                    public enum WeeklyPayoutDays: String, Codable, Hashable, Sendable {
                        case friday
                        case monday
                        case thursday
                        case tuesday
                        case wednesday
                    }

                    /// The number of days charge funds are held before being paid out.
                    public enum DelayDays: Codable, Hashable, Sendable {
                        case value(Int)
                        case minimum

                        public init(from decoder: any Decoder) throws {
                            let container = try decoder.singleValueContainer()
                            if let value = try? container.decode(Int.self) {
                                self = .value(value)
                                return
                            }
                            switch try container.decode(String.self) {
                            case "minimum": self = .minimum
                            case let other: throw DecodingError.dataCorruptedError(in: container, debugDescription: "unknown keyword \(other)")
                            }
                        }

                        public func encode(to encoder: any Encoder) throws {
                            var container = encoder.singleValueContainer()
                            switch self {
                            case .value(let value): try container.encode(value)
                            case .minimum: try container.encode("minimum")
                            }
                        }
                    }
                }
            }

            /// Settings specific to the PayPay payments method.
            public struct PaypayPayments: Codable, Hashable, Sendable {
                /// Additional files that are required to support the onboarding process of your business.
                public var additionalFiles: [String]?
                /// The type of goods your business sells.
                public var goodsType: GoodsType?
                /// Details regarding your business's website.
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

                public enum GoodsType: String, Codable, Hashable, Sendable {
                    case digitalContent = "digital_content"
                    case other
                }

                /// Details regarding your business's website.
                public struct Site: Codable, Hashable, Sendable {
                    /// Additional information about your business's website.
                    public var accessible: Accessible?
                    /// Additional information about your business's website.
                    public var inDevelopment: InDevelopment?
                    /// Additional information about your business's website.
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

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case accessible
                        case inDevelopment = "in_development"
                        case restricted
                    }

                    /// Additional information about your business's website.
                    public struct Accessible: Codable, Hashable, Sendable {
                        public init() {}
                    }

                    /// Additional information about your business's website.
                    public struct InDevelopment: Codable, Hashable, Sendable {
                        /// The password needed to access your business's website.
                        public var password: String
                        /// The username needed to access your business's website.
                        public var username: String?

                        public init(
                            password: String,
                            username: String? = nil
                        ) {
                            self.password = password
                            self.username = username
                        }
                    }

                    /// Additional information about your business's website.
                    public struct Restricted: Codable, Hashable, Sendable {
                        /// The file explaining the payment flow for your business.
                        public var paymentFlowFile: String?

                        public init(
                            paymentFlowFile: String? = nil
                        ) {
                            self.paymentFlowFile = paymentFlowFile
                        }
                    }
                }
            }

            /// Settings specific to SEPA Direct Debit payments.
            public struct SepaDebitPayments: Codable, Hashable, Sendable {
                /// The business creditor id for european payments.
                public var creditorId: String?

                public init(
                    creditorId: String? = nil
                ) {
                    self.creditorId = creditorId
                }
            }

            /// Settings specific to the account's Treasury FinancialAccounts.
            public struct Treasury: Codable, Hashable, Sendable {
                /// Details on the account's acceptance of the Stripe Treasury Services Agreement.
                public var tosAcceptance: TosAcceptance?

                public init(
                    tosAcceptance: TosAcceptance? = nil
                ) {
                    self.tosAcceptance = tosAcceptance
                }

                /// Details on the account's acceptance of the Stripe Treasury Services Agreement.
                public struct TosAcceptance: Codable, Hashable, Sendable {
                    /// The Unix timestamp marking when the account representative accepted the service agreement.
                    public var date: Date?
                    /// The IP address from which the account representative accepted the service agreement.
                    public var ip: String?
                    /// The user agent of the browser from which the account representative accepted the service agreement.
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
            }
        }

        /// Details on the account's acceptance of the Stripe Services Agreement.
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

    public typealias Response = Stripe.Connect.Account
}

// DELETE /v1/accounts/{account}
extension Stripe.Connect.Account.Delete {
    public typealias Response = DeletedObject<Stripe.Connect.Account>
}

// GET /v1/accounts
extension Stripe.Connect.Account.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Only return connected accounts that were created during the given date interval.
        public var created: Stripe.RangeQuery?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            created: Stripe.RangeQuery? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil
        ) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }

    public typealias Response = Stripe.Page<Stripe.Connect.Account>
}

// POST /v1/accounts/{account}/reject
extension Stripe.Connect.Account.Reject {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Whether to pause payouts on the account as part of the rejection.
        public var payoutsAction: PayoutsAction?
        /// The reason for rejecting the account.
        public var reason: Reason

        public init(
            expand: [String]? = nil,
            payoutsAction: PayoutsAction? = nil,
            reason: Reason
        ) {
            self.expand = expand
            self.payoutsAction = payoutsAction
            self.reason = reason
        }

        public enum PayoutsAction: String, Codable, Hashable, Sendable {
            case none
            case pause
        }

        public enum Reason: String, Codable, Hashable, Sendable {
            case credit
            case fraudNoIntentToFulfill = "fraud_no_intent_to_fulfill"
            case fraudOther = "fraud_other"
            case fraudPaymentMethodCasher = "fraud_payment_method_casher"
            case fraudPaymentMethodTester = "fraud_payment_method_tester"
            case other
            case termsOfService = "terms_of_service"
        }
    }

    public typealias Response = Stripe.Connect.Account
}

// GET /v1/accounts/{account}
extension Stripe.Connect.Account.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Connect.Account
}

// GET /v1/account
extension Stripe.Connect.Account.RetrieveCurrent {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Connect.Account
}

// POST /v1/accounts/{account}/unreject
extension Stripe.Connect.Account.Unreject {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Connect.Account
}

// POST /v1/accounts/{account}
extension Stripe.Connect.Account.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// An account token, used to securely provide details to the account.
        public var accountToken: String?
        /// Business information about the account.
        public var businessProfile: BusinessProfile?
        /// The business type.
        public var businessType: BusinessType?
        /// Each key of the dictionary represents a capability, and each capability maps to its settings (for example, whether it.
        public var capabilities: Capabilities?
        /// Information about the company or business.
        public var company: Company?
        /// Three-letter ISO currency code representing the default currency for the account.
        public var defaultCurrency: Stripe.Currency?
        /// Documents that may be submitted to satisfy various informational requests.
        public var documents: Documents?
        /// The email address of the account holder.
        public var email: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A card or bank account to attach to the account for receiving payouts (you won’t be able to use it for top-ups).
        public var externalAccount: String?
        /// A hash of account group type to tokens.
        public var groups: Groups?
        /// Information about the person represented by the account.
        public var individual: Individual?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// Options for customizing how the account functions within Stripe.
        public var settings: Settings?
        /// Details on the account's acceptance of the Stripe Services Agreement.
        public var tosAcceptance: TosAcceptance?

        public init(
            accountToken: String? = nil,
            businessProfile: BusinessProfile? = nil,
            businessType: BusinessType? = nil,
            capabilities: Capabilities? = nil,
            company: Company? = nil,
            defaultCurrency: Stripe.Currency? = nil,
            documents: Documents? = nil,
            email: String? = nil,
            expand: [String]? = nil,
            externalAccount: String? = nil,
            groups: Groups? = nil,
            individual: Individual? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            settings: Settings? = nil,
            tosAcceptance: TosAcceptance? = nil
        ) {
            self.accountToken = accountToken
            self.businessProfile = businessProfile
            self.businessType = businessType
            self.capabilities = capabilities
            self.company = company
            self.defaultCurrency = defaultCurrency
            self.documents = documents
            self.email = email
            self.expand = expand
            self.externalAccount = externalAccount
            self.groups = groups
            self.individual = individual
            self.metadata = metadata
            self.settings = settings
            self.tosAcceptance = tosAcceptance
        }

        public enum BusinessType: String, Codable, Hashable, Sendable {
            case company
            case governmentEntity = "government_entity"
            case individual
            case nonProfit = "non_profit"
        }

        /// Business information about the account.
        public struct BusinessProfile: Codable, Hashable, Sendable {
            /// The applicant's gross annual revenue for its preceding fiscal year.
            public var annualRevenue: AnnualRevenue?
            /// An estimated upper bound of employees, contractors, vendors, etc.
            public var estimatedWorkerCount: Int?
            /// The merchant category code for the account.
            public var mcc: String?
            /// Whether the business is a minority-owned, women-owned, and/or LGBTQI+ -owned business.
            public var minorityOwnedBusinessDesignation: [MinorityOwnedBusinessDesignation]?
            /// An estimate of the monthly revenue of the business.
            public var monthlyEstimatedRevenue: MonthlyEstimatedRevenue?
            /// The customer-facing business name.
            public var name: String?
            /// Internal-only description of the product sold by, or service provided by, the business.
            public var productDescription: String?
            /// A link to the business's publicly available terms related to the Specified Commercial Transaction Act.
            public var specifiedCommercialTransactionsActUrl: String?
            /// A publicly available mailing address for sending support issues to.
            public var supportAddress: SupportAddress?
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
                supportAddress: SupportAddress? = nil,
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

            /// The applicant's gross annual revenue for its preceding fiscal year.
            public struct AnnualRevenue: Codable, Hashable, Sendable {
                /// A non-negative integer representing the amount in the smallest currency unit.
                public var amount: Int
                /// Three-letter ISO currency code, in lowercase.
                public var currency: Stripe.Currency
                /// The close-out date of the preceding fiscal year in ISO 8601 format.
                public var fiscalYearEnd: String

                public init(
                    amount: Int,
                    currency: Stripe.Currency,
                    fiscalYearEnd: String
                ) {
                    self.amount = amount
                    self.currency = currency
                    self.fiscalYearEnd = fiscalYearEnd
                }
            }

            /// An estimate of the monthly revenue of the business.
            public struct MonthlyEstimatedRevenue: Codable, Hashable, Sendable {
                /// A non-negative integer representing how much to charge in the smallest currency unit.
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

            /// A publicly available mailing address for sending support issues to.
            public struct SupportAddress: Codable, Hashable, Sendable {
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

        /// Each key of the dictionary represents a capability, and each capability maps to its settings (for example, whether it.
        public struct Capabilities: Codable, Hashable, Sendable {
            /// The acss_debit_payments capability.
            public var acssDebitPayments: AcssDebitPayments?
            /// The affirm_payments capability.
            public var affirmPayments: AffirmPayments?
            /// The afterpay_clearpay_payments capability.
            public var afterpayClearpayPayments: AfterpayClearpayPayments?
            /// The alma_payments capability.
            public var almaPayments: AlmaPayments?
            /// The amazon_pay_payments capability.
            public var amazonPayPayments: AmazonPayPayments?
            /// The app_distribution capability.
            public var appDistribution: AppDistribution?
            /// The au_becs_debit_payments capability.
            public var auBecsDebitPayments: AuBecsDebitPayments?
            /// The bacs_debit_payments capability.
            public var bacsDebitPayments: BacsDebitPayments?
            /// The bancontact_payments capability.
            public var bancontactPayments: BancontactPayments?
            /// The bank_transfer_payments capability.
            public var bankTransferPayments: BankTransferPayments?
            /// The billie_payments capability.
            public var billiePayments: BilliePayments?
            /// The bizum_payments capability.
            public var bizumPayments: BizumPayments?
            /// The blik_payments capability.
            public var blikPayments: BlikPayments?
            /// The blik_recurring_payments capability.
            public var blikRecurringPayments: BlikRecurringPayments?
            /// The boleto_payments capability.
            public var boletoPayments: BoletoPayments?
            /// The card_issuing capability.
            public var cardIssuing: CardIssuing?
            /// The card_payments capability.
            public var cardPayments: CardPayments?
            /// The cartes_bancaires_payments capability.
            public var cartesBancairesPayments: CartesBancairesPayments?
            /// The cashapp_payments capability.
            public var cashappPayments: CashappPayments?
            /// The crypto_payments capability.
            public var cryptoPayments: CryptoPayments?
            /// The eps_payments capability.
            public var epsPayments: EpsPayments?
            /// The fpx_payments capability.
            public var fpxPayments: FpxPayments?
            /// The gb_bank_transfer_payments capability.
            public var gbBankTransferPayments: GbBankTransferPayments?
            /// The giropay_payments capability.
            public var giropayPayments: GiropayPayments?
            /// The grabpay_payments capability.
            public var grabpayPayments: GrabpayPayments?
            /// The ideal_payments capability.
            public var idealPayments: IdealPayments?
            /// The india_international_payments capability.
            public var indiaInternationalPayments: IndiaInternationalPayments?
            /// The jcb_payments capability.
            public var jcbPayments: JcbPayments?
            /// The jp_bank_transfer_payments capability.
            public var jpBankTransferPayments: JpBankTransferPayments?
            /// The kakao_pay_payments capability.
            public var kakaoPayPayments: KakaoPayPayments?
            /// The klarna_payments capability.
            public var klarnaPayments: KlarnaPayments?
            /// The konbini_payments capability.
            public var konbiniPayments: KonbiniPayments?
            /// The kr_card_payments capability.
            public var krCardPayments: KrCardPayments?
            /// The legacy_payments capability.
            public var legacyPayments: LegacyPayments?
            /// The link_payments capability.
            public var linkPayments: LinkPayments?
            /// The mb_way_payments capability.
            public var mbWayPayments: MbWayPayments?
            /// The mobilepay_payments capability.
            public var mobilepayPayments: MobilepayPayments?
            /// The multibanco_payments capability.
            public var multibancoPayments: MultibancoPayments?
            /// The mx_bank_transfer_payments capability.
            public var mxBankTransferPayments: MxBankTransferPayments?
            /// The naver_pay_payments capability.
            public var naverPayPayments: NaverPayPayments?
            /// The nz_bank_account_becs_debit_payments capability.
            public var nzBankAccountBecsDebitPayments: NzBankAccountBecsDebitPayments?
            /// The oxxo_payments capability.
            public var oxxoPayments: OxxoPayments?
            /// The p24_payments capability.
            public var p24Payments: P24Payments?
            /// The pay_by_bank_payments capability.
            public var payByBankPayments: PayByBankPayments?
            /// The payco_payments capability.
            public var paycoPayments: PaycoPayments?
            /// The paynow_payments capability.
            public var paynowPayments: PaynowPayments?
            /// The paypay_payments capability.
            public var paypayPayments: PaypayPayments?
            /// The payto_payments capability.
            public var paytoPayments: PaytoPayments?
            /// The pix_payments capability.
            public var pixPayments: PixPayments?
            /// The promptpay_payments capability.
            public var promptpayPayments: PromptpayPayments?
            /// The revolut_pay_payments capability.
            public var revolutPayPayments: RevolutPayPayments?
            /// The samsung_pay_payments capability.
            public var samsungPayPayments: SamsungPayPayments?
            /// The satispay_payments capability.
            public var satispayPayments: SatispayPayments?
            /// The scalapay_payments capability.
            public var scalapayPayments: ScalapayPayments?
            /// The sepa_bank_transfer_payments capability.
            public var sepaBankTransferPayments: SepaBankTransferPayments?
            /// The sepa_debit_payments capability.
            public var sepaDebitPayments: SepaDebitPayments?
            /// The sequra_payments capability.
            public var sequraPayments: SequraPayments?
            /// The sofort_payments capability.
            public var sofortPayments: SofortPayments?
            /// The sunbit_payments capability.
            public var sunbitPayments: SunbitPayments?
            /// The swish_payments capability.
            public var swishPayments: SwishPayments?
            /// The tax_reporting_us_1099_k capability.
            public var taxReportingUs1099K: TaxReportingUs1099K?
            /// The tax_reporting_us_1099_misc capability.
            public var taxReportingUs1099Misc: TaxReportingUs1099Misc?
            /// The transfers capability.
            public var transfers: Transfers?
            /// The treasury capability.
            public var treasury: Treasury?
            /// The twint_payments capability.
            public var twintPayments: TwintPayments?
            /// The upi_payments capability.
            public var upiPayments: UpiPayments?
            /// The us_bank_account_ach_payments capability.
            public var usBankAccountAchPayments: UsBankAccountAchPayments?
            /// The us_bank_transfer_payments capability.
            public var usBankTransferPayments: UsBankTransferPayments?
            /// The wero_payments capability.
            public var weroPayments: WeroPayments?
            /// The zip_payments capability.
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

            /// The acss_debit_payments capability.
            public struct AcssDebitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The affirm_payments capability.
            public struct AffirmPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The afterpay_clearpay_payments capability.
            public struct AfterpayClearpayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The alma_payments capability.
            public struct AlmaPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The amazon_pay_payments capability.
            public struct AmazonPayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The app_distribution capability.
            public struct AppDistribution: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The au_becs_debit_payments capability.
            public struct AuBecsDebitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The bacs_debit_payments capability.
            public struct BacsDebitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The bancontact_payments capability.
            public struct BancontactPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The bank_transfer_payments capability.
            public struct BankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The billie_payments capability.
            public struct BilliePayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The bizum_payments capability.
            public struct BizumPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The blik_payments capability.
            public struct BlikPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The blik_recurring_payments capability.
            public struct BlikRecurringPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The boleto_payments capability.
            public struct BoletoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The card_issuing capability.
            public struct CardIssuing: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The card_payments capability.
            public struct CardPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The cartes_bancaires_payments capability.
            public struct CartesBancairesPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The cashapp_payments capability.
            public struct CashappPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The crypto_payments capability.
            public struct CryptoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The eps_payments capability.
            public struct EpsPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The fpx_payments capability.
            public struct FpxPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The gb_bank_transfer_payments capability.
            public struct GbBankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The giropay_payments capability.
            public struct GiropayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The grabpay_payments capability.
            public struct GrabpayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The ideal_payments capability.
            public struct IdealPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The india_international_payments capability.
            public struct IndiaInternationalPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The jcb_payments capability.
            public struct JcbPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The jp_bank_transfer_payments capability.
            public struct JpBankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The kakao_pay_payments capability.
            public struct KakaoPayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The klarna_payments capability.
            public struct KlarnaPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The konbini_payments capability.
            public struct KonbiniPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The kr_card_payments capability.
            public struct KrCardPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The legacy_payments capability.
            public struct LegacyPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The link_payments capability.
            public struct LinkPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The mb_way_payments capability.
            public struct MbWayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The mobilepay_payments capability.
            public struct MobilepayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The multibanco_payments capability.
            public struct MultibancoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The mx_bank_transfer_payments capability.
            public struct MxBankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The naver_pay_payments capability.
            public struct NaverPayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The nz_bank_account_becs_debit_payments capability.
            public struct NzBankAccountBecsDebitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The oxxo_payments capability.
            public struct OxxoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The p24_payments capability.
            public struct P24Payments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The pay_by_bank_payments capability.
            public struct PayByBankPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The payco_payments capability.
            public struct PaycoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The paynow_payments capability.
            public struct PaynowPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The paypay_payments capability.
            public struct PaypayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The payto_payments capability.
            public struct PaytoPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The pix_payments capability.
            public struct PixPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The promptpay_payments capability.
            public struct PromptpayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The revolut_pay_payments capability.
            public struct RevolutPayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The samsung_pay_payments capability.
            public struct SamsungPayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The satispay_payments capability.
            public struct SatispayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The scalapay_payments capability.
            public struct ScalapayPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The sepa_bank_transfer_payments capability.
            public struct SepaBankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The sepa_debit_payments capability.
            public struct SepaDebitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The sequra_payments capability.
            public struct SequraPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The sofort_payments capability.
            public struct SofortPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The sunbit_payments capability.
            public struct SunbitPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The swish_payments capability.
            public struct SwishPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The tax_reporting_us_1099_k capability.
            public struct TaxReportingUs1099K: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The tax_reporting_us_1099_misc capability.
            public struct TaxReportingUs1099Misc: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The transfers capability.
            public struct Transfers: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The treasury capability.
            public struct Treasury: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The twint_payments capability.
            public struct TwintPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The upi_payments capability.
            public struct UpiPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The us_bank_account_ach_payments capability.
            public struct UsBankAccountAchPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The us_bank_transfer_payments capability.
            public struct UsBankTransferPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The wero_payments capability.
            public struct WeroPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }

            /// The zip_payments capability.
            public struct ZipPayments: Codable, Hashable, Sendable {
                /// Passing true requests the capability for the account, if it is not already requested.
                public var requested: Bool?

                public init(
                    requested: Bool? = nil
                ) {
                    self.requested = requested
                }
            }
        }

        /// Information about the company or business.
        public struct Company: Codable, Hashable, Sendable {
            /// The company's primary address.
            public var address: Address?
            /// The Kana variation of the company's primary address (Japan only).
            public var addressKana: AddressKana?
            /// The Kanji variation of the company's primary address (Japan only).
            public var addressKanji: AddressKanji?
            /// The location where the business is administered.
            public var administrativeAddress: AdministrativeAddress?
            /// Whether the company's directors have been provided.
            public var directorsProvided: Bool?
            /// This hash is used to attest that the directors information provided to Stripe is both current and correct.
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
            /// A location where the business has a meaningful physical operating presence.
            public var physicalAddress: PhysicalAddress?
            /// The primary location where the business conducts operations.
            public var principalPlaceOfBusiness: PrincipalPlaceOfBusiness?
            public var registrationDate: Stripe.Clearable<RegistrationDate>?
            /// The identification number given to a company when it is registered or incorporated, if distinct from the.
            public var registrationNumber: String?
            /// This hash is used to attest that the representative is authorized to act as the representative of their legal entity.
            public var representativeDeclaration: RepresentativeDeclaration?
            /// The category identifying the legal structure of the company or legal entity.
            public var structure: Structure?
            /// The business ID number of the company, as appropriate for the company’s country.
            public var taxId: String?
            /// The jurisdiction in which the `tax_id` is registered (Germany-based companies only).
            public var taxIdRegistrar: String?
            /// The VAT number of the company.
            public var vatId: String?
            /// Information on the verification state of the company.
            public var verification: Verification?

            public init(
                address: Address? = nil,
                addressKana: AddressKana? = nil,
                addressKanji: AddressKanji? = nil,
                administrativeAddress: AdministrativeAddress? = nil,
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
                physicalAddress: PhysicalAddress? = nil,
                principalPlaceOfBusiness: PrincipalPlaceOfBusiness? = nil,
                registrationDate: Stripe.Clearable<RegistrationDate>? = nil,
                registrationNumber: String? = nil,
                representativeDeclaration: RepresentativeDeclaration? = nil,
                structure: Structure? = nil,
                taxId: String? = nil,
                taxIdRegistrar: String? = nil,
                vatId: String? = nil,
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
                self.registrationNumber = registrationNumber
                self.representativeDeclaration = representativeDeclaration
                self.structure = structure
                self.taxId = taxId
                self.taxIdRegistrar = taxIdRegistrar
                self.vatId = vatId
                self.verification = verification
            }

            public enum OwnershipExemptionReason: String, Codable, Hashable, Sendable {
                case value = ""
                case qualifiedEntityExceedsOwnershipThreshold = "qualified_entity_exceeds_ownership_threshold"
                case qualifiesAsFinancialInstitution = "qualifies_as_financial_institution"
            }

            public enum Structure: String, Codable, Hashable, Sendable {
                case value = ""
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

            /// The company's primary address.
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

            /// The Kana variation of the company's primary address (Japan only).
            public struct AddressKana: Codable, Hashable, Sendable {
                /// City or ward.
                public var city: String?
                /// Two-letter country code (ISO 3166-1 alpha-2).
                public var country: String?
                /// Block or building number.
                public var line1: String?
                /// Building details.
                public var line2: String?
                /// Postal code.
                public var postalCode: String?
                /// Prefecture.
                public var state: String?
                /// Town or cho-me.
                public var town: String?

                public init(
                    city: String? = nil,
                    country: String? = nil,
                    line1: String? = nil,
                    line2: String? = nil,
                    postalCode: String? = nil,
                    state: String? = nil,
                    town: String? = nil
                ) {
                    self.city = city
                    self.country = country
                    self.line1 = line1
                    self.line2 = line2
                    self.postalCode = postalCode
                    self.state = state
                    self.town = town
                }
            }

            /// The Kanji variation of the company's primary address (Japan only).
            public struct AddressKanji: Codable, Hashable, Sendable {
                /// City or ward.
                public var city: String?
                /// Two-letter country code (ISO 3166-1 alpha-2).
                public var country: String?
                /// Block or building number.
                public var line1: String?
                /// Building details.
                public var line2: String?
                /// Postal code.
                public var postalCode: String?
                /// Prefecture.
                public var state: String?
                /// Town or cho-me.
                public var town: String?

                public init(
                    city: String? = nil,
                    country: String? = nil,
                    line1: String? = nil,
                    line2: String? = nil,
                    postalCode: String? = nil,
                    state: String? = nil,
                    town: String? = nil
                ) {
                    self.city = city
                    self.country = country
                    self.line1 = line1
                    self.line2 = line2
                    self.postalCode = postalCode
                    self.state = state
                    self.town = town
                }
            }

            /// The location where the business is administered.
            public struct AdministrativeAddress: Codable, Hashable, Sendable {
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

            /// This hash is used to attest that the directors information provided to Stripe is both current and correct.
            public struct DirectorshipDeclaration: Codable, Hashable, Sendable {
                /// The Unix timestamp marking when the directorship declaration attestation was made.
                public var date: Date?
                /// The IP address from which the directorship declaration attestation was made.
                public var ip: String?
                /// The user agent of the browser from which the directorship declaration attestation was made.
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

            /// This hash is used to attest that the beneficial owner information provided to Stripe is both current and correct.
            public struct OwnershipDeclaration: Codable, Hashable, Sendable {
                /// The Unix timestamp marking when the beneficial owner attestation was made.
                public var date: Date?
                /// The IP address from which the beneficial owner attestation was made.
                public var ip: String?
                /// The user agent of the browser from which the beneficial owner attestation was made.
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

            /// A location where the business has a meaningful physical operating presence.
            public struct PhysicalAddress: Codable, Hashable, Sendable {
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

            /// The primary location where the business conducts operations.
            public struct PrincipalPlaceOfBusiness: Codable, Hashable, Sendable {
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

            public struct RegistrationDate: Codable, Hashable, Sendable {
                /// The day of registration, between 1 and 31.
                public var day: Int
                /// The month of registration, between 1 and 12.
                public var month: Int
                /// The four-digit year of registration.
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

            /// This hash is used to attest that the representative is authorized to act as the representative of their legal entity.
            public struct RepresentativeDeclaration: Codable, Hashable, Sendable {
                /// The Unix timestamp marking when the representative declaration attestation was made.
                public var date: Date?
                /// The IP address from which the representative declaration attestation was made.
                public var ip: String?
                /// The user agent of the browser from which the representative declaration attestation was made.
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

            /// Information on the verification state of the company.
            public struct Verification: Codable, Hashable, Sendable {
                /// A document verifying the business.
                public var document: Document?

                public init(
                    document: Document? = nil
                ) {
                    self.document = document
                }

                /// A document verifying the business.
                public struct Document: Codable, Hashable, Sendable {
                    /// The back of a document returned by a file upload with a `purpose` value of `additional_verification`.
                    public var back: String?
                    /// The front of a document returned by a file upload with a `purpose` value of `additional_verification`.
                    public var front: String?

                    public init(
                        back: String? = nil,
                        front: String? = nil
                    ) {
                        self.back = back
                        self.front = front
                    }
                }
            }
        }

        /// Documents that may be submitted to satisfy various informational requests.
        public struct Documents: Codable, Hashable, Sendable {
            /// One or more documents that support the Bank account ownership verification requirement.
            public var bankAccountOwnershipVerification: BankAccountOwnershipVerification?
            /// One or more documents that demonstrate proof of a company's license to operate.
            public var companyLicense: CompanyLicense?
            /// One or more documents showing the company's governing document (for example, a memorandum of association.
            public var companyMemorandumOfAssociation: CompanyMemorandumOfAssociation?
            /// One or more documents showing the ministerial decree legalizing the company's establishment.
            public var companyMinisterialDecree: CompanyMinisterialDecree?
            /// One or more documents that demonstrate proof of a company's registration with the appropriate local authorities.
            public var companyRegistrationVerification: CompanyRegistrationVerification?
            /// One or more documents that demonstrate proof of a company's tax ID.
            public var companyTaxIdVerification: CompanyTaxIdVerification?
            /// One or more documents that demonstrate proof of address.
            public var proofOfAddress: ProofOfAddress?
            /// One or more documents that demonstrate proof of business presence.
            public var proofOfBusinessPresence: ProofOfBusinessPresence?
            /// One or more documents showing the company’s proof of registration with the national business registry.
            public var proofOfRegistration: ProofOfRegistration?
            /// One or more documents that demonstrate proof of ultimate beneficial ownership.
            public var proofOfUltimateBeneficialOwnership: ProofOfUltimateBeneficialOwnership?

            public init(
                bankAccountOwnershipVerification: BankAccountOwnershipVerification? = nil,
                companyLicense: CompanyLicense? = nil,
                companyMemorandumOfAssociation: CompanyMemorandumOfAssociation? = nil,
                companyMinisterialDecree: CompanyMinisterialDecree? = nil,
                companyRegistrationVerification: CompanyRegistrationVerification? = nil,
                companyTaxIdVerification: CompanyTaxIdVerification? = nil,
                proofOfAddress: ProofOfAddress? = nil,
                proofOfBusinessPresence: ProofOfBusinessPresence? = nil,
                proofOfRegistration: ProofOfRegistration? = nil,
                proofOfUltimateBeneficialOwnership: ProofOfUltimateBeneficialOwnership? = nil
            ) {
                self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
                self.companyLicense = companyLicense
                self.companyMemorandumOfAssociation = companyMemorandumOfAssociation
                self.companyMinisterialDecree = companyMinisterialDecree
                self.companyRegistrationVerification = companyRegistrationVerification
                self.companyTaxIdVerification = companyTaxIdVerification
                self.proofOfAddress = proofOfAddress
                self.proofOfBusinessPresence = proofOfBusinessPresence
                self.proofOfRegistration = proofOfRegistration
                self.proofOfUltimateBeneficialOwnership = proofOfUltimateBeneficialOwnership
            }

            /// One or more documents that support the Bank account ownership verification requirement.
            public struct BankAccountOwnershipVerification: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents that demonstrate proof of a company's license to operate.
            public struct CompanyLicense: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents showing the company's governing document (for example, a memorandum of association.
            public struct CompanyMemorandumOfAssociation: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents showing the ministerial decree legalizing the company's establishment.
            public struct CompanyMinisterialDecree: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents that demonstrate proof of a company's registration with the appropriate local authorities.
            public struct CompanyRegistrationVerification: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents that demonstrate proof of a company's tax ID.
            public struct CompanyTaxIdVerification: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents that demonstrate proof of address.
            public struct ProofOfAddress: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents that demonstrate proof of business presence.
            public struct ProofOfBusinessPresence: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents showing the company’s proof of registration with the national business registry.
            public struct ProofOfRegistration: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?
                /// Information regarding the person signing the document if applicable.
                public var signer: Signer?

                public init(
                    files: [String]? = nil,
                    signer: Signer? = nil
                ) {
                    self.files = files
                    self.signer = signer
                }

                /// Information regarding the person signing the document if applicable.
                public struct Signer: Codable, Hashable, Sendable {
                    /// The token of the person signing the document, if applicable.
                    public var person: String?

                    public init(
                        person: String? = nil
                    ) {
                        self.person = person
                    }
                }
            }

            /// One or more documents that demonstrate proof of ultimate beneficial ownership.
            public struct ProofOfUltimateBeneficialOwnership: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?
                /// Information regarding the person signing the document if applicable.
                public var signer: Signer?

                public init(
                    files: [String]? = nil,
                    signer: Signer? = nil
                ) {
                    self.files = files
                    self.signer = signer
                }

                /// Information regarding the person signing the document if applicable.
                public struct Signer: Codable, Hashable, Sendable {
                    /// The token of the person signing the document, if applicable.
                    public var person: String?

                    public init(
                        person: String? = nil
                    ) {
                        self.person = person
                    }
                }
            }
        }

        /// A hash of account group type to tokens.
        public struct Groups: Codable, Hashable, Sendable {
            /// The group the account is in to determine their payments pricing, and null if the account is on customized pricing.
            public var paymentsPricing: String?

            public init(
                paymentsPricing: String? = nil
            ) {
                self.paymentsPricing = paymentsPricing
            }
        }

        /// Information about the person represented by the account.
        public struct Individual: Codable, Hashable, Sendable {
            /// The individual's primary address.
            public var address: Address?
            /// The Kana variation of the individual's primary address (Japan only).
            public var addressKana: AddressKana?
            /// The Kanji variation of the individual's primary address (Japan only).
            public var addressKanji: AddressKanji?
            /// The individual's date of birth.
            public var dob: Stripe.Clearable<Dob>?
            /// The individual's email address.
            public var email: String?
            /// The individual's first name.
            public var firstName: String?
            /// The Kana variation of the individual's first name (Japan only).
            public var firstNameKana: String?
            /// The Kanji variation of the individual's first name (Japan only).
            public var firstNameKanji: String?
            /// A list of alternate names or aliases that the individual is known by.
            public var fullNameAliases: Stripe.Clearable<[String]>?
            /// The individual's gender.
            public var gender: String?
            /// The government-issued ID number of the individual, as appropriate for the representative's country.
            public var idNumber: String?
            /// The government-issued secondary ID number of the individual, as appropriate for the representative's country, will be.
            public var idNumberSecondary: String?
            /// The individual's last name.
            public var lastName: String?
            /// The Kana variation of the individual's last name (Japan only).
            public var lastNameKana: String?
            /// The Kanji variation of the individual's last name (Japan only).
            public var lastNameKanji: String?
            /// The individual's maiden name.
            public var maidenName: String?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: Stripe.Clearable<[String: String]>?
            /// The individual's phone number.
            public var phone: String?
            /// Indicates if the person or any of their representatives, family members, or other closely related persons, declares.
            public var politicalExposure: PoliticalExposure?
            /// The individual's registered address.
            public var registeredAddress: RegisteredAddress?
            /// Describes the person’s relationship to the account.
            public var relationship: Relationship?
            /// The last four digits of the individual's Social Security Number (U.S.
            public var ssnLast4: String?
            /// The individual's verification document information.
            public var verification: Verification?

            public init(
                address: Address? = nil,
                addressKana: AddressKana? = nil,
                addressKanji: AddressKanji? = nil,
                dob: Stripe.Clearable<Dob>? = nil,
                email: String? = nil,
                firstName: String? = nil,
                firstNameKana: String? = nil,
                firstNameKanji: String? = nil,
                fullNameAliases: Stripe.Clearable<[String]>? = nil,
                gender: String? = nil,
                idNumber: String? = nil,
                idNumberSecondary: String? = nil,
                lastName: String? = nil,
                lastNameKana: String? = nil,
                lastNameKanji: String? = nil,
                maidenName: String? = nil,
                metadata: Stripe.Clearable<[String: String]>? = nil,
                phone: String? = nil,
                politicalExposure: PoliticalExposure? = nil,
                registeredAddress: RegisteredAddress? = nil,
                relationship: Relationship? = nil,
                ssnLast4: String? = nil,
                verification: Verification? = nil
            ) {
                self.address = address
                self.addressKana = addressKana
                self.addressKanji = addressKanji
                self.dob = dob
                self.email = email
                self.firstName = firstName
                self.firstNameKana = firstNameKana
                self.firstNameKanji = firstNameKanji
                self.fullNameAliases = fullNameAliases
                self.gender = gender
                self.idNumber = idNumber
                self.idNumberSecondary = idNumberSecondary
                self.lastName = lastName
                self.lastNameKana = lastNameKana
                self.lastNameKanji = lastNameKanji
                self.maidenName = maidenName
                self.metadata = metadata
                self.phone = phone
                self.politicalExposure = politicalExposure
                self.registeredAddress = registeredAddress
                self.relationship = relationship
                self.ssnLast4 = ssnLast4
                self.verification = verification
            }

            public enum PoliticalExposure: String, Codable, Hashable, Sendable {
                case existing
                case none
            }

            /// The individual's primary address.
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

            /// The Kana variation of the individual's primary address (Japan only).
            public struct AddressKana: Codable, Hashable, Sendable {
                /// City or ward.
                public var city: String?
                /// Two-letter country code (ISO 3166-1 alpha-2).
                public var country: String?
                /// Block or building number.
                public var line1: String?
                /// Building details.
                public var line2: String?
                /// Postal code.
                public var postalCode: String?
                /// Prefecture.
                public var state: String?
                /// Town or cho-me.
                public var town: String?

                public init(
                    city: String? = nil,
                    country: String? = nil,
                    line1: String? = nil,
                    line2: String? = nil,
                    postalCode: String? = nil,
                    state: String? = nil,
                    town: String? = nil
                ) {
                    self.city = city
                    self.country = country
                    self.line1 = line1
                    self.line2 = line2
                    self.postalCode = postalCode
                    self.state = state
                    self.town = town
                }
            }

            /// The Kanji variation of the individual's primary address (Japan only).
            public struct AddressKanji: Codable, Hashable, Sendable {
                /// City or ward.
                public var city: String?
                /// Two-letter country code (ISO 3166-1 alpha-2).
                public var country: String?
                /// Block or building number.
                public var line1: String?
                /// Building details.
                public var line2: String?
                /// Postal code.
                public var postalCode: String?
                /// Prefecture.
                public var state: String?
                /// Town or cho-me.
                public var town: String?

                public init(
                    city: String? = nil,
                    country: String? = nil,
                    line1: String? = nil,
                    line2: String? = nil,
                    postalCode: String? = nil,
                    state: String? = nil,
                    town: String? = nil
                ) {
                    self.city = city
                    self.country = country
                    self.line1 = line1
                    self.line2 = line2
                    self.postalCode = postalCode
                    self.state = state
                    self.town = town
                }
            }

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

            /// The individual's registered address.
            public struct RegisteredAddress: Codable, Hashable, Sendable {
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

            /// Describes the person’s relationship to the account.
            public struct Relationship: Codable, Hashable, Sendable {
                /// Whether the person is a director of the account's legal entity.
                public var director: Bool?
                /// Whether the person has significant responsibility to control, manage, or direct the organization.
                public var executive: Bool?
                /// Whether the person is an owner of the account’s legal entity.
                public var owner: Bool?
                /// The percent owned by the person of the account's legal entity.
                public var percentOwnership: Stripe.Clearable<Decimal>?
                /// The person's title (e.g., CEO, Support Engineer).
                public var title: String?

                public init(
                    director: Bool? = nil,
                    executive: Bool? = nil,
                    owner: Bool? = nil,
                    percentOwnership: Stripe.Clearable<Decimal>? = nil,
                    title: String? = nil
                ) {
                    self.director = director
                    self.executive = executive
                    self.owner = owner
                    self.percentOwnership = percentOwnership
                    self.title = title
                }
            }

            /// The individual's verification document information.
            public struct Verification: Codable, Hashable, Sendable {
                /// A document showing address, either a passport, local ID card, or utility bill from a well-known utility company.
                public var additionalDocument: AdditionalDocument?
                /// An identifying document, either a passport or local ID card.
                public var document: Document?

                public init(
                    additionalDocument: AdditionalDocument? = nil,
                    document: Document? = nil
                ) {
                    self.additionalDocument = additionalDocument
                    self.document = document
                }

                /// A document showing address, either a passport, local ID card, or utility bill from a well-known utility company.
                public struct AdditionalDocument: Codable, Hashable, Sendable {
                    /// The back of an ID returned by a file upload with a `purpose` value of `identity_document`.
                    public var back: String?
                    /// The front of an ID returned by a file upload with a `purpose` value of `identity_document`.
                    public var front: String?

                    public init(
                        back: String? = nil,
                        front: String? = nil
                    ) {
                        self.back = back
                        self.front = front
                    }
                }

                /// An identifying document, either a passport or local ID card.
                public struct Document: Codable, Hashable, Sendable {
                    /// The back of an ID returned by a file upload with a `purpose` value of `identity_document`.
                    public var back: String?
                    /// The front of an ID returned by a file upload with a `purpose` value of `identity_document`.
                    public var front: String?

                    public init(
                        back: String? = nil,
                        front: String? = nil
                    ) {
                        self.back = back
                        self.front = front
                    }
                }
            }
        }

        /// Options for customizing how the account functions within Stripe.
        public struct Settings: Codable, Hashable, Sendable {
            /// Settings specific to Bacs Direct Debit payments.
            public var bacsDebitPayments: BacsDebitPayments?
            /// Settings used to apply the account's branding to email receipts, invoices, Checkout, and other products.
            public var branding: Branding?
            /// Settings specific to the account's use of the Card Issuing product.
            public var cardIssuing: CardIssuing?
            /// Settings specific to card charging on the account.
            public var cardPayments: CardPayments?
            /// Settings specific to the account's use of Invoices.
            public var invoices: Invoices?
            /// Settings that apply across payment methods for charging on the account.
            public var payments: Payments?
            /// Settings specific to the account's payouts.
            public var payouts: Payouts?
            /// Settings specific to the PayPay payments method.
            public var paypayPayments: PaypayPayments?
            /// Settings specific to SEPA Direct Debit payments.
            public var sepaDebitPayments: SepaDebitPayments?
            /// Settings specific to the account's Treasury FinancialAccounts.
            public var treasury: Treasury?

            public init(
                bacsDebitPayments: BacsDebitPayments? = nil,
                branding: Branding? = nil,
                cardIssuing: CardIssuing? = nil,
                cardPayments: CardPayments? = nil,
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
                self.invoices = invoices
                self.payments = payments
                self.payouts = payouts
                self.paypayPayments = paypayPayments
                self.sepaDebitPayments = sepaDebitPayments
                self.treasury = treasury
            }

            /// Settings specific to Bacs Direct Debit payments.
            public struct BacsDebitPayments: Codable, Hashable, Sendable {
                /// The Bacs Direct Debit Display Name for this account.
                public var displayName: String?

                public init(
                    displayName: String? = nil
                ) {
                    self.displayName = displayName
                }
            }

            /// Settings used to apply the account's branding to email receipts, invoices, Checkout, and other products.
            public struct Branding: Codable, Hashable, Sendable {
                /// An icon for the account.
                public var icon: String?
                /// A logo for the account that will be used in Checkout instead of the icon and without the account's name next to it if.
                public var logo: String?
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
                    self.icon = icon
                    self.logo = logo
                    self.primaryColor = primaryColor
                    self.secondaryColor = secondaryColor
                }
            }

            /// Settings specific to the account's use of the Card Issuing product.
            public struct CardIssuing: Codable, Hashable, Sendable {
                /// Details on the account's acceptance of the Stripe Issuing Terms and Disclosures.
                public var tosAcceptance: TosAcceptance?

                public init(
                    tosAcceptance: TosAcceptance? = nil
                ) {
                    self.tosAcceptance = tosAcceptance
                }

                /// Details on the account's acceptance of the Stripe Issuing Terms and Disclosures.
                public struct TosAcceptance: Codable, Hashable, Sendable {
                    /// The Unix timestamp marking when the account representative accepted the service agreement.
                    public var date: Date?
                    /// The IP address from which the account representative accepted the service agreement.
                    public var ip: String?
                    /// The user agent of the browser from which the account representative accepted the service agreement.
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
            }

            /// Settings specific to card charging on the account.
            public struct CardPayments: Codable, Hashable, Sendable {
                /// Automatically declines certain charge types regardless of whether the card issuer accepted or declined the charge.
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

                /// Automatically declines certain charge types regardless of whether the card issuer accepted or declined the charge.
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

            /// Settings specific to the account's use of Invoices.
            public struct Invoices: Codable, Hashable, Sendable {
                /// The list of default Account Tax IDs to automatically include on invoices.
                public var defaultAccountTaxIds: Stripe.Clearable<[String]>?
                /// Whether to save the payment method after a payment is completed for a one-time invoice or a subscription invoice when.
                public var hostedPaymentMethodSave: HostedPaymentMethodSave?

                public init(
                    defaultAccountTaxIds: Stripe.Clearable<[String]>? = nil,
                    hostedPaymentMethodSave: HostedPaymentMethodSave? = nil
                ) {
                    self.defaultAccountTaxIds = defaultAccountTaxIds
                    self.hostedPaymentMethodSave = hostedPaymentMethodSave
                }

                public enum HostedPaymentMethodSave: String, Codable, Hashable, Sendable {
                    case always
                    case never
                    case offer
                }
            }

            /// Settings that apply across payment methods for charging on the account.
            public struct Payments: Codable, Hashable, Sendable {
                /// The default text that appears on statements for non-card charges outside of Japan.
                public var statementDescriptor: String?
                /// The Kana variation of `statement_descriptor` used for charges in Japan.
                public var statementDescriptorKana: String?
                /// The Kanji variation of `statement_descriptor` used for charges in Japan.
                public var statementDescriptorKanji: String?

                public init(
                    statementDescriptor: String? = nil,
                    statementDescriptorKana: String? = nil,
                    statementDescriptorKanji: String? = nil
                ) {
                    self.statementDescriptor = statementDescriptor
                    self.statementDescriptorKana = statementDescriptorKana
                    self.statementDescriptorKanji = statementDescriptorKanji
                }
            }

            /// Settings specific to the account's payouts.
            public struct Payouts: Codable, Hashable, Sendable {
                /// A Boolean indicating whether Stripe should try to reclaim negative balances from an attached bank account.
                public var debitNegativeBalances: Bool?
                /// Details on when funds from charges are available, and when they are paid out to an external account.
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

                /// Details on when funds from charges are available, and when they are paid out to an external account.
                public struct Schedule: Codable, Hashable, Sendable {
                    /// The number of days charge funds are held before being paid out.
                    public var delayDays: DelayDays?
                    /// How frequently available funds are paid out.
                    public var interval: Interval?
                    /// The day of the month when available funds are paid out, specified as a number between 1--31.
                    public var monthlyAnchor: Int?
                    /// The days of the month when available funds are paid out, specified as an array of numbers between 1--31.
                    public var monthlyPayoutDays: [Int]?
                    /// The day of the week when available funds are paid out, specified as `monday`, `tuesday`, etc.
                    public var weeklyAnchor: WeeklyAnchor?
                    /// The days of the week when available funds are paid out, specified as an array, e.g., [`monday`, `tuesday`].
                    public var weeklyPayoutDays: [WeeklyPayoutDays]?

                    public init(
                        delayDays: DelayDays? = nil,
                        interval: Interval? = nil,
                        monthlyAnchor: Int? = nil,
                        monthlyPayoutDays: [Int]? = nil,
                        weeklyAnchor: WeeklyAnchor? = nil,
                        weeklyPayoutDays: [WeeklyPayoutDays]? = nil
                    ) {
                        self.delayDays = delayDays
                        self.interval = interval
                        self.monthlyAnchor = monthlyAnchor
                        self.monthlyPayoutDays = monthlyPayoutDays
                        self.weeklyAnchor = weeklyAnchor
                        self.weeklyPayoutDays = weeklyPayoutDays
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case daily
                        case manual
                        case monthly
                        case weekly
                    }

                    public enum WeeklyAnchor: String, Codable, Hashable, Sendable {
                        case friday
                        case monday
                        case saturday
                        case sunday
                        case thursday
                        case tuesday
                        case wednesday
                    }

                    public enum WeeklyPayoutDays: String, Codable, Hashable, Sendable {
                        case friday
                        case monday
                        case thursday
                        case tuesday
                        case wednesday
                    }

                    /// The number of days charge funds are held before being paid out.
                    public enum DelayDays: Codable, Hashable, Sendable {
                        case value(Int)
                        case minimum

                        public init(from decoder: any Decoder) throws {
                            let container = try decoder.singleValueContainer()
                            if let value = try? container.decode(Int.self) {
                                self = .value(value)
                                return
                            }
                            switch try container.decode(String.self) {
                            case "minimum": self = .minimum
                            case let other: throw DecodingError.dataCorruptedError(in: container, debugDescription: "unknown keyword \(other)")
                            }
                        }

                        public func encode(to encoder: any Encoder) throws {
                            var container = encoder.singleValueContainer()
                            switch self {
                            case .value(let value): try container.encode(value)
                            case .minimum: try container.encode("minimum")
                            }
                        }
                    }
                }
            }

            /// Settings specific to the PayPay payments method.
            public struct PaypayPayments: Codable, Hashable, Sendable {
                /// Additional files that are required to support the onboarding process of your business.
                public var additionalFiles: [String]?
                /// The type of goods your business sells.
                public var goodsType: GoodsType?
                /// Details regarding your business's website.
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

                public enum GoodsType: String, Codable, Hashable, Sendable {
                    case digitalContent = "digital_content"
                    case other
                }

                /// Details regarding your business's website.
                public struct Site: Codable, Hashable, Sendable {
                    /// Additional information about your business's website.
                    public var accessible: Accessible?
                    /// Additional information about your business's website.
                    public var inDevelopment: InDevelopment?
                    /// Additional information about your business's website.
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

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case accessible
                        case inDevelopment = "in_development"
                        case restricted
                    }

                    /// Additional information about your business's website.
                    public struct Accessible: Codable, Hashable, Sendable {
                        public init() {}
                    }

                    /// Additional information about your business's website.
                    public struct InDevelopment: Codable, Hashable, Sendable {
                        /// The password needed to access your business's website.
                        public var password: String
                        /// The username needed to access your business's website.
                        public var username: String?

                        public init(
                            password: String,
                            username: String? = nil
                        ) {
                            self.password = password
                            self.username = username
                        }
                    }

                    /// Additional information about your business's website.
                    public struct Restricted: Codable, Hashable, Sendable {
                        /// The file explaining the payment flow for your business.
                        public var paymentFlowFile: String?

                        public init(
                            paymentFlowFile: String? = nil
                        ) {
                            self.paymentFlowFile = paymentFlowFile
                        }
                    }
                }
            }

            /// Settings specific to SEPA Direct Debit payments.
            public struct SepaDebitPayments: Codable, Hashable, Sendable {
                /// The business creditor id for european payments.
                public var creditorId: String?

                public init(
                    creditorId: String? = nil
                ) {
                    self.creditorId = creditorId
                }
            }

            /// Settings specific to the account's Treasury FinancialAccounts.
            public struct Treasury: Codable, Hashable, Sendable {
                /// Details on the account's acceptance of the Stripe Treasury Services Agreement.
                public var tosAcceptance: TosAcceptance?

                public init(
                    tosAcceptance: TosAcceptance? = nil
                ) {
                    self.tosAcceptance = tosAcceptance
                }

                /// Details on the account's acceptance of the Stripe Treasury Services Agreement.
                public struct TosAcceptance: Codable, Hashable, Sendable {
                    /// The Unix timestamp marking when the account representative accepted the service agreement.
                    public var date: Date?
                    /// The IP address from which the account representative accepted the service agreement.
                    public var ip: String?
                    /// The user agent of the browser from which the account representative accepted the service agreement.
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
            }
        }

        /// Details on the account's acceptance of the Stripe Services Agreement.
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

    public typealias Response = Stripe.Connect.Account
}
