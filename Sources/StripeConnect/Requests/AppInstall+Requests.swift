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

extension Stripe.Connect.AppInstall {
    public enum Create {}
    public enum List {}
    public enum Retrieve {}
    public enum Uninstall {}
    public enum Update {}
}

// POST /v1/apps/installs
extension Stripe.Connect.AppInstall.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// The ID of the app to install.
        public var app: String
        /// The distribution channel to install from.
        public var channel: Channel?
        /// For OAuth apps, the PKCE code challenge used to issue the `auth_code` returned on the install.
        public var codeChallenge: String?
        /// The method used to derive `code_challenge`.
        public var codeChallengeMethod: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            app: String,
            channel: Channel? = nil,
            codeChallenge: String? = nil,
            codeChallengeMethod: String? = nil,
            expand: [String]? = nil
        ) {
            self.app = app
            self.channel = channel
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.expand = expand
        }

        public enum Channel: String, Codable, Hashable, Sendable {
            case privateLive = "private_live"
            case privateTest = "private_test"
            case `public`
            case testing
        }
    }

    public typealias Response = Stripe.Connect.AppInstall
}

// GET /v1/apps/installs
extension Stripe.Connect.AppInstall.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Only return installs made by this account.
        public var account: String?
        /// Only return installs for the app specified by this app ID.
        public var app: String?
        /// Only return installs whose installer must authorize pending permissions, content security policy entries, or.
        public var approvalRequired: Bool?
        /// Only return installs in the distribution channel specified by this channel name.
        public var channel: Channel?
        /// Only return app installs that were created during the given date interval.
        public var created: Stripe.RangeQuery?
        /// Only return installs created by the embedding platform specified by this account ID.
        public var createdBy: String?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?
        /// Only return installs with the given status: `installed`, `installing`, `install_failed`, `uninstalling`, or.
        public var status: Status?

        public init(
            account: String? = nil,
            app: String? = nil,
            approvalRequired: Bool? = nil,
            channel: Channel? = nil,
            created: Stripe.RangeQuery? = nil,
            createdBy: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil,
            status: Status? = nil
        ) {
            self.account = account
            self.app = app
            self.approvalRequired = approvalRequired
            self.channel = channel
            self.created = created
            self.createdBy = createdBy
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }

        public enum Channel: String, Codable, Hashable, Sendable {
            case privateLive = "private_live"
            case privateTest = "private_test"
            case `public`
            case testing
        }

        public enum Status: String, Codable, Hashable, Sendable {
            case installFailed = "install_failed"
            case installed
            case installing
            case uninstallFailed = "uninstall_failed"
            case uninstalling
        }
    }

    public typealias Response = Stripe.Page<Stripe.Connect.AppInstall>
}

// GET /v1/apps/installs/{id}
extension Stripe.Connect.AppInstall.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Connect.AppInstall
}

// POST /v1/apps/installs/{id}/uninstall
extension Stripe.Connect.AppInstall.Uninstall {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Connect.AppInstall
}

// POST /v1/apps/installs/{id}
extension Stripe.Connect.AppInstall.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Connect.AppInstall
}
