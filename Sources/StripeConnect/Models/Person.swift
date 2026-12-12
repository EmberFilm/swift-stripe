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
    /// This is an object representing a person associated with a Stripe account.
    public struct Person: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The account the person is associated with.
        public var account: String?
        public var additionalTosAcceptances: AdditionalTosAcceptances?
        public var address: Address?
        /// The Kana variation of the person's address (Japan only).
        public var addressKana: Stripe.Shared.LegalEntityJapanAddress?
        /// The Kanji variation of the person's address (Japan only).
        public var addressKanji: Stripe.Shared.LegalEntityJapanAddress?
        /// Time at which the object was created.
        public var created: Date?
        public var dob: Dob?
        /// The person's email address.
        public var email: String?
        /// The person's first name.
        public var firstName: String?
        /// The Kana variation of the person's first name (Japan only).
        public var firstNameKana: String?
        /// The Kanji variation of the person's first name (Japan only).
        public var firstNameKanji: String?
        /// A list of alternate names or aliases that the person is known by.
        public var fullNameAliases: [String]?
        /// Information about the upcoming new requirements for this person, including what information needs to be collected.
        public var futureRequirements: FutureRequirements?
        /// The person's gender.
        public var gender: String?
        /// Whether the person's `id_number` was provided.
        public var idNumberProvided: Bool?
        /// Whether the person's `id_number_secondary` was provided.
        public var idNumberSecondaryProvided: Bool?
        /// The person's last name.
        public var lastName: String?
        /// The Kana variation of the person's last name (Japan only).
        public var lastNameKana: String?
        /// The Kanji variation of the person's last name (Japan only).
        public var lastNameKanji: String?
        /// The person's maiden name.
        public var maidenName: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The country where the person is a national.
        public var nationality: String?
        /// The person's phone number.
        public var phone: String?
        /// Indicates if the person or any of their representatives, family members, or other closely related persons, declares.
        public var politicalExposure: PoliticalExposure?
        public var registeredAddress: Address?
        public var relationship: Relationship?
        /// Information about the requirements for this person, including what information needs to be collected, and by when.
        public var requirements: Requirements?
        /// Whether the last four digits of the person's Social Security number have been provided (U.S.
        public var ssnLast4Provided: Bool?
        /// Demographic data related to the person.
        public var usCfpbData: UsCfpbData?
        public var verification: Verification?

        public init(
            id: ID,
            object: String,
            account: String? = nil,
            additionalTosAcceptances: AdditionalTosAcceptances? = nil,
            address: Address? = nil,
            addressKana: Stripe.Shared.LegalEntityJapanAddress? = nil,
            addressKanji: Stripe.Shared.LegalEntityJapanAddress? = nil,
            created: Date? = nil,
            dob: Dob? = nil,
            email: String? = nil,
            firstName: String? = nil,
            firstNameKana: String? = nil,
            firstNameKanji: String? = nil,
            fullNameAliases: [String]? = nil,
            futureRequirements: FutureRequirements? = nil,
            gender: String? = nil,
            idNumberProvided: Bool? = nil,
            idNumberSecondaryProvided: Bool? = nil,
            lastName: String? = nil,
            lastNameKana: String? = nil,
            lastNameKanji: String? = nil,
            maidenName: String? = nil,
            metadata: [String: String]? = nil,
            nationality: String? = nil,
            phone: String? = nil,
            politicalExposure: PoliticalExposure? = nil,
            registeredAddress: Address? = nil,
            relationship: Relationship? = nil,
            requirements: Requirements? = nil,
            ssnLast4Provided: Bool? = nil,
            usCfpbData: UsCfpbData? = nil,
            verification: Verification? = nil
        ) {
            self.id = id
            self.object = object
            self.account = account
            self.additionalTosAcceptances = additionalTosAcceptances
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.created = created
            self.dob = dob
            self.email = email
            self.firstName = firstName
            self.firstNameKana = firstNameKana
            self.firstNameKanji = firstNameKanji
            self.fullNameAliases = fullNameAliases
            self.futureRequirements = futureRequirements
            self.gender = gender
            self.idNumberProvided = idNumberProvided
            self.idNumberSecondaryProvided = idNumberSecondaryProvided
            self.lastName = lastName
            self.lastNameKana = lastNameKana
            self.lastNameKanji = lastNameKanji
            self.maidenName = maidenName
            self.metadata = metadata
            self.nationality = nationality
            self.phone = phone
            self.politicalExposure = politicalExposure
            self.registeredAddress = registeredAddress
            self.relationship = relationship
            self.requirements = requirements
            self.ssnLast4Provided = ssnLast4Provided
            self.usCfpbData = usCfpbData
            self.verification = verification
        }

        /// Indicates if the person or any of their representatives, family members, or other closely related persons, declares.
        public enum PoliticalExposure: String, Codable, Hashable, Sendable {
            case existing
            case none
        }

        public struct AdditionalTosAcceptances: Codable, Hashable, Sendable {
            /// Details on the legal guardian's acceptance of the main Stripe service agreement.
            public var account: Account?

            public init(
                account: Account? = nil
            ) {
                self.account = account
            }

            public struct Account: Codable, Hashable, Sendable {
                /// The Unix timestamp marking when the legal guardian accepted the service agreement.
                public var date: Date?
                /// The IP address from which the legal guardian accepted the service agreement.
                public var ip: String?
                /// The user agent of the browser from which the legal guardian accepted the service agreement.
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

        public struct FutureRequirements: Codable, Hashable, Sendable {
            /// Fields that are due and can be resolved by providing the corresponding alternative fields instead.
            public var alternatives: [Stripe.Shared.Alternatives]?
            /// Fields that need to be resolved to keep the person's account enabled.
            public var currentlyDue: [String]?
            /// Fields that are `currently_due` and need to be collected again because validation or verification failed.
            public var errors: [Stripe.Shared.Errors]?
            /// Fields you must collect when all thresholds are reached.
            public var eventuallyDue: [String]?
            /// Fields that haven't been resolved by the account's `requirements.current_deadline`.
            public var pastDue: [String]?
            /// Fields that are being reviewed, or might become required depending on the results of a review.
            public var pendingVerification: [String]?

            public init(
                alternatives: [Stripe.Shared.Alternatives]? = nil,
                currentlyDue: [String]? = nil,
                errors: [Stripe.Shared.Errors]? = nil,
                eventuallyDue: [String]? = nil,
                pastDue: [String]? = nil,
                pendingVerification: [String]? = nil
            ) {
                self.alternatives = alternatives
                self.currentlyDue = currentlyDue
                self.errors = errors
                self.eventuallyDue = eventuallyDue
                self.pastDue = pastDue
                self.pendingVerification = pendingVerification
            }
        }

        public struct Relationship: Codable, Hashable, Sendable {
            /// Whether the person is the authorizer of the account's representative.
            public var authorizer: Bool?
            /// Whether the person is a director of the account's legal entity.
            public var director: Bool?
            /// Whether the person has significant responsibility to control, manage, or direct the organization.
            public var executive: Bool?
            /// Whether the person is the legal guardian of the account's representative.
            public var legalGuardian: Bool?
            /// Whether the person is an owner of the account’s legal entity.
            public var owner: Bool?
            /// The percent owned by the person of the account's legal entity.
            public var percentOwnership: Double?
            /// Whether the person is authorized as the primary representative of the account.
            public var representative: Bool?
            /// The person's title (e.g., CEO, Support Engineer).
            public var title: String?

            public init(
                authorizer: Bool? = nil,
                director: Bool? = nil,
                executive: Bool? = nil,
                legalGuardian: Bool? = nil,
                owner: Bool? = nil,
                percentOwnership: Double? = nil,
                representative: Bool? = nil,
                title: String? = nil
            ) {
                self.authorizer = authorizer
                self.director = director
                self.executive = executive
                self.legalGuardian = legalGuardian
                self.owner = owner
                self.percentOwnership = percentOwnership
                self.representative = representative
                self.title = title
            }
        }

        public struct Requirements: Codable, Hashable, Sendable {
            /// Fields that are due and can be resolved by providing the corresponding alternative fields instead.
            public var alternatives: [Stripe.Shared.Alternatives]?
            /// Fields that need to be resolved to keep the person's account enabled.
            public var currentlyDue: [String]?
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
                currentlyDue: [String]? = nil,
                errors: [Stripe.Shared.Errors]? = nil,
                eventuallyDue: [String]? = nil,
                pastDue: [String]? = nil,
                pendingVerification: [String]? = nil
            ) {
                self.alternatives = alternatives
                self.currentlyDue = currentlyDue
                self.errors = errors
                self.eventuallyDue = eventuallyDue
                self.pastDue = pastDue
                self.pendingVerification = pendingVerification
            }
        }

        public struct UsCfpbData: Codable, Hashable, Sendable {
            /// The persons ethnicity details.
            public var ethnicityDetails: EthnicityDetails?
            /// The persons race details.
            public var raceDetails: RaceDetails?
            /// The persons self-identified gender.
            public var selfIdentifiedGender: String?

            public init(
                ethnicityDetails: EthnicityDetails? = nil,
                raceDetails: RaceDetails? = nil,
                selfIdentifiedGender: String? = nil
            ) {
                self.ethnicityDetails = ethnicityDetails
                self.raceDetails = raceDetails
                self.selfIdentifiedGender = selfIdentifiedGender
            }

            public struct EthnicityDetails: Codable, Hashable, Sendable {
                /// The persons ethnicity.
                public var ethnicity: [Ethnicity]?
                /// Please specify your origin, when other is selected.
                public var ethnicityOther: String?

                public init(
                    ethnicity: [Ethnicity]? = nil,
                    ethnicityOther: String? = nil
                ) {
                    self.ethnicity = ethnicity
                    self.ethnicityOther = ethnicityOther
                }

                public enum Ethnicity: String, Codable, Hashable, Sendable {
                    case cuban
                    case hispanicOrLatino = "hispanic_or_latino"
                    case mexican
                    case notHispanicOrLatino = "not_hispanic_or_latino"
                    case otherHispanicOrLatino = "other_hispanic_or_latino"
                    case preferNotToAnswer = "prefer_not_to_answer"
                    case puertoRican = "puerto_rican"
                }
            }

            public struct RaceDetails: Codable, Hashable, Sendable {
                /// The persons race.
                public var race: [Race]?
                /// Please specify your race, when other is selected.
                public var raceOther: String?

                public init(
                    race: [Race]? = nil,
                    raceOther: String? = nil
                ) {
                    self.race = race
                    self.raceOther = raceOther
                }

                public enum Race: String, Codable, Hashable, Sendable {
                    case africanAmerican = "african_american"
                    case americanIndianOrAlaskaNative = "american_indian_or_alaska_native"
                    case asian
                    case asianIndian = "asian_indian"
                    case blackOrAfricanAmerican = "black_or_african_american"
                    case chinese
                    case ethiopian
                    case filipino
                    case guamanianOrChamorro = "guamanian_or_chamorro"
                    case haitian
                    case jamaican
                    case japanese
                    case korean
                    case nativeHawaiian = "native_hawaiian"
                    case nativeHawaiianOrOtherPacificIslander = "native_hawaiian_or_other_pacific_islander"
                    case nigerian
                    case otherAsian = "other_asian"
                    case otherBlackOrAfricanAmerican = "other_black_or_african_american"
                    case otherPacificIslander = "other_pacific_islander"
                    case preferNotToAnswer = "prefer_not_to_answer"
                    case samoan
                    case somali
                    case vietnamese
                    case white
                }
            }
        }

        public struct Verification: Codable, Hashable, Sendable {
            /// A document showing address, either a passport, local ID card, or utility bill from a well-known utility company.
            public var additionalDocument: AdditionalDocument?
            /// A user-displayable string describing the verification state for the person.
            public var details: String?
            /// One of `document_address_mismatch`, `document_dob_mismatch`, `document_duplicate_type`.
            public var detailsCode: String?
            public var document: Document?
            /// The state of verification for the person.
            public var status: String?

            public init(
                additionalDocument: AdditionalDocument? = nil,
                details: String? = nil,
                detailsCode: String? = nil,
                document: Document? = nil,
                status: String? = nil
            ) {
                self.additionalDocument = additionalDocument
                self.details = details
                self.detailsCode = detailsCode
                self.document = document
                self.status = status
            }

            public struct AdditionalDocument: Codable, Hashable, Sendable {
                /// The back of an ID returned by a file upload with a `purpose` value of `identity_document`.
                @Expandable<Stripe.Ref.File> public var back: String?
                /// A user-displayable string describing the verification state of this document.
                public var details: String?
                /// One of `document_corrupt`, `document_country_not_supported`, `document_expired`, `document_failed_copy`.
                public var detailsCode: String?
                /// The front of an ID returned by a file upload with a `purpose` value of `identity_document`.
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

            public struct Document: Codable, Hashable, Sendable {
                /// The back of an ID returned by a file upload with a `purpose` value of `identity_document`.
                @Expandable<Stripe.Ref.File> public var back: String?
                /// A user-displayable string describing the verification state of this document.
                public var details: String?
                /// One of `document_corrupt`, `document_country_not_supported`, `document_expired`, `document_failed_copy`.
                public var detailsCode: String?
                /// The front of an ID returned by a file upload with a `purpose` value of `identity_document`.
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
}

extension Stripe.Ref.Person: Stripe.ResourceReference {
    public typealias Model = Stripe.Connect.Person
}
