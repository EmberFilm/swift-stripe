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

/// A VerificationReport is the result of an attempt to collect and verify data from a user.
public struct VerificationReport: Codable, Hashable, Sendable, Identifiable {
    public typealias ID = String
    public let id: ID
    /// String representing the object's type.
    public let object: String
    /// A string to reference this user.
    public var clientReferenceId: String?
    /// Time at which the object was created.
    public var created: Date?
    public var document: Document?
    public var email: Email?
    public var idNumber: IdNumber?
    /// If the object exists in live mode, the value is `true`.
    public var livemode: Bool?
    public var options: Options?
    public var phone: Phone?
    public var selfie: Selfie?
    /// Type of report.
    public var `type`: Type?
    /// The configuration token of a verification flow from the dashboard.
    public var verificationFlow: String?
    /// ID of the VerificationSession that created this report.
    public var verificationSession: String?

    public init(
        id: ID,
        object: String,
        clientReferenceId: String? = nil,
        created: Date? = nil,
        document: Document? = nil,
        email: Email? = nil,
        idNumber: IdNumber? = nil,
        livemode: Bool? = nil,
        options: Options? = nil,
        phone: Phone? = nil,
        selfie: Selfie? = nil,
        `type`: Type? = nil,
        verificationFlow: String? = nil,
        verificationSession: String? = nil
    ) {
        self.id = id
        self.object = object
        self.clientReferenceId = clientReferenceId
        self.created = created
        self.document = document
        self.email = email
        self.idNumber = idNumber
        self.livemode = livemode
        self.options = options
        self.phone = phone
        self.selfie = selfie
        self.`type` = `type`
        self.verificationFlow = verificationFlow
        self.verificationSession = verificationSession
    }

    /// Type of report.
    public enum `Type`: String, Codable, Hashable, Sendable {
        case document
        case idNumber = "id_number"
        case verificationFlow = "verification_flow"
    }

    /// Result from a document check.
    public struct Document: Codable, Hashable, Sendable {
        /// Address as it appears in the document.
        public var address: Address?
        /// Date of birth as it appears in the document.
        public var dob: Dob?
        /// Details on the verification error.
        public var error: Error?
        /// Expiration date of the document.
        public var expirationDate: ExpirationDate?
        /// Array of File ids containing images for this document.
        public var files: [String]?
        /// First name as it appears in the document.
        public var firstName: String?
        /// Issued date of the document.
        public var issuedDate: IssuedDate?
        /// Issuing country of the document.
        public var issuingCountry: String?
        /// Last name as it appears in the document.
        public var lastName: String?
        /// Document ID number.
        public var number: String?
        /// Sex of the person in the document.
        public var sex: Sex?
        /// Status of this `document` check.
        public var status: Status?
        /// Type of the document.
        public var `type`: Type?
        /// Place of birth as it appears in the document.
        public var unparsedPlaceOfBirth: String?
        /// Sex as it appears in the document.
        public var unparsedSex: String?

        public init(
            address: Address? = nil,
            dob: Dob? = nil,
            error: Error? = nil,
            expirationDate: ExpirationDate? = nil,
            files: [String]? = nil,
            firstName: String? = nil,
            issuedDate: IssuedDate? = nil,
            issuingCountry: String? = nil,
            lastName: String? = nil,
            number: String? = nil,
            sex: Sex? = nil,
            status: Status? = nil,
            `type`: Type? = nil,
            unparsedPlaceOfBirth: String? = nil,
            unparsedSex: String? = nil
        ) {
            self.address = address
            self.dob = dob
            self.error = error
            self.expirationDate = expirationDate
            self.files = files
            self.firstName = firstName
            self.issuedDate = issuedDate
            self.issuingCountry = issuingCountry
            self.lastName = lastName
            self.number = number
            self.sex = sex
            self.status = status
            self.`type` = `type`
            self.unparsedPlaceOfBirth = unparsedPlaceOfBirth
            self.unparsedSex = unparsedSex
        }

        /// Sex of the person in the document.
        public enum Sex: String, Codable, Hashable, Sendable {
            case value_redacted_ = "[redacted]"
            case female
            case male
            case unknown
        }

        /// Status of this `document` check.
        public enum Status: String, Codable, Hashable, Sendable {
            case unverified
            case verified
        }

        /// Type of the document.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case drivingLicense = "driving_license"
            case idCard = "id_card"
            case passport
        }

