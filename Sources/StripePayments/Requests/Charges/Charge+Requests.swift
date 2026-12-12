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

extension Stripe.Charges.Charge {
    public enum Capture {}
    public enum Create {}
    public enum List {}
    public enum Retrieve {}
    public enum Search {}
    public enum Update {}
}

// POST /v1/charges/{charge}/capture
extension Stripe.Charges.Charge.Capture {
    public struct Request: Codable, Hashable, Sendable {
        /// The amount to capture, which must be less than or equal to the original amount.
        public var amount: Int?
        /// An application fee to add on to this charge.
        public var applicationFee: Int?
        /// An application fee amount to add on to this charge, which must be less than or equal to the original amount.
        public var applicationFeeAmount: Int?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The email address to send this charge's receipt to.
        public var receiptEmail: String?
        /// For a non-card charge, text that appears on the customer's statement as the statement descriptor.
        public var statementDescriptor: String?
        /// Provides information about a card charge.
        public var statementDescriptorSuffix: String?
        /// An optional dictionary including the account to automatically transfer to as part of a destination charge.
        public var transferData: TransferData?
        /// A string that identifies this transaction as part of a group.
        public var transferGroup: String?

        public init(
            amount: Int? = nil,
            applicationFee: Int? = nil,
            applicationFeeAmount: Int? = nil,
            expand: [String]? = nil,
            receiptEmail: String? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: TransferData? = nil,
            transferGroup: String? = nil
        ) {
            self.amount = amount
            self.applicationFee = applicationFee
            self.applicationFeeAmount = applicationFeeAmount
            self.expand = expand
            self.receiptEmail = receiptEmail
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
            self.transferGroup = transferGroup
        }

        /// An optional dictionary including the account to automatically transfer to as part of a destination charge.
        public struct TransferData: Codable, Hashable, Sendable {
            /// The amount transferred to the destination account, if specified.
            public var amount: Int?

            public init(
                amount: Int? = nil
            ) {
                self.amount = amount
            }
        }
    }

    public typealias Response = Stripe.Charges.Charge
}

// POST /v1/charges
extension Stripe.Charges.Charge.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// Amount intended to be collected by this payment.
        public var amount: Int?
        public var applicationFee: Int?
        /// A fee in cents (or local equivalent) that will be applied to the charge and transferred to the application owner's.
        public var applicationFeeAmount: Int?
        /// Whether to immediately capture the charge.
        public var capture: Bool?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// The ID of an existing customer that will be charged in this request.
        public var customer: String?
        /// An arbitrary string which you can attach to a `Charge` object.
        public var description: String?
        public var destination: Destination?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// The Stripe account ID for which these funds are intended.
        public var onBehalfOf: String?
        /// Options to configure Radar.
        public var radarOptions: RadarOptions?
        /// The email address to which this charge's receipt will be sent.
        public var receiptEmail: String?
        /// Shipping information for the charge.
        public var shipping: Shipping?
        /// A payment source to be charged.
        public var source: String?
        /// For a non-card charge, text that appears on the customer's statement as the statement descriptor.
        public var statementDescriptor: String?
        /// Provides information about a card charge.
        public var statementDescriptorSuffix: String?
        /// An optional dictionary including the account to automatically transfer to as part of a destination charge.
        public var transferData: TransferData?
        /// A string that identifies this transaction as part of a group.
        public var transferGroup: String?

        public init(
            amount: Int? = nil,
            applicationFee: Int? = nil,
            applicationFeeAmount: Int? = nil,
            capture: Bool? = nil,
            currency: Stripe.Currency? = nil,
            customer: String? = nil,
            description: String? = nil,
            destination: Destination? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            onBehalfOf: String? = nil,
            radarOptions: RadarOptions? = nil,
            receiptEmail: String? = nil,
            shipping: Shipping? = nil,
            source: String? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: TransferData? = nil,
            transferGroup: String? = nil
        ) {
            self.amount = amount
            self.applicationFee = applicationFee
            self.applicationFeeAmount = applicationFeeAmount
            self.capture = capture
            self.currency = currency
            self.customer = customer
            self.description = description
            self.destination = destination
            self.expand = expand
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.radarOptions = radarOptions
            self.receiptEmail = receiptEmail
            self.shipping = shipping
            self.source = source
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
            self.transferGroup = transferGroup
        }

        public struct Destination: Codable, Hashable, Sendable {
            /// ID of an existing, connected Stripe account.
            public var account: String
            /// The amount to transfer to the destination account without creating an `Application Fee` object.
            public var amount: Int?

            public init(
                account: String,
                amount: Int? = nil
            ) {
                self.account = account
                self.amount = amount
            }
        }

        /// Options to configure Radar.
        public struct RadarOptions: Codable, Hashable, Sendable {
            /// A Radar Session is a snapshot of the browser metadata and device details that help Radar make more accurate.
            public var session: String?

            public init(
                session: String? = nil
            ) {
                self.session = session
            }
        }

        /// Shipping information for the charge.
        public struct Shipping: Codable, Hashable, Sendable {
            /// Shipping address.
            public var address: Address
            /// The delivery service that shipped a physical product, such as Fedex, UPS, USPS, etc.
            public var carrier: String?
            /// Recipient name.
            public var name: String
            /// Recipient phone (including extension).
            public var phone: String?
            /// The tracking number for a physical product, obtained from the delivery service.
            public var trackingNumber: String?

            public init(
                address: Address,
                carrier: String? = nil,
                name: String,
                phone: String? = nil,
                trackingNumber: String? = nil
            ) {
                self.address = address
                self.carrier = carrier
                self.name = name
                self.phone = phone
                self.trackingNumber = trackingNumber
            }

            /// Shipping address.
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

        /// An optional dictionary including the account to automatically transfer to as part of a destination charge.
        public struct TransferData: Codable, Hashable, Sendable {
            /// The amount transferred to the destination account, if specified.
            public var amount: Int?
            /// An arbitrary string attached to the transfer.
            public var description: String?
            /// ID of an existing, connected Stripe account.
            public var destination: String

            public init(
                amount: Int? = nil,
                description: String? = nil,
                destination: String
            ) {
                self.amount = amount
                self.description = description
                self.destination = destination
            }
        }
    }

    public typealias Response = Stripe.Charges.Charge
}

