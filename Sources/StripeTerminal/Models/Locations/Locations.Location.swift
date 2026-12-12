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

extension Stripe.Terminal.Locations {
    /// A Location represents a grouping of readers.
    public struct Location: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        public var address: Address?
        public var addressKana: Stripe.Shared.LegalEntityJapanAddress?
        public var addressKanji: Stripe.Shared.LegalEntityJapanAddress?
        /// The ID of a configuration that will be used to customize all readers in this location.
        public var configurationOverrides: String?
        /// The display name of the location.
        public var displayName: String?
        /// The Kana variation of the display name of the location.
        public var displayNameKana: String?
        /// The Kanji variation of the display name of the location.
        public var displayNameKanji: String?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The phone number of the location.
        public var phone: String?

        public init(
            id: ID,
            object: String,
            address: Address? = nil,
            addressKana: Stripe.Shared.LegalEntityJapanAddress? = nil,
            addressKanji: Stripe.Shared.LegalEntityJapanAddress? = nil,
            configurationOverrides: String? = nil,
            displayName: String? = nil,
            displayNameKana: String? = nil,
            displayNameKanji: String? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            phone: String? = nil
        ) {
            self.id = id
            self.object = object
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.configurationOverrides = configurationOverrides
            self.displayName = displayName
            self.displayNameKana = displayNameKana
            self.displayNameKanji = displayNameKanji
            self.livemode = livemode
            self.metadata = metadata
            self.phone = phone
        }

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
    }
}

extension Stripe.Ref.TerminalLocation: Stripe.ResourceReference {
    public typealias Model = Stripe.Terminal.Locations.Location
}
