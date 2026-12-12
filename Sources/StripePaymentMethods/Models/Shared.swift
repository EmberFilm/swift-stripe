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

// funding_instructions_bank_transfer_aba_record
extension Stripe.Shared {
    /// ABA Records contain U.S.
    public struct Aba: Codable, Hashable, Sendable {
        public var accountHolderAddress: Address?
        /// The account holder name.
        public var accountHolderName: String?
        /// The ABA account number.
        public var accountNumber: String?
        /// The account type.
        public var accountType: String?
        public var bankAddress: Address?
        /// The bank name.
        public var bankName: String?
        /// The ABA routing number.
        public var routingNumber: String?

        public init(
            accountHolderAddress: Address? = nil,
            accountHolderName: String? = nil,
            accountNumber: String? = nil,
            accountType: String? = nil,
            bankAddress: Address? = nil,
            bankName: String? = nil,
            routingNumber: String? = nil
        ) {
            self.accountHolderAddress = accountHolderAddress
            self.accountHolderName = accountHolderName
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.bankAddress = bankAddress
            self.bankName = bankName
            self.routingNumber = routingNumber
        }
    }
}

// payment_method_affirm
extension Stripe.Shared {
    public struct Affirm: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_afterpay_clearpay
extension Stripe.Shared {
    public struct AfterpayClearpay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_flows_private_payment_methods_alipay
extension Stripe.Shared {
    public struct Alipay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_alma
extension Stripe.Shared {
    public struct Alma: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_amazon_pay
extension Stripe.Shared {
    public struct AmazonPay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_card_wallet_amex_express_checkout
extension Stripe.Shared {
    public struct AmexExpressCheckout: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_au_becs_debit
extension Stripe.Shared {
    public struct AuBecsDebit: Codable, Hashable, Sendable {
        /// Six-digit number identifying bank and branch associated with this bank account.
        public var bsbNumber: String?
        /// Uniquely identifies this particular bank account.
        public var fingerprint: String?
        /// Last four digits of the bank account number.
        public var last4: String?

        public init(
            bsbNumber: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil
        ) {
            self.bsbNumber = bsbNumber
            self.fingerprint = fingerprint
            self.last4 = last4
        }
    }
}

// payment_method_bacs_debit
extension Stripe.Shared {
    public struct BacsDebit: Codable, Hashable, Sendable {
        /// Uniquely identifies this particular bank account.
        public var fingerprint: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// Sort code of the bank account.
        public var sortCode: String?

        public init(
            fingerprint: String? = nil,
            last4: String? = nil,
            sortCode: String? = nil
        ) {
            self.fingerprint = fingerprint
            self.last4 = last4
            self.sortCode = sortCode
        }
    }
}

// payment_method_billie
extension Stripe.Shared {
    public struct Billie: Codable, Hashable, Sendable {
        public init() {}
    }
}

// billing_details
extension Stripe.Shared {
    public struct BillingDetails: Codable, Hashable, Sendable {
        /// Billing address.
        public var address: Address?
        /// Email address.
        public var email: String?
        /// Full name.
        public var name: String?
        /// Billing phone number (including extension).
        public var phone: String?
        /// Taxpayer identification number.
        public var taxId: String?

        public init(
            address: Address? = nil,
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
    }
}

// payment_method_bizum
extension Stripe.Shared {
    public struct Bizum: Codable, Hashable, Sendable {
        /// A unique identifier for the buyer as determined by the local payment processor.
        public var buyerId: String?

        public init(
            buyerId: String? = nil
        ) {
            self.buyerId = buyerId
        }
    }
}

// payment_method_blik
extension Stripe.Shared {
    public struct Blik: Codable, Hashable, Sendable {
        /// A unique and immutable identifier assigned by BLIK to every buyer.
        public var buyerId: String?

        public init(
            buyerId: String? = nil
        ) {
            self.buyerId = buyerId
        }
    }
}

// payment_method_us_bank_account_blocked
extension Stripe.Shared {
    public struct Blocked: Codable, Hashable, Sendable {
        /// The ACH network code that resulted in this block.
        public var networkCode: NetworkCode?
        /// The reason why this PaymentMethod's fingerprint has been blocked.
        public var reason: Reason?

        public init(
            networkCode: NetworkCode? = nil,
            reason: Reason? = nil
        ) {
            self.networkCode = networkCode
            self.reason = reason
        }

        /// The ACH network code that resulted in this block.
        public enum NetworkCode: String, Codable, Hashable, Sendable {
            case R02
            case R03
            case R04
            case R05
            case R07
            case R08
            case R10
            case R11
            case R16
            case R20
            case R29
            case R31
        }

        /// The reason why this PaymentMethod's fingerprint has been blocked.
        public enum Reason: String, Codable, Hashable, Sendable {
            case bankAccountClosed = "bank_account_closed"
            case bankAccountFrozen = "bank_account_frozen"
            case bankAccountInvalidDetails = "bank_account_invalid_details"
            case bankAccountRestricted = "bank_account_restricted"
            case bankAccountUnusable = "bank_account_unusable"
            case debitNotAuthorized = "debit_not_authorized"
            case tokenizedAccountNumberDeactivated = "tokenized_account_number_deactivated"
        }
    }
}

// payment_method_boleto
extension Stripe.Shared {
    public struct Boleto: Codable, Hashable, Sendable {
        /// Uniquely identifies the customer tax id (CNPJ or CPF).
        public var taxId: String?

        public init(
            taxId: String? = nil
        ) {
            self.taxId = taxId
        }
    }
}

// payment_method_details_card_present
extension Stripe.Shared {
    public struct CardPresent: Codable, Hashable, Sendable {
        /// The authorized amount.
        public var amountAuthorized: Int?
        /// Card brand.
        public var brand: String?
        /// The product code that identifies the specific program or product associated with a card.
        public var brandProduct: String?
        /// When using manual capture, a future timestamp after which the charge will be automatically refunded if uncaptured.
        public var captureBefore: Date?
        /// The cardholder name as read from the card, in ISO 7813 format.
        public var cardholderName: String?
        /// Two-letter ISO code representing the country of the card.
        public var country: String?
        /// A high-level description of the type of cards issued in this range.
        public var description: String?
        /// Authorization response cryptogram.
        public var emvAuthData: String?
        /// Two-digit number representing the card's expiration month.
        public var expMonth: Int?
        /// Four-digit number representing the card's expiration year.
        public var expYear: Int?
        /// Uniquely identifies this particular card number.
        public var fingerprint: String?
        /// Card funding type.
        public var funding: String?
        /// ID of a card PaymentMethod generated from the card_present PaymentMethod that may be attached to a Customer for.
        public var generatedCard: String?
        /// Issuer identification number of the card.
        public var iin: String?
        /// Whether this PaymentIntent is eligible for incremental authorizations.
        public var incrementalAuthorizationSupported: Bool?
        /// The name of the card's issuing bank.
        public var issuer: String?
        /// The last four digits of the card.
        public var last4: String?
        /// ID of the location that this transaction's reader is assigned to.
        public var location: String?
        /// Identifies which network this charge was processed on.
        public var network: String?
        /// This is used by the financial networks to identify a transaction.
        public var networkTransactionId: String?
        /// Details about payments collected offline.
        public var offline: Stripe.Shared.Offline?
        /// Defines whether the authorized amount can be over-captured or not.
        public var overcaptureSupported: Bool?
        /// The languages that the issuing bank recommends using for localizing any customer-facing text, as read from the card.
        public var preferredLocales: [String]?
        /// How card details were read in this transaction.
        public var readMethod: ReadMethod?
        /// ID of the reader this transaction was made on.
        public var reader: String?
        /// A collection of fields required to be displayed on receipts.
        public var receipt: Stripe.Shared.Receipt?
        public var wallet: Stripe.Shared.Wallet?

