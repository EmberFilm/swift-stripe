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
    /// Orders represent your intent to purchase a particular Climate product.
    public struct Order: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Total amount of Frontier's service fees in the currency's smallest unit.
        public var amountFees: Int?
        /// Total amount of the carbon removal in the currency's smallest unit.
        public var amountSubtotal: Int?
        /// Total amount of the order including fees in the currency's smallest unit.
        public var amountTotal: Int?
        public var beneficiary: Beneficiary?
        /// Time at which the order was canceled.
        public var canceledAt: Date?
        /// Reason for the cancellation of this order.
        public var cancellationReason: CancellationReason?
        /// For delivered orders, a URL to a delivery certificate for the order.
        public var certificate: String?
        /// Time at which the order was confirmed.
        public var confirmedAt: Date?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase, representing the currency for this order.
        public var currency: String?
        /// Time at which the order's expected_delivery_year was delayed.
        public var delayedAt: Date?
        /// Time at which the order was delivered.
        public var deliveredAt: Date?
        /// Details about the delivery of carbon removal for this order.
        public var deliveryDetails: [DeliveryDetails]?
        /// The year this order is expected to be delivered.
        public var expectedDeliveryYear: Int?
        /// Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Quantity of carbon removal that is included in this order.
        public var metricTons: String?
        /// Unique ID for the Climate `Product` this order is purchasing.
        @Expandable<Stripe.Ref.ClimateProduct> public var product: String?
        /// Time at which the order's product was substituted for a different product.
        public var productSubstitutedAt: Date?
        /// The current status of this order.
        public var status: Status?

        public init(
            id: ID,
            object: String,
            amountFees: Int? = nil,
            amountSubtotal: Int? = nil,
            amountTotal: Int? = nil,
            beneficiary: Beneficiary? = nil,
            canceledAt: Date? = nil,
            cancellationReason: CancellationReason? = nil,
            certificate: String? = nil,
            confirmedAt: Date? = nil,
            created: Date? = nil,
            currency: String? = nil,
            delayedAt: Date? = nil,
            deliveredAt: Date? = nil,
            deliveryDetails: [DeliveryDetails]? = nil,
            expectedDeliveryYear: Int? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            metricTons: String? = nil,
            product: String? = nil,
            productSubstitutedAt: Date? = nil,
            status: Status? = nil
        ) {
            self.id = id
            self.object = object
            self.amountFees = amountFees
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
            self.beneficiary = beneficiary
            self.canceledAt = canceledAt
            self.cancellationReason = cancellationReason
            self.certificate = certificate
            self.confirmedAt = confirmedAt
            self.created = created
            self.currency = currency
            self.delayedAt = delayedAt
            self.deliveredAt = deliveredAt
            self.deliveryDetails = deliveryDetails
            self.expectedDeliveryYear = expectedDeliveryYear
            self.livemode = livemode
            self.metadata = metadata
            self.metricTons = metricTons
            self._product = Expandable(id: product)
            self.productSubstitutedAt = productSubstitutedAt
            self.status = status
        }

        /// Reason for the cancellation of this order.
        public enum CancellationReason: String, Codable, Hashable, Sendable {
            case expired
            case productUnavailable = "product_unavailable"
            case requested
        }

        /// The current status of this order.
        public enum Status: String, Codable, Hashable, Sendable {
            case awaitingFunds = "awaiting_funds"
            case canceled
            case confirmed
            case delivered
            case open
        }

        public struct Beneficiary: Codable, Hashable, Sendable {
            /// Publicly displayable name for the end beneficiary of carbon removal.
            public var publicName: String?

            public init(
                publicName: String? = nil
            ) {
                self.publicName = publicName
            }
        }

        /// The delivery of a specified quantity of carbon for an order.
        public struct DeliveryDetails: Codable, Hashable, Sendable {
            /// Time at which the delivery occurred.
            public var deliveredAt: Date?
            /// Specific location of this delivery.
            public var location: Stripe.Shared.ClimateRemovalsLocation?
            /// Quantity of carbon removal supplied by this delivery.
            public var metricTons: String?
            /// Once retired, a URL to the registry entry for the tons from this delivery.
            public var registryUrl: String?
            @Boxed public var supplier: Stripe.Climate.Supplier?

            public init(
                deliveredAt: Date? = nil,
                location: Stripe.Shared.ClimateRemovalsLocation? = nil,
                metricTons: String? = nil,
                registryUrl: String? = nil,
                supplier: Stripe.Climate.Supplier? = nil
            ) {
                self.deliveredAt = deliveredAt
                self.location = location
                self.metricTons = metricTons
                self.registryUrl = registryUrl
                self._supplier = Boxed(wrappedValue: supplier)
            }
        }
    }
}

extension Stripe.Ref.ClimateOrder: Stripe.ResourceReference {
    public typealias Model = Stripe.Climate.Order
}
