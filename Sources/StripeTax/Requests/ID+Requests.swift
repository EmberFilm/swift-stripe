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
import StripeIssuing
import StripeModels

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Tax.ID {
    public enum Create {}
    public enum Delete {}
    public enum List {}
    public enum Retrieve {}
}

// POST /v1/tax_ids
extension Stripe.Tax.ID.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The account or customer the tax ID belongs to.
        public var owner: Owner?
        /// Type of the tax ID, one of `ad_nrt`, `ae_trn`, `al_tin`, `am_tin`, `ao_tin`, `ar_cuit`, `au_abn`, `au_acn`, `au_arn`.
        public var `type`: Type
        /// Value of the tax ID.
        public var value: String

        public init(
            expand: [String]? = nil,
            owner: Owner? = nil,
            `type`: Type,
            value: String
        ) {
            self.expand = expand
            self.owner = owner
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

        /// The account or customer the tax ID belongs to.
        public struct Owner: Codable, Hashable, Sendable {
            /// Connected Account the tax ID belongs to.
            public var account: String?
            /// Customer the tax ID belongs to.
            public var customer: String?
            /// ID of the Account representing the customer that the tax ID belongs to.
            public var customerAccount: String?
            /// Type of owner referenced.
            public var `type`: Type

            public init(
                account: String? = nil,
                customer: String? = nil,
                customerAccount: String? = nil,
                `type`: Type
            ) {
                self.account = account
                self.customer = customer
                self.customerAccount = customerAccount
                self.`type` = `type`
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case account
                case application
                case customer
                case `self`
            }
        }
    }

    public typealias Response = Stripe.Tax.ID
}

// DELETE /v1/tax_ids/{id}
extension Stripe.Tax.ID.Delete {
    public typealias Response = DeletedObject<Stripe.Tax.ID>
}

// GET /v1/tax_ids
extension Stripe.Tax.ID.List {
    public struct Request: Codable, Hashable, Sendable {
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// The account or customer the tax ID belongs to.
        public var owner: Owner?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            owner: Owner? = nil,
            startingAfter: String? = nil
        ) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.owner = owner
            self.startingAfter = startingAfter
        }

        /// The account or customer the tax ID belongs to.
        public struct Owner: Codable, Hashable, Sendable {
            /// Connected Account the tax ID belongs to.
            public var account: String?
            /// Customer the tax ID belongs to.
            public var customer: String?
            /// ID of the Account representing the customer that the tax ID belongs to.
            public var customerAccount: String?
            /// Type of owner referenced.
            public var `type`: Type

            public init(
                account: String? = nil,
                customer: String? = nil,
                customerAccount: String? = nil,
                `type`: Type
            ) {
                self.account = account
                self.customer = customer
                self.customerAccount = customerAccount
                self.`type` = `type`
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case account
                case application
                case customer
                case `self`
            }
        }
    }

    public typealias Response = Stripe.Page<Stripe.Tax.ID>
}

// GET /v1/tax_ids/{id}
extension Stripe.Tax.ID.Retrieve {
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
