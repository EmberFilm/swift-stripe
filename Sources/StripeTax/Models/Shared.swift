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

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

// tax_product_resource_postal_address
extension Stripe.Shared {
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
        /// State/province as an ISO 3166-2 subdivision code, without country prefix, such as "NY" or "TX".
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

// tax_product_resource_customer_details
extension Stripe.Shared {
    public struct CustomerDetails: Codable, Hashable, Sendable {
        /// The customer's postal address (for example, home or business location).
        public var address: Stripe.Shared.Address?
        /// The type of customer address provided.
        public var addressSource: AddressSource?
        /// The customer's IP address (IPv4 or IPv6).
        public var ipAddress: String?
        /// The customer's tax IDs (for example, EU VAT numbers).
        public var taxIds: [Stripe.Shared.TaxIds]?
        /// The taxability override used for taxation.
        public var taxabilityOverride: TaxabilityOverride?

        public init(
            address: Stripe.Shared.Address? = nil,
            addressSource: AddressSource? = nil,
            ipAddress: String? = nil,
            taxIds: [Stripe.Shared.TaxIds]? = nil,
            taxabilityOverride: TaxabilityOverride? = nil
        ) {
            self.address = address
            self.addressSource = addressSource
            self.ipAddress = ipAddress
            self.taxIds = taxIds
            self.taxabilityOverride = taxabilityOverride
        }

        /// The type of customer address provided.
        public enum AddressSource: String, Codable, Hashable, Sendable {
            case billing
            case shipping
        }

        /// The taxability override used for taxation.
        public enum TaxabilityOverride: String, Codable, Hashable, Sendable {
            case customerExempt = "customer_exempt"
            case none
            case reverseCharge = "reverse_charge"
        }
    }
}

// tax_rate_flat_amount
extension Stripe.Shared {
    /// The amount of the tax rate when the `rate_type`` is `flat_amount`.
    public struct FlatAmount: Codable, Hashable, Sendable {
        /// Amount of the tax when the `rate_type` is `flat_amount`.
        public var amount: Int?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: String?

        public init(
            amount: Int? = nil,
            currency: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
        }
    }
}

// tax_product_resource_jurisdiction
extension Stripe.Shared {
    public struct Jurisdiction: Codable, Hashable, Sendable {
        /// Two-letter country code (ISO 3166-1 alpha-2).
        public var country: String?
        /// A human-readable name for the jurisdiction imposing the tax.
        public var displayName: String?
        /// Indicates the level of the jurisdiction imposing the tax.
        public var level: Level?
        /// ISO 3166-2 subdivision code, without country prefix.
        public var state: String?

        public init(
            country: String? = nil,
            displayName: String? = nil,
            level: Level? = nil,
            state: String? = nil
        ) {
            self.country = country
            self.displayName = displayName
            self.level = level
            self.state = state
        }

        /// Indicates the level of the jurisdiction imposing the tax.
        public enum Level: String, Codable, Hashable, Sendable {
            case city
            case country
            case county
            case district
            case state
        }
    }
}

// tax_product_resource_ship_from_details
extension Stripe.Shared {
    public struct ShipFromDetails: Codable, Hashable, Sendable {
        public var address: Stripe.Shared.Address?

        public init(
            address: Stripe.Shared.Address? = nil
        ) {
            self.address = address
        }
    }
}

// tax_product_resource_line_item_tax_breakdown
extension Stripe.Shared {
    public struct TaxBreakdown: Codable, Hashable, Sendable {
        /// The amount of tax, in the smallest currency unit.
        public var amount: Int?
        public var jurisdiction: Stripe.Shared.Jurisdiction?
        /// Indicates whether the jurisdiction was determined by the origin (merchant's address) or destination (customer's.
        public var sourcing: Sourcing?
        /// Details regarding the rate for this tax.
        public var taxRateDetails: Stripe.Shared.TaxProductResourceLineItemTaxRateDetails?
        /// The reasoning behind this tax, for example, if the product is tax exempt.
        public var taxabilityReason: TaxabilityReason?
        /// The amount on which tax is calculated, in the smallest currency unit.
        public var taxableAmount: Int?

