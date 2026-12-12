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

extension Stripe.Forwarding {
    /// Instructs Stripe to make a request on your behalf using the destination URL.
    public struct Request: Codable, Hashable, Sendable, Identifiable {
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
        /// The PaymentMethod to insert into the forwarded request.
        public var paymentMethod: String?
        /// The field kinds to be replaced in the forwarded request.
        public var replacements: [Replacements]?
        /// Context about the request from Stripe's servers to the destination endpoint.
        public var requestContext: RequestContext?
        /// The request that was sent to the destination endpoint.
        public var requestDetails: RequestDetails?
        /// The response that the destination endpoint returned to us.
        public var responseDetails: ResponseDetails?
        /// The destination URL for the forwarded request.
        public var url: String?

        public init(
            id: ID,
            object: String,
            created: Date? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            paymentMethod: String? = nil,
            replacements: [Replacements]? = nil,
            requestContext: RequestContext? = nil,
            requestDetails: RequestDetails? = nil,
            responseDetails: ResponseDetails? = nil,
            url: String? = nil
        ) {
            self.id = id
            self.object = object
            self.created = created
            self.livemode = livemode
            self.metadata = metadata
            self.paymentMethod = paymentMethod
            self.replacements = replacements
            self.requestContext = requestContext
            self.requestDetails = requestDetails
            self.responseDetails = responseDetails
            self.url = url
        }

        public enum Replacements: String, Codable, Hashable, Sendable {
            case cardCvc = "card_cvc"
            case cardExpiry = "card_expiry"
            case cardNumber = "card_number"
            case cardholderName = "cardholder_name"
            case requestSignature = "request_signature"
        }

        /// Metadata about the forwarded request.
        public struct RequestContext: Codable, Hashable, Sendable {
            /// The time it took in milliseconds for the destination endpoint to respond.
            public var destinationDuration: Int?
            /// The IP address of the destination.
            public var destinationIpAddress: String?

            public init(
                destinationDuration: Int? = nil,
                destinationIpAddress: String? = nil
            ) {
                self.destinationDuration = destinationDuration
                self.destinationIpAddress = destinationIpAddress
            }
        }

        /// Details about the request forwarded to the destination endpoint.
        public struct RequestDetails: Codable, Hashable, Sendable {
            /// The body payload to send to the destination endpoint.
            public var body: String?
            /// The headers to include in the forwarded request.
            public var headers: [Headers]?
            /// The HTTP method used to call the destination endpoint.
            public var httpMethod: String?

            public init(
                body: String? = nil,
                headers: [Headers]? = nil,
                httpMethod: String? = nil
            ) {
                self.body = body
                self.headers = headers
                self.httpMethod = httpMethod
            }

            /// Header data.
            public struct Headers: Codable, Hashable, Sendable {
                /// The header name.
                public var name: String?
                /// The header value.
                public var value: String?

                public init(
                    name: String? = nil,
                    value: String? = nil
                ) {
                    self.name = name
                    self.value = value
                }
            }
        }

        /// Details about the response from the destination endpoint.
        public struct ResponseDetails: Codable, Hashable, Sendable {
            /// The response body from the destination endpoint to Stripe.
            public var body: String?
            /// HTTP headers that the destination endpoint returned.
            public var headers: [Headers]?
            /// The HTTP status code that the destination endpoint returned.
            public var status: Int?

            public init(
                body: String? = nil,
                headers: [Headers]? = nil,
                status: Int? = nil
            ) {
                self.body = body
                self.headers = headers
                self.status = status
            }

            /// Header data.
            public struct Headers: Codable, Hashable, Sendable {
                /// The header name.
                public var name: String?
                /// The header value.
                public var value: String?

                public init(
                    name: String? = nil,
                    value: String? = nil
                ) {
                    self.name = name
                    self.value = value
                }
            }
        }
    }
}

extension Stripe.Ref.ForwardingRequest: Stripe.ResourceReference {
    public typealias Model = Stripe.Forwarding.Request
}