        public init(
            amountAuthorized: Int? = nil,
            brand: String? = nil,
            brandProduct: String? = nil,
            captureBefore: Date? = nil,
            cardholderName: String? = nil,
            country: String? = nil,
            description: String? = nil,
            emvAuthData: String? = nil,
            expMonth: Int? = nil,
            expYear: Int? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            generatedCard: String? = nil,
            iin: String? = nil,
            incrementalAuthorizationSupported: Bool? = nil,
            issuer: String? = nil,
            last4: String? = nil,
            location: String? = nil,
            network: String? = nil,
            networkTransactionId: String? = nil,
            offline: Stripe.Shared.Offline? = nil,
            overcaptureSupported: Bool? = nil,
            preferredLocales: [String]? = nil,
            readMethod: ReadMethod? = nil,
            reader: String? = nil,
            receipt: Stripe.Shared.Receipt? = nil,
            wallet: Stripe.Shared.Wallet? = nil
        ) {
            self.amountAuthorized = amountAuthorized
            self.brand = brand
            self.brandProduct = brandProduct
            self.captureBefore = captureBefore
            self.cardholderName = cardholderName
            self.country = country
            self.description = description
            self.emvAuthData = emvAuthData
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.generatedCard = generatedCard
            self.iin = iin
            self.incrementalAuthorizationSupported = incrementalAuthorizationSupported
            self.issuer = issuer
            self.last4 = last4
            self.location = location
            self.network = network
            self.networkTransactionId = networkTransactionId
            self.offline = offline
            self.overcaptureSupported = overcaptureSupported
            self.preferredLocales = preferredLocales
            self.readMethod = readMethod
            self.reader = reader
            self.receipt = receipt
            self.wallet = wallet
        }

        /// How card details were read in this transaction.
        public enum ReadMethod: String, Codable, Hashable, Sendable {
            case contactEmv = "contact_emv"
            case contactlessEmv = "contactless_emv"
            case contactlessMagstripeMode = "contactless_magstripe_mode"
            case magneticStripeFallback = "magnetic_stripe_fallback"
            case magneticStripeTrack2 = "magnetic_stripe_track2"
        }
    }
}

// payment_method_cashapp
extension Stripe.Shared {
    public struct Cashapp: Codable, Hashable, Sendable {
        /// A unique and immutable identifier assigned by Cash App to every buyer.
        public var buyerId: String?
        /// A public identifier for buyers using Cash App.
        public var cashtag: String?

        public init(
            buyerId: String? = nil,
            cashtag: String? = nil
        ) {
            self.buyerId = buyerId
            self.cashtag = cashtag
        }
    }
}

// payment_method_card_checks
extension Stripe.Shared {
    public struct Checks: Codable, Hashable, Sendable {
        /// If an address line1 was provided, results of the check, one of `pass`, `fail`, `unavailable`, or `unchecked`.
        public var addressLine1Check: String?
        /// If an address postal code was provided, results of the check, one of `pass`, `fail`, `unavailable`, or `unchecked`.
        public var addressPostalCodeCheck: String?
        /// If a CVC was provided, results of the check, one of `pass`, `fail`, `unavailable`, or `unchecked`.
        public var cvcCheck: String?

        public init(
            addressLine1Check: String? = nil,
            addressPostalCodeCheck: String? = nil,
            cvcCheck: String? = nil
        ) {
            self.addressLine1Check = addressLine1Check
            self.addressPostalCodeCheck = addressPostalCodeCheck
            self.cvcCheck = cvcCheck
        }
    }
}

// payment_flows_private_payment_methods_klarna_dob
extension Stripe.Shared {
    public struct Dob: Codable, Hashable, Sendable {
        /// The day of birth, between 1 and 31.
        public var day: Int?
        /// The month of birth, between 1 and 12.
        public var month: Int?
        /// The four-digit year of birth.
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
}

// payment_method_eps
extension Stripe.Shared {
    public struct Eps: Codable, Hashable, Sendable {
        /// The customer's bank.
        public var bank: Bank?

        public init(
            bank: Bank? = nil
        ) {
            self.bank = bank
        }

        /// The customer's bank.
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
}

// account_requirements_error
extension Stripe.Shared {
    public struct Errors: Codable, Hashable, Sendable {
        /// The code for the type of error.
        public var code: Code?
        /// An informative message that indicates the error type and provides additional details about the error.
        public var reason: String?
        /// The specific user onboarding requirement field (in the requirements hash) that needs to be resolved.
        public var requirement: String?

        public init(
            code: Code? = nil,
            reason: String? = nil,
            requirement: String? = nil
        ) {
            self.code = code
            self.reason = reason
            self.requirement = requirement
        }

