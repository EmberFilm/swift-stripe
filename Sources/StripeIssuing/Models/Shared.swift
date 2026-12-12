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

// issuing_authorization_merchant_data
extension Stripe.Shared {
    public struct MerchantData: Codable, Hashable, Sendable {
        /// A categorization of the seller's type of business.
        public var category: String?
        /// The merchant category code for the seller’s business.
        public var categoryCode: String?
        /// City where the seller is located.
        public var city: String?
        /// Country where the seller is located.
        public var country: String?
        /// Name of the seller.
        public var name: String?
        /// Identifier assigned to the seller by the card network.
        public var networkId: String?
        /// Postal code where the seller is located.
        public var postalCode: String?
        /// State where the seller is located.
        public var state: String?
        /// The seller's tax identification number.
        public var taxId: String?
        /// An ID assigned by the seller to the location of the sale.
        public var terminalId: String?
        /// URL provided by the merchant on a 3DS request.
        public var url: String?

        public init(
            category: String? = nil,
            categoryCode: String? = nil,
            city: String? = nil,
            country: String? = nil,
            name: String? = nil,
            networkId: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            taxId: String? = nil,
            terminalId: String? = nil,
            url: String? = nil
        ) {
            self.category = category
            self.categoryCode = categoryCode
            self.city = city
            self.country = country
            self.name = name
            self.networkId = networkId
            self.postalCode = postalCode
            self.state = state
            self.taxId = taxId
            self.terminalId = terminalId
            self.url = url
        }
    }
}
