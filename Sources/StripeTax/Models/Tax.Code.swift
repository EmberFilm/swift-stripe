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

extension Stripe.Tax {
    /// Tax codes classify goods and services for tax purposes.
    public struct Code: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// A detailed description of which types of products the tax code represents.
        public var description: String?
        /// A short name for the tax code.
        public var name: String?
        /// An object that describes more information about the tax location required for this tax code.
        public var requirements: Requirements?

        public init(
            id: ID,
            object: String,
            description: String? = nil,
            name: String? = nil,
            requirements: Requirements? = nil
        ) {
            self.id = id
            self.object = object
            self.description = description
            self.name = name
            self.requirements = requirements
        }

        public struct Requirements: Codable, Hashable, Sendable {
            /// Describes whether a performance location is required for a successful tax calculation with a tax code.
            public var performanceLocation: PerformanceLocation?

            public init(
                performanceLocation: PerformanceLocation? = nil
            ) {
                self.performanceLocation = performanceLocation
            }

            /// Describes whether a performance location is required for a successful tax calculation with a tax code.
            public enum PerformanceLocation: String, Codable, Hashable, Sendable {
                case optional
                case required
            }
        }
    }
}

extension Stripe.Ref.TaxCode: Stripe.ResourceReference {
    public typealias Model = Stripe.Tax.Code
}
