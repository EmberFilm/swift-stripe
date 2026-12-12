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

extension Stripe.Climate {
    /// A supplier of carbon removal.
    public struct Supplier: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Link to a webpage to learn more about the supplier.
        public var infoUrl: String?
        /// Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        public var livemode: Bool?
        /// The locations in which this supplier operates.
        public var locations: [Stripe.Shared.ClimateRemovalsLocation]?
        /// Name of this carbon removal supplier.
        public var name: String?
        /// The scientific pathway used for carbon removal.
        public var removalPathway: RemovalPathway?

        public init(
            id: ID,
            object: String,
            infoUrl: String? = nil,
            livemode: Bool? = nil,
            locations: [Stripe.Shared.ClimateRemovalsLocation]? = nil,
            name: String? = nil,
            removalPathway: RemovalPathway? = nil
        ) {
            self.id = id
            self.object = object
            self.infoUrl = infoUrl
            self.livemode = livemode
            self.locations = locations
            self.name = name
            self.removalPathway = removalPathway
        }

        /// The scientific pathway used for carbon removal.
        public enum RemovalPathway: String, Codable, Hashable, Sendable {
            case biomassCarbonRemovalAndStorage = "biomass_carbon_removal_and_storage"
            case directAirCapture = "direct_air_capture"
            case enhancedWeathering = "enhanced_weathering"
            case marineCarbonRemoval = "marine_carbon_removal"
        }
    }
}

extension Stripe.Ref.ClimateSupplier: Stripe.ResourceReference {
    public typealias Model = Stripe.Climate.Supplier
}
