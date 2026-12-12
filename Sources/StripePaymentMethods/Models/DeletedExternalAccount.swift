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

extension Stripe {
    public indirect enum DeletedExternalAccount: Codable, Hashable, Sendable {
        case bankAccount(DeletedObject<BankAccount>)
        case card(DeletedObject<Card>)
        case unknown(object: String)

        public var bankAccount: DeletedObject<BankAccount>? {
            if case .bankAccount(let value) = self { return value }
            return nil
        }
        public var card: DeletedObject<Card>? {
            if case .card(let value) = self { return value }
            return nil
        }

        private enum CodingKeys: String, CodingKey {
            case object
        }

        public init(from decoder: any Decoder) throws {
            let object = try decoder.container(keyedBy: CodingKeys.self).decode(String.self, forKey: .object)
            switch object {
            case "bank_account": self = .bankAccount(try DeletedObject<BankAccount>(from: decoder))
            case "card": self = .card(try DeletedObject<Card>(from: decoder))
            default: self = .unknown(object: object)
            }
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .bankAccount(let value): try value.encode(to: encoder)
            case .card(let value): try value.encode(to: encoder)
            case .unknown(let object):
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encode(object, forKey: .object)
            }
        }
    }
}

extension Stripe.Ref.DeletedExternalAccount: Stripe.ResourceReference {
    public typealias Model = Stripe.DeletedExternalAccount
}
