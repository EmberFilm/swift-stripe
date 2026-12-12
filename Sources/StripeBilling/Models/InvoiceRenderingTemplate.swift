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

import StripeCheckout
import StripeCore
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Billing {
    /// Invoice Rendering Templates are used to configure how invoices are rendered on surfaces like the PDF.
    public struct InvoiceRenderingTemplate: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Time at which the object was created.
        public var created: Date?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// A brief description of the template, hidden from customers.
        public var nickname: String?
        /// The status of the template, one of `active` or `archived`.
        public var status: Status?
        /// Version of this template; version increases by one when an update on the template changes any field that controls.
        public var version: Int?

        public init(
            id: ID,
            object: String,
            created: Date? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            nickname: String? = nil,
            status: Status? = nil,
            version: Int? = nil
        ) {
            self.id = id
            self.object = object
            self.created = created
            self.livemode = livemode
            self.metadata = metadata
            self.nickname = nickname
            self.status = status
            self.version = version
        }

        /// The status of the template, one of `active` or `archived`.
        public enum Status: String, Codable, Hashable, Sendable {
            case active
            case archived
        }
    }
}

extension Stripe.Ref.InvoiceRenderingTemplate: Stripe.ResourceReference {
    public typealias Model = Stripe.Billing.InvoiceRenderingTemplate
}
