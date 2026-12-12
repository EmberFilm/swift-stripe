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

import Testing

@testable import Stripe

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

/// Fields that refer to a resource another module models.
@Suite("Expandable fields")
struct ExpandableTests {
    /// A placeholder no module conforms, as in a program that did not import the module.
    private enum Unmodelled {}

    private struct Holder: Codable, Hashable {
        @Expandable<Unmodelled> var thing: String?
        var embedded: Stripe.Resource<Unmodelled>?
    }

    private static func decode<T: Decodable>(_ type: T.Type, _ json: String) throws -> T {
        try StripeAPI.decoder.decode(type, from: Data(json.utf8))
    }

    @Test("an unexpanded field is its ID and has no object")
    func unexpanded() throws {
        let charge = try Self.decode(Stripe.Charges.Charge.self, #"{"id":"ch_1","object":"charge","customer":"cus_1"}"#)
        #expect(charge.customer == "cus_1")
        #expect(charge.$customer == nil)

        let absent = try Self.decode(Stripe.Charges.Charge.self, #"{"id":"ch_1","object":"charge"}"#)
        #expect(absent.customer == nil)
        #expect(absent.$customer == nil)
    }

    @Test("an expanded field reads as the object, and keeps its ID")
    func expanded() throws {
        let charge = try Self.decode(
            Stripe.Charges.Charge.self,
            #"""
            {"id":"ch_1","object":"charge",
             "customer":{"id":"cus_1","object":"customer","email":"ada@example.com",
                         "default_source":{"id":"card_1","object":"card","last4":"4242"}}}
            """#
        )
        #expect(charge.customer == "cus_1")
        #expect(charge.$customer?.email == "ada@example.com")
        #expect(charge.$customer?.$defaultSource?.card?.last4 == "4242", "a projection reads through a projection")

        let customer: Stripe.Customers.Customer = try #require(charge.$customer).value
        #expect(customer.id == "cus_1")
    }

    @Test("an expanded list reads as objects and as their IDs")
    func collection() throws {
        let ids = try Self.decode(Stripe.Billing.Invoice.self, #"{"object":"invoice","discounts":["di_1","di_2"]}"#)
        #expect(ids.discounts == ["di_1", "di_2"])
        #expect(ids.$discounts == nil)

        let objects = try Self.decode(
            Stripe.Billing.Invoice.self,
            #"{"object":"invoice","discounts":[{"id":"di_1","object":"discount","promotion_code":"promo_1"}]}"#
        )
        #expect(objects.discounts == ["di_1"])
        #expect(objects.$discounts?.first?.promotionCode == "promo_1")
    }

    @Test("a malformed expanded object throws with the response")
    func malformed() {
        #expect(throws: DecodingError.self) {
            try Self.decode(
                Stripe.Charges.Charge.self,
                #"{"id":"ch_1","object":"charge","customer":{"id":"cus_1","object":"customer","created":"yesterday"}}"#
            )
        }
    }

    @Test("an embedded resource of another module reads as the resource")
    func embedded() throws {
        let customer = try Self.decode(
            Stripe.Customers.Customer.self,
            #"""
            {"id":"cus_1","object":"customer",
             "subscriptions":{"object":"list","has_more":false,"url":"/v1/subscriptions",
                              "data":[{"id":"sub_1","object":"subscription","status":"active"}]}}
            """#
        )
        #expect(customer.subscriptions?.data?.first?.status == .active)
    }

    @Test("without the module, an object keeps its ID and encodes as it was sent")
    func unmodelled() throws {
        let json = #"{"thing":{"id":"th_1","nested_value":{"a_b":1}},"embedded":{"id":"em_1","object":"thing"}}"#
        let holder = try Self.decode(Holder.self, json)
        #expect(holder.thing == "th_1")
        #expect(holder.$thing != nil, "expanded, though this program has no type to read it as")

        let encoder = JSONEncoder()
        encoder.keyEncodingStrategy = .convertToSnakeCase
        let encoded = try encoder.encode(holder)
        #expect(
            try Self.decode([String: Stripe.JSONValue].self, String(decoding: encoded, as: UTF8.self))
                == Self.decode([String: Stripe.JSONValue].self, json)
        )
        #expect(try Self.decode(Holder.self, String(decoding: encoded, as: UTF8.self)) == holder)
    }
}