        /// The code for the type of error.
        public enum Code: String, Codable, Hashable, Sendable {
            case externalRequest = "external_request"
            case informationMissing = "information_missing"
            case invalidAddressCityStatePostalCode = "invalid_address_city_state_postal_code"
            case invalidAddressCmraAddress = "invalid_address_cmra_address"
            case invalidAddressHighwayContractBox = "invalid_address_highway_contract_box"
            case invalidAddressPrivateMailbox = "invalid_address_private_mailbox"
            case invalidAddressRegisteredAgentAddress = "invalid_address_registered_agent_address"
            case invalidBusinessProfileName = "invalid_business_profile_name"
            case invalidBusinessProfileNameDenylisted = "invalid_business_profile_name_denylisted"
            case invalidCompanyNameDenylisted = "invalid_company_name_denylisted"
            case invalidDobAgeOverMaximum = "invalid_dob_age_over_maximum"
            case invalidDobAgeUnder18 = "invalid_dob_age_under_18"
            case invalidDobAgeUnderMinimum = "invalid_dob_age_under_minimum"
            case invalidProductDescriptionLength = "invalid_product_description_length"
            case invalidProductDescriptionUrlMatch = "invalid_product_description_url_match"
            case invalidRepresentativeCountry = "invalid_representative_country"
            case invalidSignator = "invalid_signator"
            case invalidStatementDescriptorBusinessMismatch = "invalid_statement_descriptor_business_mismatch"
            case invalidStatementDescriptorDenylisted = "invalid_statement_descriptor_denylisted"
            case invalidStatementDescriptorLength = "invalid_statement_descriptor_length"
            case invalidStatementDescriptorPrefixDenylisted = "invalid_statement_descriptor_prefix_denylisted"
            case invalidStatementDescriptorPrefixMismatch = "invalid_statement_descriptor_prefix_mismatch"
            case invalidStreetAddress = "invalid_street_address"
            case invalidTaxId = "invalid_tax_id"
            case invalidTaxIdFormat = "invalid_tax_id_format"
            case invalidTosAcceptance = "invalid_tos_acceptance"
            case invalidUrlDenylisted = "invalid_url_denylisted"
            case invalidUrlFormat = "invalid_url_format"
            case invalidUrlLength = "invalid_url_length"
            case invalidUrlWebPresenceDetected = "invalid_url_web_presence_detected"
            case invalidUrlWebsiteBusinessInformationMismatch = "invalid_url_website_business_information_mismatch"
            case invalidUrlWebsiteEmpty = "invalid_url_website_empty"
            case invalidUrlWebsiteInaccessible = "invalid_url_website_inaccessible"
            case invalidUrlWebsiteInaccessibleGeoblocked = "invalid_url_website_inaccessible_geoblocked"
            case invalidUrlWebsiteInaccessiblePasswordProtected = "invalid_url_website_inaccessible_password_protected"
            case invalidUrlWebsiteIncomplete = "invalid_url_website_incomplete"
            case invalidUrlWebsiteIncompleteCancellationPolicy = "invalid_url_website_incomplete_cancellation_policy"
            case invalidUrlWebsiteIncompleteCustomerServiceDetails = "invalid_url_website_incomplete_customer_service_details"
            case invalidUrlWebsiteIncompleteLegalRestrictions = "invalid_url_website_incomplete_legal_restrictions"
            case invalidUrlWebsiteIncompleteRefundPolicy = "invalid_url_website_incomplete_refund_policy"
            case invalidUrlWebsiteIncompleteReturnPolicy = "invalid_url_website_incomplete_return_policy"
            case invalidUrlWebsiteIncompleteTermsAndConditions = "invalid_url_website_incomplete_terms_and_conditions"
            case invalidUrlWebsiteIncompleteUnderConstruction = "invalid_url_website_incomplete_under_construction"
            case invalidUrlWebsiteOther = "invalid_url_website_other"
            case invalidValueOther = "invalid_value_other"
            case unsupportedBusinessType = "unsupported_business_type"
            case verificationDirectorsMismatch = "verification_directors_mismatch"
            case verificationDocumentAddressMismatch = "verification_document_address_mismatch"
            case verificationDocumentAddressMissing = "verification_document_address_missing"
            case verificationDocumentCorrupt = "verification_document_corrupt"
            case verificationDocumentCountryNotSupported = "verification_document_country_not_supported"
            case verificationDocumentDirectorsMismatch = "verification_document_directors_mismatch"
            case verificationDocumentDobMismatch = "verification_document_dob_mismatch"
            case verificationDocumentDuplicateType = "verification_document_duplicate_type"
            case verificationDocumentExpired = "verification_document_expired"
            case verificationDocumentFailedCopy = "verification_document_failed_copy"
            case verificationDocumentFailedGreyscale = "verification_document_failed_greyscale"
            case verificationDocumentFailedOther = "verification_document_failed_other"
            case verificationDocumentFailedTestMode = "verification_document_failed_test_mode"
            case verificationDocumentFraudulent = "verification_document_fraudulent"
            case verificationDocumentIdNumberMismatch = "verification_document_id_number_mismatch"
            case verificationDocumentIdNumberMissing = "verification_document_id_number_missing"
            case verificationDocumentIncomplete = "verification_document_incomplete"
            case verificationDocumentInvalid = "verification_document_invalid"
            case verificationDocumentIssueOrExpiryDateMissing = "verification_document_issue_or_expiry_date_missing"
            case verificationDocumentManipulated = "verification_document_manipulated"
            case verificationDocumentMissingBack = "verification_document_missing_back"
            case verificationDocumentMissingFront = "verification_document_missing_front"
            case verificationDocumentNameMismatch = "verification_document_name_mismatch"
            case verificationDocumentNameMissing = "verification_document_name_missing"
            case verificationDocumentNationalityMismatch = "verification_document_nationality_mismatch"
            case verificationDocumentNotReadable = "verification_document_not_readable"
            case verificationDocumentNotSigned = "verification_document_not_signed"
            case verificationDocumentNotUploaded = "verification_document_not_uploaded"
            case verificationDocumentPhotoMismatch = "verification_document_photo_mismatch"
            case verificationDocumentTooLarge = "verification_document_too_large"
            case verificationDocumentTypeNotSupported = "verification_document_type_not_supported"
            case verificationExtraneousDirectors = "verification_extraneous_directors"
            case verificationFailedAddressMatch = "verification_failed_address_match"
            case verificationFailedAuthorizerAuthority = "verification_failed_authorizer_authority"
            case verificationFailedBusinessIecNumber = "verification_failed_business_iec_number"
            case verificationFailedDocumentMatch = "verification_failed_document_match"
            case verificationFailedIdNumberMatch = "verification_failed_id_number_match"
            case verificationFailedKeyedIdentity = "verification_failed_keyed_identity"
            case verificationFailedKeyedMatch = "verification_failed_keyed_match"
            case verificationFailedNameMatch = "verification_failed_name_match"
            case verificationFailedOther = "verification_failed_other"
            case verificationFailedRepresentativeAuthority = "verification_failed_representative_authority"
            case verificationFailedResidentialAddress = "verification_failed_residential_address"
            case verificationFailedTaxIdMatch = "verification_failed_tax_id_match"
            case verificationFailedTaxIdNotIssued = "verification_failed_tax_id_not_issued"
            case verificationLegalEntityStructureMismatch = "verification_legal_entity_structure_mismatch"
            case verificationMissingDirectors = "verification_missing_directors"
            case verificationMissingExecutives = "verification_missing_executives"
            case verificationMissingOwners = "verification_missing_owners"
            case verificationRejectedOwnershipExemptionReason = "verification_rejected_ownership_exemption_reason"
            case verificationRequiresAdditionalMemorandumOfAssociations = "verification_requires_additional_memorandum_of_associations"
            case verificationRequiresAdditionalProofOfRegistration = "verification_requires_additional_proof_of_registration"
            case verificationSupportability = "verification_supportability"
        }
    }
}

// funding_instructions_bank_transfer_financial_address
extension Stripe.Shared {
    /// FinancialAddresses contain identifying information that resolves to a FinancialAccount.
    public struct FinancialAddresses: Codable, Hashable, Sendable {
        /// The payment networks supported by this FinancialAddress.
        public var supportedNetworks: [SupportedNetworks]?
        /// The type of financial address.
        public var `type`: Type?
        /// The payload `type` selects.
        public var details: Details

