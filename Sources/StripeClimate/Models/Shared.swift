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

// climate_removals_location
extension Stripe.Shared {
    public struct ClimateRemovalsLocation: Codable, Hashable, Sendable {
        /// The city where the supplier is located.
        public var city: String?
        /// Two-letter ISO code representing the country where the supplier is located.
        public var country: String?
        /// The geographic latitude where the supplier is located.
        public var latitude: Double?
        /// The geographic longitude where the supplier is located.
        public var longitude: Double?
        /// The state/county/province/region where the supplier is located.
        public var region: String?

        public init(
            city: String? = nil,
            country: String? = nil,
            latitude: Double? = nil,
            longitude: Double? = nil,
            region: String? = nil
        ) {
            self.city = city
            self.country = country
            self.latitude = latitude
            self.longitude = longitude
            self.region = region
        }
    }
}