        public init(
            amount: Int? = nil,
            jurisdiction: Stripe.Shared.Jurisdiction? = nil,
            sourcing: Sourcing? = nil,
            taxRateDetails: Stripe.Shared.TaxProductResourceLineItemTaxRateDetails? = nil,
            taxabilityReason: TaxabilityReason? = nil,
            taxableAmount: Int? = nil
        ) {
            self.amount = amount
            self.jurisdiction = jurisdiction
            self.sourcing = sourcing
            self.taxRateDetails = taxRateDetails
            self.taxabilityReason = taxabilityReason
            self.taxableAmount = taxableAmount
        }

        /// Indicates whether the jurisdiction was determined by the origin (merchant's address) or destination (customer's.
        public enum Sourcing: String, Codable, Hashable, Sendable {
            case destination
            case origin
            case performance
        }

        /// The reasoning behind this tax, for example, if the product is tax exempt.
        public enum TaxabilityReason: String, Codable, Hashable, Sendable {
            case customerExempt = "customer_exempt"
            case notCollecting = "not_collecting"
            case notSubjectToTax = "not_subject_to_tax"
            case notSupported = "not_supported"
            case portionProductExempt = "portion_product_exempt"
            case portionReducedRated = "portion_reduced_rated"
            case portionStandardRated = "portion_standard_rated"
            case productExempt = "product_exempt"
            case productExemptHoliday = "product_exempt_holiday"
            case proportionallyRated = "proportionally_rated"
            case reducedRated = "reduced_rated"
            case reverseCharge = "reverse_charge"
            case standardRated = "standard_rated"
            case taxableBasisReduced = "taxable_basis_reduced"
            case zeroRated = "zero_rated"
        }
    }
}

// tax_product_resource_customer_details_resource_tax_id
extension Stripe.Shared {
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

// tax_product_resource_line_item_tax_rate_details
extension Stripe.Shared {
    public struct TaxProductResourceLineItemTaxRateDetails: Codable, Hashable, Sendable {
        /// A localized display name for tax type, intended to be human-readable.
        public var displayName: String?
        /// The tax rate percentage as a string.
        public var percentageDecimal: String?
        /// The tax type, such as `vat` or `sales_tax`.
        public var taxType: TaxType?

        public init(
            displayName: String? = nil,
            percentageDecimal: String? = nil,
            taxType: TaxType? = nil
        ) {
            self.displayName = displayName
            self.percentageDecimal = percentageDecimal
            self.taxType = taxType
        }

        /// The tax type, such as `vat` or `sales_tax`.
        public enum TaxType: String, Codable, Hashable, Sendable {
            case admissionsTax = "admissions_tax"
            case amusementTax = "amusement_tax"
            case attendanceTax = "attendance_tax"
            case communicationsTax = "communications_tax"
            case digitalExciseTax = "digital_excise_tax"
            case entertainmentTax = "entertainment_tax"
            case getFund = "get_fund"
            case grossReceiptsTax = "gross_receipts_tax"
            case gst
            case hospitalityTax = "hospitality_tax"
            case hst
            case igst
            case jct
            case leaseTax = "lease_tax"
            case luxuryTax = "luxury_tax"
            case massTransitParkingTax = "mass_transit_parking_tax"
            case nhil
            case parkingTax = "parking_tax"
            case pst
            case qst
            case recyclingFee = "recycling_fee"
            case resortTax = "resort_tax"
            case retailDeliveryFee = "retail_delivery_fee"
            case rst
            case salesTax = "sales_tax"
            case serviceTax = "service_tax"
            case tourismTax = "tourism_tax"
            case utilityUsersTax = "utility_users_tax"
            case vat
        }
    }
}
