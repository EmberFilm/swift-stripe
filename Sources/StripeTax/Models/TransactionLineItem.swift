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
    /// A Tax Transaction Line Item represents an individual item in a Tax Transaction.
    public struct TransactionLineItem: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The line item amount in the smallest currency unit.
        public var amount: Int?
        /// The amount of tax calculated for this line item, in the smallest currency unit.
        public var amountTax: Int?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The ID of an existing Product.
        public var product: String?
        /// The number of units of the item being purchased.
        public var quantity: Int?
        /// A custom identifier for this line item in the transaction.
        public var reference: String?
        /// If `type=reversal`, contains information about what was reversed.
        public var reversal: Reversal?
        /// Specifies whether the `amount` includes taxes.
        public var taxBehavior: TaxBehavior?
        /// The tax code ID used for this resource.
        public var taxCode: String?
        /// If `reversal`, this line item reverses an earlier transaction.
        public var `type`: Type?

        public init(
            id: ID,
            object: String,
            amount: Int? = nil,
            amountTax: Int? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            product: String? = nil,
            quantity: Int? = nil,
            reference: String? = nil,
            reversal: Reversal? = nil,
            taxBehavior: TaxBehavior? = nil,
            taxCode: String? = nil,
            `type`: Type? = nil
        ) {
            self.id = id
            self.object = object
            self.amount = amount
            self.amountTax = amountTax
            self.livemode = livemode
            self.metadata = metadata
            self.product = product
            self.quantity = quantity
            self.reference = reference
            self.reversal = reversal
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.`type` = `type`
        }

        /// Specifies whether the `amount` includes taxes.
        public enum TaxBehavior: String, Codable, Hashable, Sendable {
            case exclusive
            case inclusive
        }

        /// If `reversal`, this line item reverses an earlier transaction.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case reversal
            case transaction
        }

        public struct Reversal: Codable, Hashable, Sendable {
            /// The `id` of the line item to reverse in the original transaction.
            public var originalLineItem: String?

            public init(
                originalLineItem: String? = nil
            ) {
                self.originalLineItem = originalLineItem
            }
        }
    }
}

extension Stripe.Ref.TaxTransactionLineItem: Stripe.ResourceReference {
    public typealias Model = Stripe.Tax.TransactionLineItem
}