        /// Point in Time.
        public struct Dob: Codable, Hashable, Sendable {
            /// Numerical day between 1 and 31.
            public var day: Int?
            /// Numerical month between 1 and 12.
            public var month: Int?
            /// The four-digit year.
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

        public struct Error: Codable, Hashable, Sendable {
            /// A short machine-readable string giving the reason for the verification failure.
            public var code: Code?
            /// A human-readable message giving the reason for the failure.
            public var reason: String?

            public init(
                code: Code? = nil,
                reason: String? = nil
            ) {
                self.code = code
                self.reason = reason
            }

            /// A short machine-readable string giving the reason for the verification failure.
            public enum Code: String, Codable, Hashable, Sendable {
                case documentExpired = "document_expired"
                case documentTypeNotSupported = "document_type_not_supported"
                case documentUnverifiedOther = "document_unverified_other"
            }
        }

        /// Point in Time.
        public struct ExpirationDate: Codable, Hashable, Sendable {
            /// Numerical day between 1 and 31.
            public var day: Int?
            /// Numerical month between 1 and 12.
            public var month: Int?
            /// The four-digit year.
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

        /// Point in Time.
        public struct IssuedDate: Codable, Hashable, Sendable {
            /// Numerical day between 1 and 31.
            public var day: Int?
            /// Numerical month between 1 and 12.
            public var month: Int?
            /// The four-digit year.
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

    /// Result from a email check.
    public struct Email: Codable, Hashable, Sendable {
        /// Email to be verified.
        public var email: String?
        /// Details on the verification error.
        public var error: Error?
        /// Status of this `email` check.
        public var status: Status?

        public init(
            email: String? = nil,
            error: Error? = nil,
            status: Status? = nil
        ) {
            self.email = email
            self.error = error
            self.status = status
        }

        /// Status of this `email` check.
        public enum Status: String, Codable, Hashable, Sendable {
            case unverified
            case verified
        }

        public struct Error: Codable, Hashable, Sendable {
            /// A short machine-readable string giving the reason for the verification failure.
            public var code: Code?
            /// A human-readable message giving the reason for the failure.
            public var reason: String?

            public init(
                code: Code? = nil,
                reason: String? = nil
            ) {
                self.code = code
                self.reason = reason
            }

            /// A short machine-readable string giving the reason for the verification failure.
            public enum Code: String, Codable, Hashable, Sendable {
                case emailUnverifiedOther = "email_unverified_other"
                case emailVerificationDeclined = "email_verification_declined"
            }
        }
    }

    /// Result from an id_number check.
    public struct IdNumber: Codable, Hashable, Sendable {
        /// Date of birth.
        public var dob: Dob?
        /// Details on the verification error.
        public var error: Error?
        /// First name.
        public var firstName: String?
        /// ID number.
        public var idNumber: String?
        /// Type of ID number.
        public var idNumberType: IdNumberType?
        /// Last name.
        public var lastName: String?
        /// Status of this `id_number` check.
        public var status: Status?

        public init(
            dob: Dob? = nil,
            error: Error? = nil,
            firstName: String? = nil,
            idNumber: String? = nil,
            idNumberType: IdNumberType? = nil,
            lastName: String? = nil,
            status: Status? = nil
        ) {
            self.dob = dob
            self.error = error
            self.firstName = firstName
            self.idNumber = idNumber
            self.idNumberType = idNumberType
            self.lastName = lastName
            self.status = status
        }

        /// Type of ID number.
        public enum IdNumberType: String, Codable, Hashable, Sendable {
            case brCpf = "br_cpf"
            case sgNric = "sg_nric"
            case usSsn = "us_ssn"
        }

        /// Status of this `id_number` check.
        public enum Status: String, Codable, Hashable, Sendable {
            case unverified
            case verified
        }

        /// Point in Time.
        public struct Dob: Codable, Hashable, Sendable {
            /// Numerical day between 1 and 31.
            public var day: Int?
            /// Numerical month between 1 and 12.
            public var month: Int?
            /// The four-digit year.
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

        public struct Error: Codable, Hashable, Sendable {
            /// A short machine-readable string giving the reason for the verification failure.
            public var code: Code?
            /// A human-readable message giving the reason for the failure.
            public var reason: String?

            public init(
                code: Code? = nil,
                reason: String? = nil
            ) {
                self.code = code
                self.reason = reason
            }

            /// A short machine-readable string giving the reason for the verification failure.
            public enum Code: String, Codable, Hashable, Sendable {
                case idNumberInsufficientDocumentData = "id_number_insufficient_document_data"
                case idNumberMismatch = "id_number_mismatch"
                case idNumberUnverifiedOther = "id_number_unverified_other"
            }
        }
    }

