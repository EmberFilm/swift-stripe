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
    /// An app install represents a Stripe App that is installed on an account.
    public struct AppInstall: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The ID of the account that the app install belongs to.
        public var account: String?
        /// The ID of the app installed.
        public var app: String?
        /// Whether the installer must authorize pending permissions, content security policy entries, or endpoints.
        public var approvalRequired: Bool?
        /// The authorization code for an oauth app install.
        public var authCode: String?
        /// The distribution channel associated with the app install.
        public var channel: Channel?
        public var contentSecurityPolicyGranted: ContentSecurityPolicyGranted?
        public var contentSecurityPolicyPending: ContentSecurityPolicyPending?
        /// Time at which the object was created.
        public var created: Date?
        /// The ID of the embedding platform that created the install, if applicable.
        public var createdBy: String?
        /// The endpoint URLs authorized by the installer.
        public var endpointsGranted: [String]?
        /// The endpoint URLs requested by the latest app version that the installer has not authorized.
        public var endpointsPending: [String]?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The permissions authorized by the installer.
        public var permissionsGranted: [String]?
        /// The permissions requested by the latest app version that the installer has not authorized.
        public var permissionsPending: [String]?
        /// The status of the app install.
        public var status: Status?

        public init(
            id: ID,
            object: String,
            account: String? = nil,
            app: String? = nil,
            approvalRequired: Bool? = nil,
            authCode: String? = nil,
            channel: Channel? = nil,
            contentSecurityPolicyGranted: ContentSecurityPolicyGranted? = nil,
            contentSecurityPolicyPending: ContentSecurityPolicyPending? = nil,
            created: Date? = nil,
            createdBy: String? = nil,
            endpointsGranted: [String]? = nil,
            endpointsPending: [String]? = nil,
            livemode: Bool? = nil,
            permissionsGranted: [String]? = nil,
            permissionsPending: [String]? = nil,
            status: Status? = nil
        ) {
            self.id = id
            self.object = object
            self.account = account
            self.app = app
            self.approvalRequired = approvalRequired
            self.authCode = authCode
            self.channel = channel
            self.contentSecurityPolicyGranted = contentSecurityPolicyGranted
            self.contentSecurityPolicyPending = contentSecurityPolicyPending
            self.created = created
            self.createdBy = createdBy
            self.endpointsGranted = endpointsGranted
            self.endpointsPending = endpointsPending
            self.livemode = livemode
            self.permissionsGranted = permissionsGranted
            self.permissionsPending = permissionsPending
            self.status = status
        }

        /// The distribution channel associated with the app install.
        public enum Channel: String, Codable, Hashable, Sendable {
            case privateLive = "private_live"
            case privateTest = "private_test"
            case `public`
            case review
            case testing
        }

        /// The status of the app install.
        public enum Status: String, Codable, Hashable, Sendable {
            case installFailed = "install_failed"
            case installed
            case installing
            case uninstallFailed = "uninstall_failed"
            case uninstalling
        }

        public struct ContentSecurityPolicyGranted: Codable, Hashable, Sendable {
            /// The URLs that the app can make network requests to.
            public var connectSrc: [String]?
            /// The URLs that the app can load images from.
            public var imageSrc: [String]?

            public init(
                connectSrc: [String]? = nil,
                imageSrc: [String]? = nil
            ) {
                self.connectSrc = connectSrc
                self.imageSrc = imageSrc
            }
        }

        public struct ContentSecurityPolicyPending: Codable, Hashable, Sendable {
            /// The URLs that the app can make network requests to.
            public var connectSrc: [String]?
            /// The URLs that the app can load images from.
            public var imageSrc: [String]?

            public init(
                connectSrc: [String]? = nil,
                imageSrc: [String]? = nil
            ) {
                self.connectSrc = connectSrc
                self.imageSrc = imageSrc
            }
        }
    }
}

extension Stripe.Ref.AppsInstall: Stripe.ResourceReference {
    public typealias Model = Stripe.Connect.AppInstall
}
