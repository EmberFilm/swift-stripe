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

extension Stripe.Files {
    /// This object represents files hosted on Stripe's servers.
    public struct File: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Time at which the object was created.
        public var created: Date?
        /// The file expires and isn't available at this time in epoch seconds.
        public var expiresAt: Date?
        /// The suitable name for saving the file to a filesystem.
        public var filename: String?
        /// A list of file links that point at this file.
        public var links: Links?
        /// The purpose of the uploaded file.
        public var purpose: Purpose?
        /// The size of the file object in bytes.
        public var size: Int?
        /// A suitable title for the document.
        public var title: String?
        /// The returned file type (for example, `csv`, `pdf`, `jpg`, or `png`).
        public var `type`: String?
        /// Use your live secret API key to download the file from this URL.
        public var url: String?

        public init(
            id: ID,
            object: String,
            created: Date? = nil,
            expiresAt: Date? = nil,
            filename: String? = nil,
            links: Links? = nil,
            purpose: Purpose? = nil,
            size: Int? = nil,
            title: String? = nil,
            `type`: String? = nil,
            url: String? = nil
        ) {
            self.id = id
            self.object = object
            self.created = created
            self.expiresAt = expiresAt
            self.filename = filename
            self.links = links
            self.purpose = purpose
            self.size = size
            self.title = title
            self.`type` = `type`
            self.url = url
        }

        /// The purpose of the uploaded file.
        public enum Purpose: String, Codable, Hashable, Sendable {
            case accountRequirement = "account_requirement"
            case additionalVerification = "additional_verification"
            case businessIcon = "business_icon"
            case businessLogo = "business_logo"
            case customerSignature = "customer_signature"
            case disputeEvidence = "dispute_evidence"
            case documentProviderIdentityDocument = "document_provider_identity_document"
            case financeReportRun = "finance_report_run"
            case financialAccountStatement = "financial_account_statement"
            case identityDocument = "identity_document"
            case identityDocumentDownloadable = "identity_document_downloadable"
            case issuingRegulatoryReporting = "issuing_regulatory_reporting"
            case pciDocument = "pci_document"
            case platformTermsOfService = "platform_terms_of_service"
            case selfie
            case sigmaScheduledQuery = "sigma_scheduled_query"
            case taxDocumentUserUpload = "tax_document_user_upload"
            case terminalAndroidApk = "terminal_android_apk"
            case terminalReaderSplashscreen = "terminal_reader_splashscreen"
            case terminalWifiCertificate = "terminal_wifi_certificate"
            case terminalWifiPrivateKey = "terminal_wifi_private_key"
        }

        /// A list of file links that point at this file.
        public struct Links: Codable, Hashable, Sendable {
            /// String representing the object's type.
            public let object: String
            /// Details about each object.
            public var data: [Stripe.FileLinks.FileLink]?
            /// True if this list has another page of items after this one that can be fetched.
            public var hasMore: Bool?
            /// The URL where this list can be accessed.
            public var url: String?

            public init(
                object: String,
                data: [Stripe.FileLinks.FileLink]? = nil,
                hasMore: Bool? = nil,
                url: String? = nil
            ) {
                self.object = object
                self.data = data
                self.hasMore = hasMore
                self.url = url
            }
        }
    }
}

extension Stripe.Ref.File: Stripe.ResourceReference {
    public typealias Model = Stripe.Files.File
}