    public struct Options: Codable, Hashable, Sendable {
        public var document: Document?
        public var idNumber: IdNumber?

        public init(
            document: Document? = nil,
            idNumber: IdNumber? = nil
        ) {
            self.document = document
            self.idNumber = idNumber
        }

        public struct Document: Codable, Hashable, Sendable {
            /// Array of strings of allowed identity document types.
            public var allowedTypes: [AllowedTypes]?
            /// Collect an ID number and perform an ID number check with the document’s extracted name and date of birth.
            public var requireIdNumber: Bool?
            /// Disable image uploads, identity document images have to be captured using the device’s camera.
            public var requireLiveCapture: Bool?
            /// Capture a face image and perform a selfie check comparing a photo ID and a picture of your user’s face.
            public var requireMatchingSelfie: Bool?

            public init(
                allowedTypes: [AllowedTypes]? = nil,
                requireIdNumber: Bool? = nil,
                requireLiveCapture: Bool? = nil,
                requireMatchingSelfie: Bool? = nil
            ) {
                self.allowedTypes = allowedTypes
                self.requireIdNumber = requireIdNumber
                self.requireLiveCapture = requireLiveCapture
                self.requireMatchingSelfie = requireMatchingSelfie
            }

            public enum AllowedTypes: String, Codable, Hashable, Sendable {
                case drivingLicense = "driving_license"
                case idCard = "id_card"
                case passport
            }
        }

        public struct IdNumber: Codable, Hashable, Sendable {
            public init() {}
        }
    }

    /// Result from a phone check.
    public struct Phone: Codable, Hashable, Sendable {
        /// Details on the verification error.
        public var error: Error?
        /// Phone to be verified.
        public var phone: String?
        /// Status of this `phone` check.
        public var status: Status?

        public init(
            error: Error? = nil,
            phone: String? = nil,
            status: Status? = nil
        ) {
            self.error = error
            self.phone = phone
            self.status = status
        }

        /// Status of this `phone` check.
        public enum Status: String, Codable, Hashable, Sendable {
            case unverified
            case verified
        }

        public struct Error: Codable, Hashable, Sendable {
            /// A short machine-readable string giving the reason for the verification failure.
            public var code: Code?
            /// A human-readable message giving the reason for the failure.
            public var reason: String?

            public init(
                code: Code? = nil,
                reason: String? = nil
            ) {
                self.code = code
                self.reason = reason
            }

            /// A short machine-readable string giving the reason for the verification failure.
            public enum Code: String, Codable, Hashable, Sendable {
                case phoneUnverifiedOther = "phone_unverified_other"
                case phoneVerificationDeclined = "phone_verification_declined"
            }
        }
    }

    /// Result from a selfie check.
    public struct Selfie: Codable, Hashable, Sendable {
        /// ID of the File holding the image of the identity document used in this check.
        public var document: String?
        /// Details on the verification error.
        public var error: Error?
        /// ID of the File holding the image of the selfie used in this check.
        public var selfie: String?
        /// Status of this `selfie` check.
        public var status: Status?

        public init(
            document: String? = nil,
            error: Error? = nil,
            selfie: String? = nil,
            status: Status? = nil
        ) {
            self.document = document
            self.error = error
            self.selfie = selfie
            self.status = status
        }

        /// Status of this `selfie` check.
        public enum Status: String, Codable, Hashable, Sendable {
            case unverified
            case verified
        }

        public struct Error: Codable, Hashable, Sendable {
            /// A short machine-readable string giving the reason for the verification failure.
            public var code: Code?
            /// A human-readable message giving the reason for the failure.
            public var reason: String?

            public init(
                code: Code? = nil,
                reason: String? = nil
            ) {
                self.code = code
                self.reason = reason
            }

            /// A short machine-readable string giving the reason for the verification failure.
            public enum Code: String, Codable, Hashable, Sendable {
                case selfieDocumentMissingPhoto = "selfie_document_missing_photo"
                case selfieFaceMismatch = "selfie_face_mismatch"
                case selfieManipulated = "selfie_manipulated"
                case selfieUnverifiedOther = "selfie_unverified_other"
            }
        }
    }
}

extension Stripe.Ref.IdentityVerificationReport: Stripe.ResourceReference {
    public typealias Model = StripeIdentity.VerificationReport
}