// GET /v1/charges
extension Stripe.Charges.Charge.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Only return charges that were created during the given date interval.
        public var created: Stripe.RangeQuery?
        /// Only return charges for the customer specified by this customer ID.
        public var customer: String?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// Only return charges that were created by the PaymentIntent specified by this PaymentIntent ID.
        public var paymentIntent: String?
        /// A cursor for use in pagination.
        public var startingAfter: String?
        /// Only return charges for this transfer group, limited to 100.
        public var transferGroup: String?

        public init(
            created: Stripe.RangeQuery? = nil,
            customer: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            paymentIntent: String? = nil,
            startingAfter: String? = nil,
            transferGroup: String? = nil
        ) {
            self.created = created
            self.customer = customer
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.paymentIntent = paymentIntent
            self.startingAfter = startingAfter
            self.transferGroup = transferGroup
        }
    }

    public typealias Response = Stripe.Page<Stripe.Charges.Charge>
}

// GET /v1/charges/{charge}
extension Stripe.Charges.Charge.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Charges.Charge
}

// GET /v1/charges/search
extension Stripe.Charges.Charge.Search {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for pagination across multiple pages of results.
        public var page: String?
        /// The search query string.
        public var query: String

        public init(
            expand: [String]? = nil,
            limit: Int? = nil,
            page: String? = nil,
            query: String
        ) {
            self.expand = expand
            self.limit = limit
            self.page = page
            self.query = query
        }
    }

    public typealias Response = Stripe.SearchPage<Stripe.Charges.Charge>
}

// POST /v1/charges/{charge}
extension Stripe.Charges.Charge.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// The ID of an existing customer that will be associated with this request.
        public var customer: String?
        /// An arbitrary string which you can attach to a charge object.
        public var description: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A set of key-value pairs you can attach to a charge giving information about its riskiness.
        public var fraudDetails: FraudDetails?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// This is the email address that the receipt for this charge will be sent to.
        public var receiptEmail: String?
        /// Shipping information for the charge.
        public var shipping: Shipping?
        /// A string that identifies this transaction as part of a group.
        public var transferGroup: String?

        public init(
            customer: String? = nil,
            description: String? = nil,
            expand: [String]? = nil,
            fraudDetails: FraudDetails? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            receiptEmail: String? = nil,
            shipping: Shipping? = nil,
            transferGroup: String? = nil
        ) {
            self.customer = customer
            self.description = description
            self.expand = expand
            self.fraudDetails = fraudDetails
            self.metadata = metadata
            self.receiptEmail = receiptEmail
            self.shipping = shipping
            self.transferGroup = transferGroup
        }

        /// A set of key-value pairs you can attach to a charge giving information about its riskiness.
        public struct FraudDetails: Codable, Hashable, Sendable {
            /// Either `safe` or `fraudulent`.
            public var userReport: UserReport

            public init(
                userReport: UserReport
            ) {
                self.userReport = userReport
            }

            public enum UserReport: String, Codable, Hashable, Sendable {
                case value = ""
                case fraudulent
                case safe
            }
        }

        /// Shipping information for the charge.
        public struct Shipping: Codable, Hashable, Sendable {
            /// Shipping address.
            public var address: Address
            /// The delivery service that shipped a physical product, such as Fedex, UPS, USPS, etc.
            public var carrier: String?
            /// Recipient name.
            public var name: String
            /// Recipient phone (including extension).
            public var phone: String?
            /// The tracking number for a physical product, obtained from the delivery service.
            public var trackingNumber: String?

            public init(
                address: Address,
                carrier: String? = nil,
                name: String,
                phone: String? = nil,
                trackingNumber: String? = nil
            ) {
                self.address = address
                self.carrier = carrier
                self.name = name
                self.phone = phone
                self.trackingNumber = trackingNumber
            }

            /// Shipping address.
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

    public typealias Response = Stripe.Charges.Charge
}
