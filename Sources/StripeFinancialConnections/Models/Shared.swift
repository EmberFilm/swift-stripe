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

// bank_connections_resource_accountholder
extension Stripe.Shared {
    public struct AccountHolder: Codable, Hashable, Sendable {
        /// The ID of the Stripe account that this account belongs to.
        @Expandable<Stripe.Ref.Account> public var account: String?
        /// The ID for an Account representing a customer that this account belongs to.
        @Expandable<Stripe.Ref.Customer> public var customer: String?
        public var customerAccount: String?
        /// Type of account holder that this account belongs to.
        public var `type`: Type?

        public init(
            account: String? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            `type`: Type? = nil
        ) {
            self._account = Expandable(id: account)
            self._customer = Expandable(id: customer)
            self.customerAccount = customerAccount
            self.`type` = `type`
        }

        /// Type of account holder that this account belongs to.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case account
            case customer
        }
    }
}
