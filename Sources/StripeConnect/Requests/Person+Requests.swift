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

extension Stripe.Connect.Person {
    public enum Create {}
    public enum Delete {}
    public enum List {}
    public enum Retrieve {}
    public enum Update {}
}

// POST /v1/accounts/{account}/persons
extension Stripe.Connect.Person.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// Details on the legal guardian's or authorizer's acceptance of the required Stripe agreements.
        public var additionalTosAcceptances: AdditionalTosAcceptances?
        /// The person's address.
        public var address: Address?
        /// The Kana variation of the person's address (Japan only).
        public var addressKana: AddressKana?
        /// The Kanji variation of the person's address (Japan only).
        public var addressKanji: AddressKanji?
        /// The person's date of birth.
        public var dob: Stripe.Clearable<Dob>?
        /// Documents that may be submitted to satisfy various informational requests.
        public var documents: Documents?
        /// The person's email address.
        public var email: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The person's first name.
        public var firstName: String?
        /// The Kana variation of the person's first name (Japan only).
        public var firstNameKana: String?
        /// The Kanji variation of the person's first name (Japan only).
        public var firstNameKanji: String?
        /// A list of alternate names or aliases that the person is known by.
        public var fullNameAliases: Stripe.Clearable<[String]>?
        /// The person's gender (International regulations require either "male" or "female").
        public var gender: String?
        /// The person's ID number, as appropriate for their country.
        public var idNumber: String?
        /// The person's secondary ID number, as appropriate for their country, will be used for enhanced verification checks.
        public var idNumberSecondary: String?
        /// The person's last name.
        public var lastName: String?
        /// The Kana variation of the person's last name (Japan only).
        public var lastNameKana: String?
        /// The Kanji variation of the person's last name (Japan only).
        public var lastNameKanji: String?
        /// The person's maiden name.
        public var maidenName: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// The country where the person is a national.
        public var nationality: String?
        /// A person token, used to securely provide details to the person.
        public var personToken: String?
        /// The person's phone number.
        public var phone: String?
        /// Indicates if the person or any of their representatives, family members, or other closely related persons, declares.
        public var politicalExposure: PoliticalExposure?
        /// The person's registered address.
        public var registeredAddress: RegisteredAddress?
        /// The relationship that this person has with the account's legal entity.
        public var relationship: Relationship?
        /// The last four digits of the person's Social Security number (U.S.
        public var ssnLast4: String?
        /// Demographic data related to the person.
        public var usCfpbData: UsCfpbData?
        /// The person's verification status.
        public var verification: Verification?

        public init(
            additionalTosAcceptances: AdditionalTosAcceptances? = nil,
            address: Address? = nil,
            addressKana: AddressKana? = nil,
            addressKanji: AddressKanji? = nil,
            dob: Stripe.Clearable<Dob>? = nil,
            documents: Documents? = nil,
            email: String? = nil,
            expand: [String]? = nil,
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
            nationality: String? = nil,
            personToken: String? = nil,
            phone: String? = nil,
            politicalExposure: PoliticalExposure? = nil,
            registeredAddress: RegisteredAddress? = nil,
            relationship: Relationship? = nil,
            ssnLast4: String? = nil,
            usCfpbData: UsCfpbData? = nil,
            verification: Verification? = nil
        ) {
            self.additionalTosAcceptances = additionalTosAcceptances
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.dob = dob
            self.documents = documents
            self.email = email
            self.expand = expand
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
            self.nationality = nationality
            self.personToken = personToken
            self.phone = phone
            self.politicalExposure = politicalExposure
            self.registeredAddress = registeredAddress
            self.relationship = relationship
            self.ssnLast4 = ssnLast4
            self.usCfpbData = usCfpbData
            self.verification = verification
        }

        public enum PoliticalExposure: String, Codable, Hashable, Sendable {
            case existing
            case none
        }

        /// Details on the legal guardian's or authorizer's acceptance of the required Stripe agreements.
        public struct AdditionalTosAcceptances: Codable, Hashable, Sendable {
            /// Details on the legal guardian's acceptance of the main Stripe service agreement.
            public var account: Account?

            public init(
                account: Account? = nil
            ) {
                self.account = account
            }

            /// Details on the legal guardian's acceptance of the main Stripe service agreement.
            public struct Account: Codable, Hashable, Sendable {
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

        /// The person's address.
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

        /// The Kana variation of the person's address (Japan only).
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

        /// The Kanji variation of the person's address (Japan only).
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

        /// Documents that may be submitted to satisfy various informational requests.
        public struct Documents: Codable, Hashable, Sendable {
            /// One or more documents that demonstrate proof that this person is authorized to represent the company.
            public var companyAuthorization: CompanyAuthorization?
            /// One or more documents showing the person's passport page with photo and personal data.
            public var passport: Passport?
            /// One or more documents showing the person's visa required for living in the country where they are residing.
            public var visa: Visa?

            public init(
                companyAuthorization: CompanyAuthorization? = nil,
                passport: Passport? = nil,
                visa: Visa? = nil
            ) {
                self.companyAuthorization = companyAuthorization
                self.passport = passport
                self.visa = visa
            }

            /// One or more documents that demonstrate proof that this person is authorized to represent the company.
            public struct CompanyAuthorization: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents showing the person's passport page with photo and personal data.
            public struct Passport: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents showing the person's visa required for living in the country where they are residing.
            public struct Visa: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }
        }

        /// The person's registered address.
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

        /// The relationship that this person has with the account's legal entity.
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
            public var percentOwnership: Stripe.Clearable<Decimal>?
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
                percentOwnership: Stripe.Clearable<Decimal>? = nil,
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

        /// Demographic data related to the person.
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

            /// The persons ethnicity details.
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

            /// The persons race details.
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

        /// The person's verification status.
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

    public typealias Response = Stripe.Connect.Person
}

