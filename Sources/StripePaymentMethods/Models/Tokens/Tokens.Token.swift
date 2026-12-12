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

extension Stripe.Tokens {
    /// Tokenization is the process Stripe uses to collect sensitive card or bank account details, or personally identifiable.
    public struct Token: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        @Boxed public var bankAccount: BankAccount?
        @Boxed public var card: Card?
        /// IP address of the client that generates the token.
        public var clientIp: String?
        /// Time at which the object was created.
        public var created: Date?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Type of the token: `account`, `bank_account`, `card`, or `pii`.
        public var `type`: String?
        /// Determines if you have already used this token (you can only use tokens once).
        public var used: Bool?

        public init(
            id: ID,
            object: String,
            bankAccount: BankAccount? = nil,
            card: Card? = nil,
            clientIp: String? = nil,
            created: Date? = nil,
            livemode: Bool? = nil,
            `type`: String? = nil,
            used: Bool? = nil
        ) {
            self.id = id
            self.object = object
            self._bankAccount = Boxed(wrappedValue: bankAccount)
            self._card = Boxed(wrappedValue: card)
            self.clientIp = clientIp
            self.created = created
            self.livemode = livemode
            self.`type` = `type`
            self.used = used
        }
    }
}

extension Stripe.Ref.Token: Stripe.ResourceReference {
    public typealias Model = Stripe.Tokens.Token
}
