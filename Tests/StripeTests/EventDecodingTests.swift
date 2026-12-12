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

//  A webhook endpoint receives whatever is enabled on it, so decoding an event
//  must not depend on this package modelling every type Stripe can send.
//

import Testing

@testable import Stripe

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

@Suite("Event decoding")
struct EventDecodingTests {

    private static func event(_ json: String) throws -> Stripe.Events.Event {
        try StripeAPI.decoder.decode(Stripe.Events.Event.self, from: Data(json.utf8))
    }

    @Test("a modelled event decodes its type and its object")
    func modelled() throws {
        let event = try Self.event(
            #"""
            {"id":"evt_1","object":"event","created":1,"api_version":"2026-07-29.dahlia","livemode":false,"pending_webhooks":0,"type":"checkout.session.completed",
             "data":{"object":{"id":"cs_1","object":"checkout.session","created":1,
                               "mode":"subscription","subscription":"sub_1"}}}
            """#
        )

        #expect(event.type == .checkoutSessionCompleted)
        #expect(event.rawType == "checkout.session.completed")
        let session = try #require(event.data.object as? Stripe.Checkout.Session)
        #expect(session.id == "cs_1")
        #expect(session.subscription == "sub_1")
    }

    @Test("a standalone 3D Secure event carries its authentication")
    func threeDSecureAuthentication() throws {
        let event = try Self.event(
            #"""
            {"id":"evt_3ds","object":"event","created":1,"api_version":"2026-11-18.endive","livemode":false,"pending_webhooks":0,"type":"three_d_secure.authentication.succeeded",
             "data":{"object":{"id":"tdsa_1","object":"three_d_secure.authentication","created":1,
                               "amount":1099,"currency":"eur"}}}
            """#
        )

        #expect(event.type == .threeDSecureAuthenticationSucceeded)
        let authentication = try #require(event.data.object as? Stripe.ThreeDSecure.Authentication)
        #expect(authentication.id == "tdsa_1")
        #expect(authentication.amount == 1099)
    }

    @Test("an event type this package does not model still decodes")
    func unknownType() throws {
        let event = try Self.event(
            #"""
            {"id":"evt_2","object":"event","created":1,"api_version":"2026-07-29.dahlia","livemode":false,"pending_webhooks":0,"type":"some.brand.new_event",
             "data":{"object":{"id":"obj_1","object":"customer","created":1}}}
            """#
        )

        #expect(event.id == "evt_2")
        #expect(event.type == nil)
        #expect(event.rawType == "some.brand.new_event")
    }

    @Test("an object this package does not model decodes as an unknown object, not a failure")
    func unknownObject() throws {
        let event = try Self.event(
            #"""
            {"id":"evt_3","object":"event","created":1,"api_version":"2026-07-29.dahlia","livemode":false,"pending_webhooks":0,"type":"invoice.paid",
             "data":{"object":{"id":"obj_1","object":"some_future_resource"}}}
            """#
        )

        #expect(event.type == .invoicePaid)
        let object = try #require(event.data.object as? Stripe.Events.Event.UnknownObject)
        #expect(object.type == "some_future_resource")
        #expect(object.json["id"] == .string("obj_1"), "what Stripe sent is kept")

        let encoded = try JSONEncoder().encode(event.data)
        #expect(try StripeAPI.decoder.decode(Stripe.Events.Event.Data.self, from: encoded) == event.data)
    }

    @Test("an event's object switches on the type it was decoded as")
    func switchOnObject() throws {
        func describe(_ object: Stripe.AnyResource) -> String {
            switch object {
            case let session as Stripe.Checkout.Session: "session \(session.id)"
            case let invoice as Stripe.Billing.Invoice: "invoice \(invoice.id ?? "")"
            case let customer as Stripe.Customers.Customer: "customer \(customer.id)"
            default: "other"
            }
        }
        for (object, expected) in [
            ("checkout.session", "session obj_1"), ("invoice", "invoice obj_1"), ("customer", "customer obj_1"), ("payout", "other"),
        ] {
            let event = try Self.event(
                #"""
                {"id":"evt_x","object":"event","created":1,"api_version":"2026-11-18.endive","livemode":false,"pending_webhooks":0,"type":"charge.succeeded",
                 "data":{"object":{"id":"obj_1","object":"\#(object)","created":1}}}
                """#
            )
            #expect(describe(event.data.object) == expected)
        }
    }

    @Test("every resource an event can carry has a model behind its placeholder")
    func everyPlaceholderIsModelled() throws {
        // `import Stripe` links every module, so a name that resolves to no model here means a
        // module forgot its conformance, and its events would arrive as unknown objects.
        let fixtures = try #require(Bundle.module.urls(forResourcesWithExtension: "json", subdirectory: "Fixtures"))
        #expect(fixtures.count > 100)
        let names = try fixtures.compactMap {
            try StripeAPI.decoder.decode([String: Stripe.JSONValue].self, from: Data(contentsOf: $0))["object"]?.stringValue
        }
        for name in names where name != "event" {
            let placeholder = try #require(Stripe.Ref.named(name), "\(name) has no placeholder")
            #expect(placeholder is any Stripe.ResourceReference.Type, "\(name) has no model")
        }
    }

    @Test("a subscription invoice reports its subscription under parent")
    func invoiceParent() throws {
        // Where `subscription` has lived since API version 2025-03-31.basil.
        let event = try Self.event(
            #"""
            {"id":"evt_4","object":"event","created":1,"api_version":"2026-07-29.dahlia","livemode":false,"pending_webhooks":0,"type":"invoice.paid",
             "data":{"object":{"id":"in_1","object":"invoice","created":1,
                               "parent":{"type":"subscription_details",
                                         "subscription_details":{"subscription":"sub_9",
                                                                 "metadata":{"user_id":"u_1"}}}}}}
            """#
        )

        let invoice = try #require(event.data.object as? Stripe.Billing.Invoice)
        #expect(invoice.parent?.type == .subscriptionDetails)
        #expect(invoice.parent?.subscriptionDetails?.subscription == "sub_9")
        // Metadata keys are data, not field names: `.convertFromSnakeCase` does not touch them.
        #expect(invoice.parent?.subscriptionDetails?.metadata?["user_id"] == "u_1")
    }

    @Test("a malformed known object fails loudly instead of decoding as no data")
    func malformedKnownObject() throws {
        // `status` is an enum on Checkout.Session; a number can never be one. Swallowing this would
        // answer the webhook 200 with `data` missing, and Stripe would never redeliver.
        let json = #"""
            {"id":"evt_5","object":"event","created":1,"api_version":"2026-07-29.dahlia","livemode":false,"pending_webhooks":0,
             "type":"checkout.session.completed","data":{"object":{"id":"cs_1","object":"checkout.session","status":42}}}
            """#
        #expect(throws: DecodingError.self) {
            try StripeAPI.decoder.decode(Stripe.Events.Event.self, from: Data(json.utf8))
        }
    }

    @Test("previous_attributes carries what changed, in the shape it had")
    func previousAttributes() throws {
        let json = #"""
            {"id":"evt_6","object":"event","created":1,"api_version":"2026-07-29.dahlia","livemode":false,"pending_webhooks":0,
             "type":"customer.subscription.updated",
             "data":{"object":{"id":"sub_1","object":"subscription","status":"active"},
                     "previous_attributes":{"status":"trialing","trial_end":1700000000,"items":{"data":[{"id":"si_1"}]},"discount":null}}}
            """#
        let event = try StripeAPI.decoder.decode(Stripe.Events.Event.self, from: Data(json.utf8))
        let previous = try #require(event.data.previousAttributes)
        #expect(previous["status"] == "trialing")
        #expect(previous["trial_end"]?.intValue == 1_700_000_000)
        #expect(previous["items"]?["data"]?[0]?["id"] == "si_1")
        #expect(previous["discount"]?.isNull == true)
        #expect(event.data.previousAttributes?.count == 4)
    }
}
