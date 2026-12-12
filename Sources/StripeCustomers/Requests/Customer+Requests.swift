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
import StripePaymentMethods
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Customers.Customer {
    public enum Create {}
    public enum CreateFundingInstructions {}
    public enum CreateTaxId {}
    public enum Delete {}
    public enum DeleteDiscount {}
    public enum DeleteTaxId {}
    public enum FundCashBalance {}
    public enum List {}
    public enum ListPaymentMethods {}
    public enum ListTaxIds {}
    public enum Retrieve {}
    public enum RetrievePaymentMethod {}
    public enum RetrieveTaxId {}
    public enum Search {}
    public enum Update {}
}

// POST /v1/customers
extension Stripe.Customers.Customer.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// The customer's address.
        public var address: Stripe.Clearable<Address>?
        /// An integer amount in cents (or local equivalent) that represents the customer's current balance, which affect the.
        public var balance: Int?
        /// The customer's business name.
        public var businessName: String?
        /// Balance information and default balance settings for this customer.
        public var cashBalance: CashBalance?
        /// An arbitrary string that you can attach to a customer object.
        public var description: String?
        /// Customer's email address.
        public var email: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The customer's full name.
        public var individualName: String?
        /// The prefix for the customer used to generate unique invoice numbers.
        public var invoicePrefix: String?
        /// Default invoice settings for this customer.
        public var invoiceSettings: InvoiceSettings?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// The customer's full name or business name.
        public var name: String?
        /// The sequence to be used on the customer's next invoice.
        public var nextInvoiceSequence: Int?
        public var paymentMethod: String?
        /// The customer's phone number.
        public var phone: String?
        /// Customer's preferred languages, ordered by preference.
        public var preferredLocales: [String]?
        /// The customer's shipping information.
        public var shipping: Stripe.Clearable<Shipping>?
        public var source: String?
        /// Tax details about the customer.
        public var tax: Tax?
        /// The customer's tax exemption.
        public var taxExempt: TaxExempt?
        /// The customer's tax IDs.
        public var taxIdData: [TaxIdData]?
        /// ID of the test clock to attach to the customer.
        public var testClock: String?
        public var validate: Bool?

        public init(
            address: Stripe.Clearable<Address>? = nil,
            balance: Int? = nil,
            businessName: String? = nil,
            cashBalance: CashBalance? = nil,
            description: String? = nil,
            email: String? = nil,
            expand: [String]? = nil,
            individualName: String? = nil,
            invoicePrefix: String? = nil,
            invoiceSettings: InvoiceSettings? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            name: String? = nil,
            nextInvoiceSequence: Int? = nil,
            paymentMethod: String? = nil,
            phone: String? = nil,
            preferredLocales: [String]? = nil,
            shipping: Stripe.Clearable<Shipping>? = nil,
            source: String? = nil,
            tax: Tax? = nil,
            taxExempt: TaxExempt? = nil,
            taxIdData: [TaxIdData]? = nil,
            testClock: String? = nil,
            validate: Bool? = nil
        ) {
            self.address = address
            self.balance = balance
            self.businessName = businessName
            self.cashBalance = cashBalance
            self.description = description
            self.email = email
            self.expand = expand
            self.individualName = individualName
            self.invoicePrefix = invoicePrefix
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.name = name
            self.nextInvoiceSequence = nextInvoiceSequence
            self.paymentMethod = paymentMethod
            self.phone = phone
            self.preferredLocales = preferredLocales
            self.shipping = shipping
            self.source = source
            self.tax = tax
            self.taxExempt = taxExempt
            self.taxIdData = taxIdData
            self.testClock = testClock
            self.validate = validate
        }

        public enum TaxExempt: String, Codable, Hashable, Sendable {
            case value = ""
            case exempt
            case none
            case reverse
        }

        public struct Address: Codable, Hashable, Sendable {
            /// City, district, suburb, town, or village.
            public var city: String?
            /// A freeform text field for the country.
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

        /// Balance information and default balance settings for this customer.
        public struct CashBalance: Codable, Hashable, Sendable {
            /// Settings controlling the behavior of the customer's cash balance, such as reconciliation of funds received.
            public var settings: Settings?

            public init(
                settings: Settings? = nil
            ) {
                self.settings = settings
            }

            /// Settings controlling the behavior of the customer's cash balance, such as reconciliation of funds received.
            public struct Settings: Codable, Hashable, Sendable {
                /// Controls how funds transferred by the customer are applied to payment intents and invoices.
                public var reconciliationMode: ReconciliationMode?

                public init(
                    reconciliationMode: ReconciliationMode? = nil
                ) {
                    self.reconciliationMode = reconciliationMode
                }

                public enum ReconciliationMode: String, Codable, Hashable, Sendable {
                    case automatic
                    case manual
                    case merchantDefault = "merchant_default"
                }
            }
        }

        /// Default invoice settings for this customer.
        public struct InvoiceSettings: Codable, Hashable, Sendable {
            /// The list of up to 4 default custom fields to be displayed on invoices for this customer.
            public var customFields: Stripe.Clearable<[CustomFields]>?
            /// ID of a payment method that's attached to the customer, to be used as the customer's default payment method for.
            public var defaultPaymentMethod: String?
            /// Default footer to be displayed on invoices for this customer.
            public var footer: String?
            /// Default options for invoice PDF rendering for this customer.
            public var renderingOptions: Stripe.Clearable<RenderingOptions>?

            public init(
                customFields: Stripe.Clearable<[CustomFields]>? = nil,
                defaultPaymentMethod: String? = nil,
                footer: String? = nil,
                renderingOptions: Stripe.Clearable<RenderingOptions>? = nil
            ) {
                self.customFields = customFields
                self.defaultPaymentMethod = defaultPaymentMethod
                self.footer = footer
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

            public struct RenderingOptions: Codable, Hashable, Sendable {
                /// How line-item prices and amounts will be displayed with respect to tax on invoice PDFs.
                public var amountTaxDisplay: AmountTaxDisplay?
                /// ID of the invoice rendering template to use for future invoices.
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

        public struct Shipping: Codable, Hashable, Sendable {
            /// Customer shipping address.
            public var address: Address
            /// Customer name.
            public var name: String
            /// Customer phone (including extension).
            public var phone: String?

            public init(
                address: Address,
                name: String,
                phone: String? = nil
            ) {
                self.address = address
                self.name = name
                self.phone = phone
            }

            /// Customer shipping address.
            public struct Address: Codable, Hashable, Sendable {
                /// City, district, suburb, town, or village.
                public var city: String?
                /// A freeform text field for the country.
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

        /// Tax details about the customer.
        public struct Tax: Codable, Hashable, Sendable {
            /// A recent IP address of the customer used for tax reporting and tax location inference.
            public var ipAddress: String?
            /// A flag that indicates when Stripe should validate the customer tax location.
            public var validateLocation: ValidateLocation?

            public init(
                ipAddress: String? = nil,
                validateLocation: ValidateLocation? = nil
            ) {
                self.ipAddress = ipAddress
                self.validateLocation = validateLocation
            }

            public enum ValidateLocation: String, Codable, Hashable, Sendable {
                case deferred
                case immediately
            }
        }

        public struct TaxIdData: Codable, Hashable, Sendable {
            /// Type of the tax ID, one of `ad_nrt`, `ae_trn`, `al_tin`, `am_tin`, `ao_tin`, `ar_cuit`, `au_abn`, `au_acn`, `au_arn`.
            public var `type`: Type
            /// Value of the tax ID.
            public var value: String

            public init(
                `type`: Type,
                value: String
            ) {
                self.`type` = `type`
                self.value = value
            }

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

    public typealias Response = Stripe.Customers.Customer
}

// POST /v1/customers/{customer}/funding_instructions
extension Stripe.Customers.Customer.CreateFundingInstructions {
    public struct Request: Codable, Hashable, Sendable {
        /// Additional parameters for `bank_transfer` funding types.
        public var bankTransfer: BankTransfer
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The `funding_type` to get the instructions for.
        public var fundingType: String

        public init(
            bankTransfer: BankTransfer,
            currency: Stripe.Currency,
            expand: [String]? = nil,
            fundingType: String
        ) {
            self.bankTransfer = bankTransfer
            self.currency = currency
            self.expand = expand
            self.fundingType = fundingType
        }

        /// Additional parameters for `bank_transfer` funding types.
        public struct BankTransfer: Codable, Hashable, Sendable {
            /// Configuration for eu_bank_transfer funding type.
            public var euBankTransfer: EuBankTransfer?
            /// List of address types that should be returned in the financial_addresses response.
            public var requestedAddressTypes: [RequestedAddressTypes]?
            /// The type of the `bank_transfer`.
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
                case iban
                case sortCode = "sort_code"
                case spei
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

    public typealias Response = FundingInstructions
}

// POST /v1/customers/{customer}/tax_ids
extension Stripe.Customers.Customer.CreateTaxId {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Type of the tax ID, one of `ad_nrt`, `ae_trn`, `al_tin`, `am_tin`, `ao_tin`, `ar_cuit`, `au_abn`, `au_acn`, `au_arn`.
        public var `type`: Type
        /// Value of the tax ID.
        public var value: String

        public init(
            expand: [String]? = nil,
            `type`: Type,
            value: String
        ) {
            self.expand = expand
            self.`type` = `type`
            self.value = value
        }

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

    public typealias Response = Stripe.Tax.ID
}

// DELETE /v1/customers/{customer}
extension Stripe.Customers.Customer.Delete {
    public typealias Response = DeletedObject<Stripe.Customers.Customer>
}

// DELETE /v1/customers/{customer}/discount
extension Stripe.Customers.Customer.DeleteDiscount {
    public typealias Response = DeletedObject<Stripe.Products.Discount>
}

// DELETE /v1/customers/{customer}/tax_ids/{id}
extension Stripe.Customers.Customer.DeleteTaxId {
    public typealias Response = DeletedObject<Stripe.Tax.ID>
}

// POST /v1/test_helpers/customers/{customer}/fund_cash_balance
extension Stripe.Customers.Customer.FundCashBalance {
    public struct Request: Codable, Hashable, Sendable {
        /// Amount to be used for this test cash balance transaction.
        public var amount: Int
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A description of the test funding.
        public var reference: String?

        public init(
            amount: Int,
            currency: Stripe.Currency,
            expand: [String]? = nil,
            reference: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.expand = expand
            self.reference = reference
        }
    }

    public typealias Response = Stripe.Customers.CashBalanceTransaction
}

// GET /v1/customers
extension Stripe.Customers.Customer.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Only return customers that were created during the given date interval.
        public var created: Stripe.RangeQuery?
        /// A case-sensitive filter on the list based on the customer's `email` field.
        public var email: String?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?
        /// Provides a list of customers that are associated with the specified test clock.
        public var testClock: String?

        public init(
            created: Stripe.RangeQuery? = nil,
            email: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil,
            testClock: String? = nil
        ) {
            self.created = created
            self.email = email
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.testClock = testClock
        }
    }

    public typealias Response = Stripe.Page<Stripe.Customers.Customer>
}

// GET /v1/customers/{customer}/payment_methods
extension Stripe.Customers.Customer.ListPaymentMethods {
    public struct Request: Codable, Hashable, Sendable {
        /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
        public var allowRedisplay: AllowRedisplay?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?
        /// An optional filter on the list, based on the object `type` field.
        public var `type`: Type?

        public init(
            allowRedisplay: AllowRedisplay? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil,
            `type`: Type? = nil
        ) {
            self.allowRedisplay = allowRedisplay
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.`type` = `type`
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
            case card
            case cashapp
            case crypto
            case custom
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
    }

    public typealias Response = Stripe.Page<Stripe.PaymentMethods.PaymentMethod>
}

// GET /v1/customers/{customer}/tax_ids
extension Stripe.Customers.Customer.ListTaxIds {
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

    public typealias Response = Stripe.Page<Stripe.Tax.ID>
}

// GET /v1/customers/{customer}
extension Stripe.Customers.Customer.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Customers.Customer
}

// GET /v1/customers/{customer}/payment_methods/{payment_method}
extension Stripe.Customers.Customer.RetrievePaymentMethod {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.PaymentMethods.PaymentMethod
}

// GET /v1/customers/{customer}/tax_ids/{id}
extension Stripe.Customers.Customer.RetrieveTaxId {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Tax.ID
}

// GET /v1/customers/search
extension Stripe.Customers.Customer.Search {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for pagination across multiple pages of results.
        public var page: String?
        /// The search query string.
        public var query: String

        public init(
            expand: [String]? = nil,
            limit: Int? = nil,
            page: String? = nil,
            query: String
        ) {
            self.expand = expand
            self.limit = limit
            self.page = page
            self.query = query
        }
    }

    public typealias Response = Stripe.SearchPage<Stripe.Customers.Customer>
}

// POST /v1/customers/{customer}
extension Stripe.Customers.Customer.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// The customer's address.
        public var address: Stripe.Clearable<Address>?
        /// An integer amount in cents (or local equivalent) that represents the customer's current balance, which affect the.
        public var balance: Int?
        /// The customer's business name.
        public var businessName: String?
        /// Balance information and default balance settings for this customer.
        public var cashBalance: CashBalance?
        /// If you are using payment methods created via the PaymentMethods API, see the invoice_settings.default_payment_method.
        public var defaultSource: String?
        /// An arbitrary string that you can attach to a customer object.
        public var description: String?
        /// Customer's email address.
        public var email: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The customer's full name.
        public var individualName: String?
        /// The prefix for the customer used to generate unique invoice numbers.
        public var invoicePrefix: String?
        /// Default invoice settings for this customer.
        public var invoiceSettings: InvoiceSettings?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// The customer's full name or business name.
        public var name: String?
        /// The sequence to be used on the customer's next invoice.
        public var nextInvoiceSequence: Int?
        /// The customer's phone number.
        public var phone: String?
        /// Customer's preferred languages, ordered by preference.
        public var preferredLocales: [String]?
        /// The customer's shipping information.
        public var shipping: Stripe.Clearable<Shipping>?
        public var source: String?
        /// Tax details about the customer.
        public var tax: Tax?
        /// The customer's tax exemption.
        public var taxExempt: TaxExempt?
        public var validate: Bool?

        public init(
            address: Stripe.Clearable<Address>? = nil,
            balance: Int? = nil,
            businessName: String? = nil,
            cashBalance: CashBalance? = nil,
            defaultSource: String? = nil,
            description: String? = nil,
            email: String? = nil,
            expand: [String]? = nil,
            individualName: String? = nil,
            invoicePrefix: String? = nil,
            invoiceSettings: InvoiceSettings? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            name: String? = nil,
            nextInvoiceSequence: Int? = nil,
            phone: String? = nil,
            preferredLocales: [String]? = nil,
            shipping: Stripe.Clearable<Shipping>? = nil,
            source: String? = nil,
            tax: Tax? = nil,
            taxExempt: TaxExempt? = nil,
            validate: Bool? = nil
        ) {
            self.address = address
            self.balance = balance
            self.businessName = businessName
            self.cashBalance = cashBalance
            self.defaultSource = defaultSource
            self.description = description
            self.email = email
            self.expand = expand
            self.individualName = individualName
            self.invoicePrefix = invoicePrefix
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.name = name
            self.nextInvoiceSequence = nextInvoiceSequence
            self.phone = phone
            self.preferredLocales = preferredLocales
            self.shipping = shipping
            self.source = source
            self.tax = tax
            self.taxExempt = taxExempt
            self.validate = validate
        }

        public enum TaxExempt: String, Codable, Hashable, Sendable {
            case value = ""
            case exempt
            case none
            case reverse
        }

        public struct Address: Codable, Hashable, Sendable {
            /// City, district, suburb, town, or village.
            public var city: String?
            /// A freeform text field for the country.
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

        /// Balance information and default balance settings for this customer.
        public struct CashBalance: Codable, Hashable, Sendable {
            /// Settings controlling the behavior of the customer's cash balance, such as reconciliation of funds received.
            public var settings: Settings?

            public init(
                settings: Settings? = nil
            ) {
                self.settings = settings
            }

            /// Settings controlling the behavior of the customer's cash balance, such as reconciliation of funds received.
            public struct Settings: Codable, Hashable, Sendable {
                /// Controls how funds transferred by the customer are applied to payment intents and invoices.
                public var reconciliationMode: ReconciliationMode?

                public init(
                    reconciliationMode: ReconciliationMode? = nil
                ) {
                    self.reconciliationMode = reconciliationMode
                }

                public enum ReconciliationMode: String, Codable, Hashable, Sendable {
                    case automatic
                    case manual
                    case merchantDefault = "merchant_default"
                }
            }
        }

        /// Default invoice settings for this customer.
        public struct InvoiceSettings: Codable, Hashable, Sendable {
            /// The list of up to 4 default custom fields to be displayed on invoices for this customer.
            public var customFields: Stripe.Clearable<[CustomFields]>?
            /// ID of a payment method that's attached to the customer, to be used as the customer's default payment method for.
            public var defaultPaymentMethod: String?
            /// Default footer to be displayed on invoices for this customer.
            public var footer: String?
            /// Default options for invoice PDF rendering for this customer.
            public var renderingOptions: Stripe.Clearable<RenderingOptions>?

            public init(
                customFields: Stripe.Clearable<[CustomFields]>? = nil,
                defaultPaymentMethod: String? = nil,
                footer: String? = nil,
                renderingOptions: Stripe.Clearable<RenderingOptions>? = nil
            ) {
                self.customFields = customFields
                self.defaultPaymentMethod = defaultPaymentMethod
                self.footer = footer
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

            public struct RenderingOptions: Codable, Hashable, Sendable {
                /// How line-item prices and amounts will be displayed with respect to tax on invoice PDFs.
                public var amountTaxDisplay: AmountTaxDisplay?
                /// ID of the invoice rendering template to use for future invoices.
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

        public struct Shipping: Codable, Hashable, Sendable {
            /// Customer shipping address.
            public var address: Address
            /// Customer name.
            public var name: String
            /// Customer phone (including extension).
            public var phone: String?

            public init(
                address: Address,
                name: String,
                phone: String? = nil
            ) {
                self.address = address
                self.name = name
                self.phone = phone
            }

            /// Customer shipping address.
            public struct Address: Codable, Hashable, Sendable {
                /// City, district, suburb, town, or village.
                public var city: String?
                /// A freeform text field for the country.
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

        /// Tax details about the customer.
        public struct Tax: Codable, Hashable, Sendable {
            /// A recent IP address of the customer used for tax reporting and tax location inference.
            public var ipAddress: String?
            /// A flag that indicates when Stripe should validate the customer tax location.
            public var validateLocation: ValidateLocation?

            public init(
                ipAddress: String? = nil,
                validateLocation: ValidateLocation? = nil
            ) {
                self.ipAddress = ipAddress
                self.validateLocation = validateLocation
            }

            public enum ValidateLocation: String, Codable, Hashable, Sendable {
                case auto
                case deferred
                case immediately
            }
        }
    }

    public typealias Response = Stripe.Customers.Customer
}