// DELETE /v1/accounts/{account}/persons/{person}
extension Stripe.Connect.Person.Delete {
    public typealias Response = DeletedObject<Stripe.Connect.Person>
}

// GET /v1/accounts/{account}/persons
extension Stripe.Connect.Person.List {
    public struct Request: Codable, Hashable, Sendable {
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// Filters on the list of people returned based on the person's relationship to the account's company.
        public var relationship: Relationship?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            relationship: Relationship? = nil,
            startingAfter: String? = nil
        ) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.relationship = relationship
            self.startingAfter = startingAfter
        }

        /// Filters on the list of people returned based on the person's relationship to the account's company.
        public struct Relationship: Codable, Hashable, Sendable {
            /// A filter on the list of people returned based on whether these people are authorizers of the account's representative.
            public var authorizer: Bool?
            /// A filter on the list of people returned based on whether these people are directors of the account's company.
            public var director: Bool?
            /// A filter on the list of people returned based on whether these people are executives of the account's company.
            public var executive: Bool?
            /// A filter on the list of people returned based on whether these people are legal guardians of the account's.
            public var legalGuardian: Bool?
            /// A filter on the list of people returned based on whether these people are owners of the account's company.
            public var owner: Bool?
            /// A filter on the list of people returned based on whether these people are the representative of the account's company.
            public var representative: Bool?

            public init(
                authorizer: Bool? = nil,
                director: Bool? = nil,
                executive: Bool? = nil,
                legalGuardian: Bool? = nil,
                owner: Bool? = nil,
                representative: Bool? = nil
            ) {
                self.authorizer = authorizer
                self.director = director
                self.executive = executive
                self.legalGuardian = legalGuardian
                self.owner = owner
                self.representative = representative
            }
        }
    }

    public typealias Response = Stripe.Page<Stripe.Connect.Person>
}

// GET /v1/accounts/{account}/persons/{person}
extension Stripe.Connect.Person.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Connect.Person
}

