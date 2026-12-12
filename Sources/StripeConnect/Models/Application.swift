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
    public struct Application: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The name of the application.
        public var name: String?

        public init(
            id: ID,
            object: String,
            name: String? = nil
        ) {
            self.id = id
            self.object = object
            self.name = name
        }
    }
}

extension Stripe.Ref.Application: Stripe.ResourceReference {
    public typealias Model = Stripe.Connect.Application
}
