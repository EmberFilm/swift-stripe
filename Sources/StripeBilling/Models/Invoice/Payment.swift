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

extension Stripe.Billing.Invoice {
    /// Invoice Payments represent payments made against invoices.
    public struct Payment: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Amount that was actually paid for this invoice, in cents (or local equivalent).
        public var amountPaid: Int?
        /// Amount intended to be paid toward this invoice, in cents (or local equivalent).
        public var amountRequested: Int?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: String?
        /// The invoice that was paid.
        @Expandable<Stripe.Ref.Invoice> public var invoice: String?
        /// Stripe automatically creates a default InvoicePayment when the invoice is finalized, and keeps it synchronized with.
        public var isDefault: Bool?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        public var payment: Payment?
        /// The status of the payment, one of `open`, `paid`, or `canceled`.
        public var status: String?
        public var statusTransitions: StatusTransitions?

        public init(
            id: ID,
            object: String,
            amountPaid: Int? = nil,
            amountRequested: Int? = nil,
            created: Date? = nil,
            currency: String? = nil,
            invoice: String? = nil,
            isDefault: Bool? = nil,
            livemode: Bool? = nil,
            payment: Payment? = nil,
            status: String? = nil,
            statusTransitions: StatusTransitions? = nil
        ) {
            self.id = id
            self.object = object
            self.amountPaid = amountPaid
            self.amountRequested = amountRequested
            self.created = created
            self.currency = currency
            self._invoice = Expandable(id: invoice)
            self.isDefault = isDefault
            self.livemode = livemode
            self.payment = payment
            self.status = status
            self.statusTransitions = statusTransitions
        }

        public struct Payment: Codable, Hashable, Sendable {
            /// Type of payment object associated with this invoice payment.
            public var `type`: Type?
            /// The payload `type` selects.
            public var details: Details

            fileprivate enum CodingKeys: String, CodingKey {
                case `type`
                case charge
                case paymentIntent
                case paymentRecord
            }

            public init(
                `type`: Type? = nil,
                details: Details
            ) {
                self.`type` = `type`
                self.details = details
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
                self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encodeIfPresent(`type`, forKey: .`type`)
                try details.encode(into: &container)
            }

            /// Type of payment object associated with this invoice payment.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case charge
                case paymentIntent = "payment_intent"
                case paymentRecord = "payment_record"
            }

            /// The payload `type` selects; `unknown` carries a type this package does not model.
            public indirect enum Details: Hashable, Sendable {
                case charge(Expandable<Stripe.Ref.Charge>)
                case paymentIntent(Expandable<Stripe.Ref.PaymentIntent>)
                case paymentRecord(Expandable<Stripe.Ref.PaymentRecord>)
                case unknown(type: String)

                public var charge: Expandable<Stripe.Ref.Charge>? {
                    if case .charge(let value) = self { return value }
                    return nil
                }
                public var paymentIntent: Expandable<Stripe.Ref.PaymentIntent>? {
                    if case .paymentIntent(let value) = self { return value }
                    return nil
                }
                public var paymentRecord: Expandable<Stripe.Ref.PaymentRecord>? {
                    if case .paymentRecord(let value) = self { return value }
                    return nil
                }

                fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                    switch type {
                    case "charge":
                        let value = try container.decode(Expandable<Stripe.Ref.Charge>.self, forKey: .charge)
                        if value.wrappedValue != nil || value.projectedValue != nil { self = .charge(value) } else { self = .unknown(type: type) }
                    case "payment_intent":
                        let value = try container.decode(Expandable<Stripe.Ref.PaymentIntent>.self, forKey: .paymentIntent)
                        if value.wrappedValue != nil || value.projectedValue != nil {
                            self = .paymentIntent(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "payment_record":
                        let value = try container.decode(Expandable<Stripe.Ref.PaymentRecord>.self, forKey: .paymentRecord)
                        if value.wrappedValue != nil || value.projectedValue != nil {
                            self = .paymentRecord(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    default: self = .unknown(type: type)
                    }
                }

                fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                    switch self {
                    case .charge(let value): try container.encode(value, forKey: .charge)
                    case .paymentIntent(let value): try container.encode(value, forKey: .paymentIntent)
                    case .paymentRecord(let value): try container.encode(value, forKey: .paymentRecord)
                    default: break
                    }
                }
            }
        }

        public struct StatusTransitions: Codable, Hashable, Sendable {
            /// The time that the payment was canceled.
            public var canceledAt: Date?
            /// The time that the payment succeeded.
            public var paidAt: Date?

            public init(
                canceledAt: Date? = nil,
                paidAt: Date? = nil
            ) {
                self.canceledAt = canceledAt
                self.paidAt = paidAt
            }
        }
    }
}

extension Stripe.Ref.InvoicePayment: Stripe.ResourceReference {
    public typealias Model = Stripe.Billing.Invoice.Payment
}
