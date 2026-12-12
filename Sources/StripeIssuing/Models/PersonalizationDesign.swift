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

extension Stripe.Issuing {
    /// A Personalization Design is a logical grouping of a Physical Bundle, card logo, and carrier text that represents a.
    public struct PersonalizationDesign: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The file for the card logo to use with physical bundles that support card logos.
        @Expandable<Stripe.Ref.File> public var cardLogo: String?
        /// Hash containing carrier text, for use with physical bundles that support carrier text.
        public var carrierText: CarrierText?
        /// Time at which the object was created.
        public var created: Date?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// A lookup key used to retrieve personalization designs dynamically from a static string.
        public var lookupKey: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Friendly display name.
        public var name: String?
        /// The physical bundle object belonging to this personalization design.
        @Expandable<Stripe.Ref.IssuingPhysicalBundle> public var physicalBundle: String?
        public var preferences: Preferences?
        public var rejectionReasons: RejectionReasons?
        /// Whether this personalization design can be used to create cards.
        public var status: Status?

        public init(
            id: ID,
            object: String,
            cardLogo: String? = nil,
            carrierText: CarrierText? = nil,
            created: Date? = nil,
            livemode: Bool? = nil,
            lookupKey: String? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            physicalBundle: String? = nil,
            preferences: Preferences? = nil,
            rejectionReasons: RejectionReasons? = nil,
            status: Status? = nil
        ) {
            self.id = id
            self.object = object
            self._cardLogo = Expandable(id: cardLogo)
            self.carrierText = carrierText
            self.created = created
            self.livemode = livemode
            self.lookupKey = lookupKey
            self.metadata = metadata
            self.name = name
            self._physicalBundle = Expandable(id: physicalBundle)
            self.preferences = preferences
            self.rejectionReasons = rejectionReasons
            self.status = status
        }

        /// Whether this personalization design can be used to create cards.
        public enum Status: String, Codable, Hashable, Sendable {
            case active
            case inactive
            case rejected
            case review
        }

        public struct CarrierText: Codable, Hashable, Sendable {
            /// The footer body text of the carrier letter.
            public var footerBody: String?
            /// The footer title text of the carrier letter.
            public var footerTitle: String?
            /// The header body text of the carrier letter.
            public var headerBody: String?
            /// The header title text of the carrier letter.
            public var headerTitle: String?

            public init(
                footerBody: String? = nil,
                footerTitle: String? = nil,
                headerBody: String? = nil,
                headerTitle: String? = nil
            ) {
                self.footerBody = footerBody
                self.footerTitle = footerTitle
                self.headerBody = headerBody
                self.headerTitle = headerTitle
            }
        }

        public struct Preferences: Codable, Hashable, Sendable {
            /// Whether we use this personalization design to create cards when one isn't specified.
            public var isDefault: Bool?
            /// Whether this personalization design is used to create cards when one is not specified and a default for this.
            public var isPlatformDefault: Bool?

            public init(
                isDefault: Bool? = nil,
                isPlatformDefault: Bool? = nil
            ) {
                self.isDefault = isDefault
                self.isPlatformDefault = isPlatformDefault
            }
        }

        public struct RejectionReasons: Codable, Hashable, Sendable {
            /// The reason(s) the card logo was rejected.
            public var cardLogo: [CardLogo]?
            /// The reason(s) the carrier text was rejected.
            public var carrierText: [CarrierText]?

            public init(
                cardLogo: [CardLogo]? = nil,
                carrierText: [CarrierText]? = nil
            ) {
                self.cardLogo = cardLogo
                self.carrierText = carrierText
            }

            public enum CardLogo: String, Codable, Hashable, Sendable {
                case geographicLocation = "geographic_location"
                case inappropriate
                case networkName = "network_name"
                case nonBinaryImage = "non_binary_image"
                case nonFiatCurrency = "non_fiat_currency"
                case other
                case otherEntity = "other_entity"
                case promotionalMaterial = "promotional_material"
            }

            public enum CarrierText: String, Codable, Hashable, Sendable {
                case geographicLocation = "geographic_location"
                case inappropriate
                case networkName = "network_name"
                case nonFiatCurrency = "non_fiat_currency"
                case other
                case otherEntity = "other_entity"
                case promotionalMaterial = "promotional_material"
            }
        }
    }
}

extension Stripe.Ref.IssuingPersonalizationDesign: Stripe.ResourceReference {
    public typealias Model = Stripe.Issuing.PersonalizationDesign
}