        fileprivate enum CodingKeys: String, CodingKey {
            case supportedNetworks
            case `type`
            case aba
            case iban
            case sortCode
            case spei
            case swift
            case zengin
        }

        public init(
            supportedNetworks: [SupportedNetworks]? = nil,
            `type`: Type? = nil,
            details: Details
        ) {
            self.supportedNetworks = supportedNetworks
            self.`type` = `type`
            self.details = details
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.supportedNetworks = try container.decodeIfPresent([SupportedNetworks].self, forKey: .supportedNetworks)
            self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
            self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeIfPresent(supportedNetworks, forKey: .supportedNetworks)
            try container.encodeIfPresent(`type`, forKey: .`type`)
            try details.encode(into: &container)
        }

        public enum SupportedNetworks: String, Codable, Hashable, Sendable {
            case ach
            case bacs
            case chaps
            case domesticWireUs = "domestic_wire_us"
            case fps
            case sepa
            case spei
            case swift
            case zengin
        }

        /// The type of financial address.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case aba
            case iban
            case sortCode = "sort_code"
            case spei
            case swift
            case zengin
        }

        /// The payload `type` selects; `unknown` carries a type this package does not model.
        public indirect enum Details: Hashable, Sendable {
            case aba(Stripe.Shared.Aba)
            case iban(Stripe.Shared.Iban)
            case sortCode(Stripe.Shared.SortCode)
            case spei(Stripe.Shared.Spei)
            case swift(Stripe.Shared.Swift)
            case zengin(Stripe.Shared.Zengin)
            case unknown(type: String)

            public var aba: Stripe.Shared.Aba? {
                if case .aba(let value) = self { return value }
                return nil
            }
            public var iban: Stripe.Shared.Iban? {
                if case .iban(let value) = self { return value }
                return nil
            }
            public var sortCode: Stripe.Shared.SortCode? {
                if case .sortCode(let value) = self { return value }
                return nil
            }
            public var spei: Stripe.Shared.Spei? {
                if case .spei(let value) = self { return value }
                return nil
            }
            public var swift: Stripe.Shared.Swift? {
                if case .swift(let value) = self { return value }
                return nil
            }
            public var zengin: Stripe.Shared.Zengin? {
                if case .zengin(let value) = self { return value }
                return nil
            }

            fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                switch type {
                case "aba":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Aba.self, forKey: .aba) {
                        self = .aba(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "iban":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Iban.self, forKey: .iban) {
                        self = .iban(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "sort_code":
                    if let value = try container.decodeIfPresent(Stripe.Shared.SortCode.self, forKey: .sortCode) {
                        self = .sortCode(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "spei":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Spei.self, forKey: .spei) {
                        self = .spei(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "swift":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Swift.self, forKey: .swift) {
                        self = .swift(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "zengin":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Zengin.self, forKey: .zengin) {
                        self = .zengin(value)
                    } else {
                        self = .unknown(type: type)
                    }
                default: self = .unknown(type: type)
                }
            }

            fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                switch self {
                case .aba(let value): try container.encode(value, forKey: .aba)
                case .iban(let value): try container.encode(value, forKey: .iban)
                case .sortCode(let value): try container.encode(value, forKey: .sortCode)
                case .spei(let value): try container.encode(value, forKey: .spei)
                case .swift(let value): try container.encode(value, forKey: .swift)
                case .zengin(let value): try container.encode(value, forKey: .zengin)
                default: break
                }
            }
        }
    }
}

// payment_method_card_generated_card
extension Stripe.Shared {
    public struct GeneratedFrom: Codable, Hashable, Sendable {
        /// The charge that created this object.
        public var charge: String?
        /// Transaction-specific details of the payment method used in the payment.
        public var paymentMethodDetails: Stripe.Shared.PaymentMethodDetails?
        /// The ID of the SetupAttempt that generated this PaymentMethod, if any.
        @Expandable<Stripe.Ref.SetupAttempt> public var setupAttempt: String?

        public init(
            charge: String? = nil,
            paymentMethodDetails: Stripe.Shared.PaymentMethodDetails? = nil,
            setupAttempt: String? = nil
        ) {
            self.charge = charge
            self.paymentMethodDetails = paymentMethodDetails
            self._setupAttempt = Expandable(id: setupAttempt)
        }
    }
}

// payment_method_giropay
extension Stripe.Shared {
    public struct Giropay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// funding_instructions_bank_transfer_iban_record
extension Stripe.Shared {
    /// Iban Records contain E.U.
    public struct Iban: Codable, Hashable, Sendable {
        public var accountHolderAddress: Address?
        /// The name of the person or business that owns the bank account.
        public var accountHolderName: String?
        public var bankAddress: Address?
        /// The BIC/SWIFT code of the account.
        public var bic: String?
        /// Two-letter country code (ISO 3166-1 alpha-2).
        public var country: String?
        /// The IBAN of the account.
        public var iban: String?

        public init(
            accountHolderAddress: Address? = nil,
            accountHolderName: String? = nil,
            bankAddress: Address? = nil,
            bic: String? = nil,
            country: String? = nil,
            iban: String? = nil
        ) {
            self.accountHolderAddress = accountHolderAddress
            self.accountHolderName = accountHolderName
            self.bankAddress = bankAddress
            self.bic = bic
            self.country = country
            self.iban = iban
        }
    }
}

// payment_method_ideal
extension Stripe.Shared {
    public struct Ideal: Codable, Hashable, Sendable {
        /// The customer's bank, if provided.
        public var bank: Bank?
        /// The Bank Identifier Code of the customer's bank, if the bank was provided.
        public var bic: Bic?

        public init(
            bank: Bank? = nil,
            bic: Bic? = nil
        ) {
            self.bank = bank
            self.bic = bic
        }

        /// The customer's bank, if provided.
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

        /// The Bank Identifier Code of the customer's bank, if the bank was provided.
        public enum Bic: String, Codable, Hashable, Sendable {
            case ABNANL2A
            case ADYBNL2A
            case ASNBNL21
            case BITSNL2A
            case BUNQNL2A
            case BUUTNL2A
            case FNOMNL22
            case FVLBNL22
            case HANDNL2A
            case INGBNL2A
            case KNABNL2H
            case MLLENL2A
            case MOYONL21
            case NNBANL2G
            case NTSBDEB1
            case RABONL2U
            case RBRBNL21
            case REVOIE23
            case REVOLT21
            case SNSBNL2A
            case TRIONL2U
        }
    }
}

// payment_method_kakao_pay
extension Stripe.Shared {
    public struct KakaoPay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_klarna
extension Stripe.Shared {
    public struct Klarna: Codable, Hashable, Sendable {
        /// The customer's date of birth, if provided.
        public var dob: Stripe.Shared.Dob?

        public init(
            dob: Stripe.Shared.Dob? = nil
        ) {
            self.dob = dob
        }
    }
}

// payment_method_card_wallet_masterpass
extension Stripe.Shared {
    public struct Masterpass: Codable, Hashable, Sendable {
        /// Owner's verified billing address.
        public var billingAddress: Address?
        /// Owner's verified email.
        public var email: String?
        /// Owner's verified full name.
        public var name: String?
        /// Owner's verified shipping address.
        public var shippingAddress: Address?

        public init(
            billingAddress: Address? = nil,
            email: String? = nil,
            name: String? = nil,
            shippingAddress: Address? = nil
        ) {
            self.billingAddress = billingAddress
            self.email = email
            self.name = name
            self.shippingAddress = shippingAddress
        }
    }
}

// payment_method_mb_way
extension Stripe.Shared {
    public struct MbWay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_mobilepay
extension Stripe.Shared {
    public struct Mobilepay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_multibanco
extension Stripe.Shared {
    public struct Multibanco: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_naver_pay
extension Stripe.Shared {
    public struct NaverPay: Codable, Hashable, Sendable {
        /// Uniquely identifies this particular Naver Pay account.
        public var buyerId: String?
        /// Whether to fund this transaction with Naver Pay points or a card.
        public var funding: Funding?

        public init(
            buyerId: String? = nil,
            funding: Funding? = nil
        ) {
            self.buyerId = buyerId
            self.funding = funding
        }

        /// Whether to fund this transaction with Naver Pay points or a card.
        public enum Funding: String, Codable, Hashable, Sendable {
            case card
            case points
        }
    }
}

// networks
extension Stripe.Shared {
    public struct Networks: Codable, Hashable, Sendable {
        /// All networks available for selection via payment_method_options.card.network.
        public var available: [String]?
        /// The preferred network for co-branded cards.
        public var preferred: String?

        public init(
            available: [String]? = nil,
            preferred: String? = nil
        ) {
            self.available = available
            self.preferred = preferred
        }
    }
}

// payment_method_nz_bank_account
extension Stripe.Shared {
    public struct NzBankAccount: Codable, Hashable, Sendable {
        /// The name on the bank account.
        public var accountHolderName: String?
        /// The numeric code for the bank account's bank.
        public var bankCode: String?
        /// The name of the bank.
        public var bankName: String?
        /// The numeric code for the bank account's bank branch.
        public var branchCode: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// The suffix of the bank account number.
        public var suffix: String?

        public init(
            accountHolderName: String? = nil,
            bankCode: String? = nil,
            bankName: String? = nil,
            branchCode: String? = nil,
            last4: String? = nil,
            suffix: String? = nil
        ) {
            self.accountHolderName = accountHolderName
            self.bankCode = bankCode
            self.bankName = bankName
            self.branchCode = branchCode
            self.last4 = last4
            self.suffix = suffix
        }
    }
}

// payment_method_details_card_present_offline
extension Stripe.Shared {
    public struct Offline: Codable, Hashable, Sendable {
        /// Time at which the payment was collected while offline.
        public var storedAt: Date?
        /// The method used to process this payment method offline.
        public var `type`: String?

        public init(
            storedAt: Date? = nil,
            `type`: String? = nil
        ) {
            self.storedAt = storedAt
            self.`type` = `type`
        }
    }
}

// payment_method_oxxo
extension Stripe.Shared {
    public struct Oxxo: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_p24
extension Stripe.Shared {
    public struct P24: Codable, Hashable, Sendable {
        /// The customer's bank, if provided.
        public var bank: Bank?

        public init(
            bank: Bank? = nil
        ) {
            self.bank = bank
        }

        /// The customer's bank, if provided.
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
}

// payment_method_pay_by_bank
extension Stripe.Shared {
    public struct PayByBank: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_payco
extension Stripe.Shared {
    public struct Payco: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_acss_debit
extension Stripe.Shared {
    public struct PaymentMethodAcssDebit: Codable, Hashable, Sendable {
        /// Name of the bank associated with the bank account.
        public var bankName: String?
        /// Uniquely identifies this particular bank account.
        public var fingerprint: String?
        /// Institution number of the bank account.
        public var institutionNumber: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// Transit number of the bank account.
        public var transitNumber: String?

        public init(
            bankName: String? = nil,
            fingerprint: String? = nil,
            institutionNumber: String? = nil,
            last4: String? = nil,
            transitNumber: String? = nil
        ) {
            self.bankName = bankName
            self.fingerprint = fingerprint
            self.institutionNumber = institutionNumber
            self.last4 = last4
            self.transitNumber = transitNumber
        }
    }
}

// payment_method_bancontact
extension Stripe.Shared {
    public struct PaymentMethodBancontact: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_card_present
extension Stripe.Shared {
    public struct PaymentMethodCardPresent: Codable, Hashable, Sendable {
        /// Card brand.
        public var brand: String?
        /// The product code that identifies the specific program or product associated with a card.
        public var brandProduct: String?
        /// The cardholder name as read from the card, in ISO 7813 format.
        public var cardholderName: String?
        /// Two-letter ISO code representing the country of the card.
        public var country: String?
        /// A high-level description of the type of cards issued in this range.
        public var description: String?
        /// Two-digit number representing the card's expiration month.
        public var expMonth: Int?
        /// Four-digit number representing the card's expiration year.
        public var expYear: Int?
        /// Uniquely identifies this particular card number.
        public var fingerprint: String?
        /// Card funding type.
        public var funding: String?
        /// Issuer identification number of the card.
        public var iin: String?
        /// The name of the card's issuing bank.
        public var issuer: String?
        /// The last four digits of the card.
        public var last4: String?
        /// Contains information about card networks that can be used to process the payment.
        public var networks: Stripe.Shared.PaymentMethodCardPresentNetworks?
        /// Details about payment methods collected offline.
        public var offline: Stripe.Shared.Offline?
        /// The languages that the issuing bank recommends using for localizing any customer-facing text, as read from the card.
        public var preferredLocales: [String]?
        /// How card details were read in this transaction.
        public var readMethod: ReadMethod?
        public var wallet: Stripe.Shared.Wallet?

        public init(
            brand: String? = nil,
            brandProduct: String? = nil,
            cardholderName: String? = nil,
            country: String? = nil,
            description: String? = nil,
            expMonth: Int? = nil,
            expYear: Int? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            iin: String? = nil,
            issuer: String? = nil,
            last4: String? = nil,
            networks: Stripe.Shared.PaymentMethodCardPresentNetworks? = nil,
            offline: Stripe.Shared.Offline? = nil,
            preferredLocales: [String]? = nil,
            readMethod: ReadMethod? = nil,
            wallet: Stripe.Shared.Wallet? = nil
        ) {
            self.brand = brand
            self.brandProduct = brandProduct
            self.cardholderName = cardholderName
            self.country = country
            self.description = description
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.iin = iin
            self.issuer = issuer
            self.last4 = last4
            self.networks = networks
            self.offline = offline
            self.preferredLocales = preferredLocales
            self.readMethod = readMethod
            self.wallet = wallet
        }

        /// How card details were read in this transaction.
        public enum ReadMethod: String, Codable, Hashable, Sendable {
            case contactEmv = "contact_emv"
            case contactlessEmv = "contactless_emv"
            case contactlessMagstripeMode = "contactless_magstripe_mode"
            case magneticStripeFallback = "magnetic_stripe_fallback"
            case magneticStripeTrack2 = "magnetic_stripe_track2"
        }
    }
}

// payment_method_card_present_networks
extension Stripe.Shared {
    public struct PaymentMethodCardPresentNetworks: Codable, Hashable, Sendable {
        /// All networks available for selection via payment_method_options.card.network.
        public var available: [String]?
        /// The preferred network for the card.
        public var preferred: String?

        public init(
            available: [String]? = nil,
            preferred: String? = nil
        ) {
            self.available = available
            self.preferred = preferred
        }
    }
}

// payment_method_card_wallet_apple_pay
extension Stripe.Shared {
    public struct PaymentMethodCardWalletApplePay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_card_wallet_google_pay
extension Stripe.Shared {
    public struct PaymentMethodCardWalletGooglePay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_crypto
extension Stripe.Shared {
    public struct PaymentMethodCrypto: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_customer_balance
extension Stripe.Shared {
    public struct PaymentMethodCustomerBalance: Codable, Hashable, Sendable {
        public init() {}
    }
}

// card_generated_from_payment_method_details
extension Stripe.Shared {
    public struct PaymentMethodDetails: Codable, Hashable, Sendable {
        public var cardPresent: Stripe.Shared.CardPresent?
        /// The type of payment method transaction-specific details from the transaction that generated this `card` payment.
        public var `type`: String?

        public init(
            cardPresent: Stripe.Shared.CardPresent? = nil,
            `type`: String? = nil
        ) {
            self.cardPresent = cardPresent
            self.`type` = `type`
        }
    }
}

// payment_method_fpx
extension Stripe.Shared {
    public struct PaymentMethodFpx: Codable, Hashable, Sendable {
        /// Account holder type, if provided.
        public var accountHolderType: AccountHolderType?
        /// The customer's bank, if provided.
        public var bank: Bank?

        public init(
            accountHolderType: AccountHolderType? = nil,
            bank: Bank? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.bank = bank
        }

        /// Account holder type, if provided.
        public enum AccountHolderType: String, Codable, Hashable, Sendable {
            case company
            case individual
        }

        /// The customer's bank, if provided.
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
}

// payment_method_grabpay
extension Stripe.Shared {
    public struct PaymentMethodGrabpay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_interac_present
extension Stripe.Shared {
    public struct PaymentMethodInteracPresent: Codable, Hashable, Sendable {
        /// Card brand.
        public var brand: String?
        /// The cardholder name as read from the card, in ISO 7813 format.
        public var cardholderName: String?
        /// Two-letter ISO code representing the country of the card.
        public var country: String?
        /// A high-level description of the type of cards issued in this range.
        public var description: String?
        /// Two-digit number representing the card's expiration month.
        public var expMonth: Int?
        /// Four-digit number representing the card's expiration year.
        public var expYear: Int?
        /// Uniquely identifies this particular card number.
        public var fingerprint: String?
        /// Card funding type.
        public var funding: String?
        /// Issuer identification number of the card.
        public var iin: String?
        /// The name of the card's issuing bank.
        public var issuer: String?
        /// The last four digits of the card.
        public var last4: String?
        /// Contains information about card networks that can be used to process the payment.
        public var networks: Stripe.Shared.PaymentMethodCardPresentNetworks?
        /// The languages that the issuing bank recommends using for localizing any customer-facing text, as read from the card.
        public var preferredLocales: [String]?
        /// How card details were read in this transaction.
        public var readMethod: ReadMethod?

        public init(
            brand: String? = nil,
            cardholderName: String? = nil,
            country: String? = nil,
            description: String? = nil,
            expMonth: Int? = nil,
            expYear: Int? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            iin: String? = nil,
            issuer: String? = nil,
            last4: String? = nil,
            networks: Stripe.Shared.PaymentMethodCardPresentNetworks? = nil,
            preferredLocales: [String]? = nil,
            readMethod: ReadMethod? = nil
        ) {
            self.brand = brand
            self.cardholderName = cardholderName
            self.country = country
            self.description = description
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.iin = iin
            self.issuer = issuer
            self.last4 = last4
            self.networks = networks
            self.preferredLocales = preferredLocales
            self.readMethod = readMethod
        }

        /// How card details were read in this transaction.
        public enum ReadMethod: String, Codable, Hashable, Sendable {
            case contactEmv = "contact_emv"
            case contactlessEmv = "contactless_emv"
            case contactlessMagstripeMode = "contactless_magstripe_mode"
            case magneticStripeFallback = "magnetic_stripe_fallback"
            case magneticStripeTrack2 = "magnetic_stripe_track2"
        }
    }
}

// payment_method_konbini
extension Stripe.Shared {
    public struct PaymentMethodKonbini: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_kr_card
extension Stripe.Shared {
    public struct PaymentMethodKrCard: Codable, Hashable, Sendable {
        /// The local credit or debit card brand.
        public var brand: Brand?
        /// The last four digits of the card.
        public var last4: String?

        public init(
            brand: Brand? = nil,
            last4: String? = nil
        ) {
            self.brand = brand
            self.last4 = last4
        }

        /// The local credit or debit card brand.
        public enum Brand: String, Codable, Hashable, Sendable {
            case bc
            case citi
            case hana
            case hyundai
            case jeju
            case jeonbuk
            case kakaobank
            case kbank
            case kdbbank
            case kookmin
            case kwangju
            case lotte
            case mg
            case nh
            case post
            case samsung
            case savingsbank
            case shinhan
            case shinhyup
            case suhyup
            case tossbank
            case woori
        }
    }
}

// payment_method_paypal
extension Stripe.Shared {
    public struct PaymentMethodPaypal: Codable, Hashable, Sendable {
        /// Two-letter ISO code representing the buyer's country.
        public var country: String?
        /// Owner's email.
        public var payerEmail: String?
        /// PayPal account PayerID.
        public var payerId: String?

        public init(
            country: String? = nil,
            payerEmail: String? = nil,
            payerId: String? = nil
        ) {
            self.country = country
            self.payerEmail = payerEmail
            self.payerId = payerId
        }
    }
}

// payment_method_payto
extension Stripe.Shared {
    public struct PaymentMethodPayto: Codable, Hashable, Sendable {
        /// Bank-State-Branch number of the bank account.
        public var bsbNumber: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// The PayID alias for the bank account.
        public var payId: String?

        public init(
            bsbNumber: String? = nil,
            last4: String? = nil,
            payId: String? = nil
        ) {
            self.bsbNumber = bsbNumber
            self.last4 = last4
            self.payId = payId
        }
    }
}

// payment_method_samsung_pay
extension Stripe.Shared {
    public struct PaymentMethodSamsungPay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_us_bank_account
extension Stripe.Shared {
    public struct PaymentMethodUsBankAccount: Codable, Hashable, Sendable {
        /// Account holder type: individual or company.
        public var accountHolderType: AccountHolderType?
        /// Account type: checkings or savings.
        public var accountType: AccountType?
        /// The name of the bank.
        public var bankName: String?
        /// The ID of the Financial Connections Account used to create the payment method.
        public var financialConnectionsAccount: String?
        /// Uniquely identifies this particular bank account.
        public var fingerprint: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// Contains information about US bank account networks that can be used.
        public var networks: Stripe.Shared.UsBankAccountNetworks?
        /// Routing number of the bank account.
        public var routingNumber: String?
        /// Contains information about the future reusability of this PaymentMethod.
        public var statusDetails: Stripe.Shared.StatusDetails?

        public init(
            accountHolderType: AccountHolderType? = nil,
            accountType: AccountType? = nil,
            bankName: String? = nil,
            financialConnectionsAccount: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            networks: Stripe.Shared.UsBankAccountNetworks? = nil,
            routingNumber: String? = nil,
            statusDetails: Stripe.Shared.StatusDetails? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountType = accountType
            self.bankName = bankName
            self.financialConnectionsAccount = financialConnectionsAccount
            self.fingerprint = fingerprint
            self.last4 = last4
            self.networks = networks
            self.routingNumber = routingNumber
            self.statusDetails = statusDetails
        }

        /// Account holder type: individual or company.
        public enum AccountHolderType: String, Codable, Hashable, Sendable {
            case company
            case individual
        }

        /// Account type: checkings or savings.
        public enum AccountType: String, Codable, Hashable, Sendable {
            case checking
            case savings
        }
    }
}

// payment_method_paynow
extension Stripe.Shared {
    public struct Paynow: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_paypay
extension Stripe.Shared {
    public struct Paypay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_pix
extension Stripe.Shared {
    public struct Pix: Codable, Hashable, Sendable {
        /// Uniquely identifies this particular Pix account.
        public var fingerprint: String?

        public init(
            fingerprint: String? = nil
        ) {
            self.fingerprint = fingerprint
        }
    }
}

// payment_method_promptpay
extension Stripe.Shared {
    public struct Promptpay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// radar_radar_options
extension Stripe.Shared {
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
}

// payment_method_details_card_present_receipt
extension Stripe.Shared {
    public struct Receipt: Codable, Hashable, Sendable {
        /// The type of account being debited or credited.
        public var accountType: AccountType?
        /// The Application Cryptogram, a unique value generated by the card to authenticate the transaction with issuers.
        public var applicationCryptogram: String?
        /// The Application Identifier (AID) on the card used to determine which networks are eligible to process the transaction.
        public var applicationPreferredName: String?
        /// Identifier for this transaction.
        public var authorizationCode: String?
        /// EMV tag 8A.
        public var authorizationResponseCode: String?
        /// Describes the method used by the cardholder to verify ownership of the card.
        public var cardholderVerificationMethod: String?
        /// Similar to the application_preferred_name, identifying the applications (AIDs) available on the card.
        public var dedicatedFileName: String?
        /// A 5-byte string that records the checks and validations that occur between the card and the terminal.
        public var terminalVerificationResults: String?
        /// An indication of which steps were completed during the card read process.
        public var transactionStatusInformation: String?

        public init(
            accountType: AccountType? = nil,
            applicationCryptogram: String? = nil,
            applicationPreferredName: String? = nil,
            authorizationCode: String? = nil,
            authorizationResponseCode: String? = nil,
            cardholderVerificationMethod: String? = nil,
            dedicatedFileName: String? = nil,
            terminalVerificationResults: String? = nil,
            transactionStatusInformation: String? = nil
        ) {
            self.accountType = accountType
            self.applicationCryptogram = applicationCryptogram
            self.applicationPreferredName = applicationPreferredName
            self.authorizationCode = authorizationCode
            self.authorizationResponseCode = authorizationResponseCode
            self.cardholderVerificationMethod = cardholderVerificationMethod
            self.dedicatedFileName = dedicatedFileName
            self.terminalVerificationResults = terminalVerificationResults
            self.transactionStatusInformation = transactionStatusInformation
        }

        /// The type of account being debited or credited.
        public enum AccountType: String, Codable, Hashable, Sendable {
            case checking
            case credit
            case prepaid
            case unknown
        }
    }
}

// payment_method_revolut_pay
extension Stripe.Shared {
    public struct RevolutPay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_card_wallet_samsung_pay
extension Stripe.Shared {
    public struct SamsungPay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_satispay
extension Stripe.Shared {
    public struct Satispay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_scalapay
extension Stripe.Shared {
    public struct Scalapay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_sepa_debit
extension Stripe.Shared {
    public struct SepaDebit: Codable, Hashable, Sendable {
        /// Bank code of bank associated with the bank account.
        public var bankCode: String?
        /// Branch code of bank associated with the bank account.
        public var branchCode: String?
        /// Two-letter ISO code representing the country the bank account is located in.
        public var country: String?
        /// Uniquely identifies this particular bank account.
        public var fingerprint: String?
        /// Information about the object that generated this PaymentMethod.
        public var generatedFrom: Stripe.Shared.SepaDebitGeneratedFrom?
        /// Last four characters of the IBAN.
        public var last4: String?

        public init(
            bankCode: String? = nil,
            branchCode: String? = nil,
            country: String? = nil,
            fingerprint: String? = nil,
            generatedFrom: Stripe.Shared.SepaDebitGeneratedFrom? = nil,
            last4: String? = nil
        ) {
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.country = country
            self.fingerprint = fingerprint
            self.generatedFrom = generatedFrom
            self.last4 = last4
        }
    }
}

// sepa_debit_generated_from
extension Stripe.Shared {
    public struct SepaDebitGeneratedFrom: Codable, Hashable, Sendable {
        /// The ID of the Charge that generated this PaymentMethod, if any.
        @Expandable<Stripe.Ref.Charge> public var charge: String?
        /// The ID of the SetupAttempt that generated this PaymentMethod, if any.
        @Expandable<Stripe.Ref.SetupAttempt> public var setupAttempt: String?

        public init(
            charge: String? = nil,
            setupAttempt: String? = nil
        ) {
            self._charge = Expandable(id: charge)
            self._setupAttempt = Expandable(id: setupAttempt)
        }
    }
}

// payment_method_sequra
extension Stripe.Shared {
    public struct Sequra: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_sofort
extension Stripe.Shared {
    public struct Sofort: Codable, Hashable, Sendable {
        /// Two-letter ISO code representing the country the bank account is located in.
        public var country: String?

        public init(
            country: String? = nil
        ) {
            self.country = country
        }
    }
}

// funding_instructions_bank_transfer_sort_code_record
extension Stripe.Shared {
    /// Sort Code Records contain U.K.
    public struct SortCode: Codable, Hashable, Sendable {
        public var accountHolderAddress: Address?
        /// The name of the person or business that owns the bank account.
        public var accountHolderName: String?
        /// The account number.
        public var accountNumber: String?
        public var bankAddress: Address?
        /// The six-digit sort code.
        public var sortCode: String?

        public init(
            accountHolderAddress: Address? = nil,
            accountHolderName: String? = nil,
            accountNumber: String? = nil,
            bankAddress: Address? = nil,
            sortCode: String? = nil
        ) {
            self.accountHolderAddress = accountHolderAddress
            self.accountHolderName = accountHolderName
            self.accountNumber = accountNumber
            self.bankAddress = bankAddress
            self.sortCode = sortCode
        }
    }
}

// funding_instructions_bank_transfer_spei_record
extension Stripe.Shared {
    /// SPEI Records contain Mexico bank account details per the SPEI format.
    public struct Spei: Codable, Hashable, Sendable {
        public var accountHolderAddress: Address?
        /// The account holder name.
        public var accountHolderName: String?
        public var bankAddress: Address?
        /// The three-digit bank code.
        public var bankCode: String?
        /// The short banking institution name.
        public var bankName: String?
        /// The CLABE number.
        public var clabe: String?

        public init(
            accountHolderAddress: Address? = nil,
            accountHolderName: String? = nil,
            bankAddress: Address? = nil,
            bankCode: String? = nil,
            bankName: String? = nil,
            clabe: String? = nil
        ) {
            self.accountHolderAddress = accountHolderAddress
            self.accountHolderName = accountHolderName
            self.bankAddress = bankAddress
            self.bankCode = bankCode
            self.bankName = bankName
            self.clabe = clabe
        }
    }
}

// payment_method_us_bank_account_status_details
extension Stripe.Shared {
    public struct StatusDetails: Codable, Hashable, Sendable {
        public var blocked: Stripe.Shared.Blocked?

        public init(
            blocked: Stripe.Shared.Blocked? = nil
        ) {
            self.blocked = blocked
        }
    }
}

// payment_method_sunbit
extension Stripe.Shared {
    public struct Sunbit: Codable, Hashable, Sendable {
        public init() {}
    }
}

// funding_instructions_bank_transfer_swift_record
extension Stripe.Shared {
    /// SWIFT Records contain U.S.
    public struct Swift: Codable, Hashable, Sendable {
        public var accountHolderAddress: Address?
        /// The account holder name.
        public var accountHolderName: String?
        /// The account number.
        public var accountNumber: String?
        /// The account type.
        public var accountType: String?
        public var bankAddress: Address?
        /// The bank name.
        public var bankName: String?
        /// The SWIFT code.
        public var swiftCode: String?

        public init(
            accountHolderAddress: Address? = nil,
            accountHolderName: String? = nil,
            accountNumber: String? = nil,
            accountType: String? = nil,
            bankAddress: Address? = nil,
            bankName: String? = nil,
            swiftCode: String? = nil
        ) {
            self.accountHolderAddress = accountHolderAddress
            self.accountHolderName = accountHolderName
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.bankAddress = bankAddress
            self.bankName = bankName
            self.swiftCode = swiftCode
        }
    }
}

// payment_method_swish
extension Stripe.Shared {
    public struct Swish: Codable, Hashable, Sendable {
        public init() {}
    }
}

// three_d_secure_usage
extension Stripe.Shared {
    public struct ThreeDSecureUsage: Codable, Hashable, Sendable {
        /// Whether 3D Secure is supported on this card.
        public var supported: Bool?

        public init(
            supported: Bool? = nil
        ) {
            self.supported = supported
        }
    }
}

// payment_method_twint
extension Stripe.Shared {
    public struct Twint: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_upi
extension Stripe.Shared {
    public struct Upi: Codable, Hashable, Sendable {
        /// Customer's unique Virtual Payment Address.
        public var vpa: String?

        public init(
            vpa: String? = nil
        ) {
            self.vpa = vpa
        }
    }
}

// us_bank_account_networks
extension Stripe.Shared {
    public struct UsBankAccountNetworks: Codable, Hashable, Sendable {
        /// The preferred network.
        public var preferred: String?
        /// All supported networks.
        public var supported: [Supported]?

        public init(
            preferred: String? = nil,
            supported: [Supported]? = nil
        ) {
            self.preferred = preferred
            self.supported = supported
        }

        public enum Supported: String, Codable, Hashable, Sendable {
            case ach
            case usDomesticWire = "us_domestic_wire"
        }
    }
}

// payment_method_card_wallet_visa_checkout
extension Stripe.Shared {
    public struct VisaCheckout: Codable, Hashable, Sendable {
        /// Owner's verified billing address.
        public var billingAddress: Address?
        /// Owner's verified email.
        public var email: String?
        /// Owner's verified full name.
        public var name: String?
        /// Owner's verified shipping address.
        public var shippingAddress: Address?

        public init(
            billingAddress: Address? = nil,
            email: String? = nil,
            name: String? = nil,
            shippingAddress: Address? = nil
        ) {
            self.billingAddress = billingAddress
            self.email = email
            self.name = name
            self.shippingAddress = shippingAddress
        }
    }
}

// payment_flows_private_payment_methods_card_present_common_wallet
extension Stripe.Shared {
    public struct Wallet: Codable, Hashable, Sendable {
        /// The type of mobile wallet, one of `apple_pay`, `google_pay`, `samsung_pay`, or `unknown`.
        public var `type`: Type?

        public init(
            `type`: Type? = nil
        ) {
            self.`type` = `type`
        }

        /// The type of mobile wallet, one of `apple_pay`, `google_pay`, `samsung_pay`, or `unknown`.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case applePay = "apple_pay"
            case googlePay = "google_pay"
            case samsungPay = "samsung_pay"
            case unknown
        }
    }
}

// payment_method_wechat_pay
extension Stripe.Shared {
    public struct WechatPay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// funding_instructions_bank_transfer_zengin_record
extension Stripe.Shared {
    /// Zengin Records contain Japan bank account details per the Zengin format.
    public struct Zengin: Codable, Hashable, Sendable {
        public var accountHolderAddress: Address?
        /// The account holder name.
        public var accountHolderName: String?
        /// The account number.
        public var accountNumber: String?
        /// The bank account type.
        public var accountType: String?
        public var bankAddress: Address?
        /// The bank code of the account.
        public var bankCode: String?
        /// The bank name of the account.
        public var bankName: String?
        /// The branch code of the account.
        public var branchCode: String?
        /// The branch name of the account.
        public var branchName: String?

        public init(
            accountHolderAddress: Address? = nil,
            accountHolderName: String? = nil,
            accountNumber: String? = nil,
            accountType: String? = nil,
            bankAddress: Address? = nil,
            bankCode: String? = nil,
            bankName: String? = nil,
            branchCode: String? = nil,
            branchName: String? = nil
        ) {
            self.accountHolderAddress = accountHolderAddress
            self.accountHolderName = accountHolderName
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.bankAddress = bankAddress
            self.bankCode = bankCode
            self.bankName = bankName
            self.branchCode = branchCode
            self.branchName = branchName
        }
    }
}

// payment_method_zip
extension Stripe.Shared {
    public struct Zip: Codable, Hashable, Sendable {
        public init() {}
    }
}