// POST /v1/accounts/{account}/persons/{person}
extension Stripe.Connect.Person.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// Details on the legal guardian's or authorizer's acceptance of the required Stripe agreements.
        public var additionalTosAcceptances: AdditionalTosAcceptances?
        /// The person's address.
        public var address: Address?
        /// The Kana variation of the person's address (Japan only).
        public var addressKana: AddressKana?
        /// The Kanji variation of the person's address (Japan only).
        public var addressKanji: AddressKanji?
        /// The person's date of birth.
        public var dob: Stripe.Clearable<Dob>?
        /// Documents that may be submitted to satisfy various informational requests.
        public var documents: Documents?
        /// The person's email address.
        public var email: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The person's first name.
        public var firstName: String?
        /// The Kana variation of the person's first name (Japan only).
        public var firstNameKana: String?
        /// The Kanji variation of the person's first name (Japan only).
        public var firstNameKanji: String?
        /// A list of alternate names or aliases that the person is known by.
        public var fullNameAliases: Stripe.Clearable<[String]>?
        /// The person's gender (International regulations require either "male" or "female").
        public var gender: String?
        /// The person's ID number, as appropriate for their country.
        public var idNumber: String?
        /// The person's secondary ID number, as appropriate for their country, will be used for enhanced verification checks.
        public var idNumberSecondary: String?
        /// The person's last name.
        public var lastName: String?
        /// The Kana variation of the person's last name (Japan only).
        public var lastNameKana: String?
        /// The Kanji variation of the person's last name (Japan only).
        public var lastNameKanji: String?
        /// The person's maiden name.
        public var maidenName: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// The country where the person is a national.
        public var nationality: String?
        /// A person token, used to securely provide details to the person.
        public var personToken: String?
        /// The person's phone number.
        public var phone: String?
        /// Indicates if the person or any of their representatives, family members, or other closely related persons, declares.
        public var politicalExposure: PoliticalExposure?
        /// The person's registered address.
        public var registeredAddress: RegisteredAddress?
        /// The relationship that this person has with the account's legal entity.
        public var relationship: Relationship?
        /// The last four digits of the person's Social Security number (U.S.
        public var ssnLast4: String?
        /// Demographic data related to the person.
        public var usCfpbData: UsCfpbData?
        /// The person's verification status.
        public var verification: Verification?

        public init(
            additionalTosAcceptances: AdditionalTosAcceptances? = nil,
            address: Address? = nil,
            addressKana: AddressKana? = nil,
            addressKanji: AddressKanji? = nil,
            dob: Stripe.Clearable<Dob>? = nil,
            documents: Documents? = nil,
            email: String? = nil,
            expand: [String]? = nil,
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
            nationality: String? = nil,
            personToken: String? = nil,
            phone: String? = nil,
            politicalExposure: PoliticalExposure? = nil,
            registeredAddress: RegisteredAddress? = nil,
            relationship: Relationship? = nil,
            ssnLast4: String? = nil,
            usCfpbData: UsCfpbData? = nil,
            verification: Verification? = nil
        ) {
            self.additionalTosAcceptances = additionalTosAcceptances
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.dob = dob
            self.documents = documents
            self.email = email
            self.expand = expand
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
            self.nationality = nationality
            self.personToken = personToken
            self.phone = phone
            self.politicalExposure = politicalExposure
            self.registeredAddress = registeredAddress
            self.relationship = relationship
            self.ssnLast4 = ssnLast4
            self.usCfpbData = usCfpbData
            self.verification = verification
        }

        public enum PoliticalExposure: String, Codable, Hashable, Sendable {
            case existing
            case none
        }

        /// Details on the legal guardian's or authorizer's acceptance of the required Stripe agreements.
        public struct AdditionalTosAcceptances: Codable, Hashable, Sendable {
            /// Details on the legal guardian's acceptance of the main Stripe service agreement.
            public var account: Account?

            public init(
                account: Account? = nil
            ) {
                self.account = account
            }

            /// Details on the legal guardian's acceptance of the main Stripe service agreement.
            public struct Account: Codable, Hashable, Sendable {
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

        /// The person's address.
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

        /// The Kana variation of the person's address (Japan only).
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

        /// The Kanji variation of the person's address (Japan only).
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

        /// Documents that may be submitted to satisfy various informational requests.
        public struct Documents: Codable, Hashable, Sendable {
            /// One or more documents that demonstrate proof that this person is authorized to represent the company.
            public var companyAuthorization: CompanyAuthorization?
            /// One or more documents showing the person's passport page with photo and personal data.
            public var passport: Passport?
            /// One or more documents showing the person's visa required for living in the country where they are residing.
            public var visa: Visa?

            public init(
                companyAuthorization: CompanyAuthorization? = nil,
                passport: Passport? = nil,
                visa: Visa? = nil
            ) {
                self.companyAuthorization = companyAuthorization
                self.passport = passport
                self.visa = visa
            }

            /// One or more documents that demonstrate proof that this person is authorized to represent the company.
            public struct CompanyAuthorization: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents showing the person's passport page with photo and personal data.
            public struct Passport: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }

            /// One or more documents showing the person's visa required for living in the country where they are residing.
            public struct Visa: Codable, Hashable, Sendable {
                /// One or more document ids returned by a file upload with a `purpose` value of `account_requirement`.
                public var files: [String]?

                public init(
                    files: [String]? = nil
                ) {
                    self.files = files
                }
            }
        }

        /// The person's registered address.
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

        /// The relationship that this person has with the account's legal entity.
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
            public var percentOwnership: Stripe.Clearable<Decimal>?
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
                percentOwnership: Stripe.Clearable<Decimal>? = nil,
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

        /// Demographic data related to the person.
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

            /// The persons ethnicity details.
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

            /// The persons race details.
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

        /// The person's verification status.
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

    public typealias Response = Stripe.Connect.Person
}
