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
    /// Stripe needs to collect certain pieces of information about each account created.
    public struct CountrySpec: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The default currency for this country.
        public var defaultCurrency: String?
        /// Currencies that can be accepted in the specific country (for transfers).
        public var supportedBankAccountCurrencies: [String: [String]]?
        /// Currencies that can be accepted in the specified country (for payments).
        public var supportedPaymentCurrencies: [String]?
        /// Payment methods available in the specified country.
        public var supportedPaymentMethods: [String]?
        /// Countries that can accept transfers from the specified country.
        public var supportedTransferCountries: [String]?
        public var verificationFields: VerificationFields?

        public init(
            id: ID,
            object: String,
            defaultCurrency: String? = nil,
            supportedBankAccountCurrencies: [String: [String]]? = nil,
            supportedPaymentCurrencies: [String]? = nil,
            supportedPaymentMethods: [String]? = nil,
            supportedTransferCountries: [String]? = nil,
            verificationFields: VerificationFields? = nil
        ) {
            self.id = id
            self.object = object
            self.defaultCurrency = defaultCurrency
            self.supportedBankAccountCurrencies = supportedBankAccountCurrencies
            self.supportedPaymentCurrencies = supportedPaymentCurrencies
            self.supportedPaymentMethods = supportedPaymentMethods
            self.supportedTransferCountries = supportedTransferCountries
            self.verificationFields = verificationFields
        }

        public struct VerificationFields: Codable, Hashable, Sendable {
            public var company: Company?
            public var individual: Individual?

            public init(
                company: Company? = nil,
                individual: Individual? = nil
            ) {
                self.company = company
                self.individual = individual
            }

            public struct Company: Codable, Hashable, Sendable {
                /// Additional fields which are only required for some users.
                public var additional: [String]?
                /// Fields which every account must eventually provide.
                public var minimum: [String]?

                public init(
                    additional: [String]? = nil,
                    minimum: [String]? = nil
                ) {
                    self.additional = additional
                    self.minimum = minimum
                }
            }

            public struct Individual: Codable, Hashable, Sendable {
                /// Additional fields which are only required for some users.
                public var additional: [String]?
                /// Fields which every account must eventually provide.
                public var minimum: [String]?

                public init(
                    additional: [String]? = nil,
                    minimum: [String]? = nil
                ) {
                    self.additional = additional
                    self.minimum = minimum
                }
            }
        }
    }
}

extension Stripe.Ref.CountrySpec: Stripe.ResourceReference {
    public typealias Model = Stripe.Connect.CountrySpec
}
